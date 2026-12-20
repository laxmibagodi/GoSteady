"""
GoSteady FastAPI ML Inference Service.

Loads the pre-trained scikit-learn pipeline (`trained_models/no_show_model.joblib`)
and exposes:
  - GET  /health
  - GET  /model/info
  - POST /predict/no-show
"""

from __future__ import annotations

import json
import os
from datetime import datetime, timezone
from pathlib import Path
from typing import Literal

import joblib
import pandas as pd
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field

BASE_DIR = Path(__file__).resolve().parent
_DEFAULT_MODELS_DIR = (
    BASE_DIR / "trained_models_v2"
    if (BASE_DIR / "trained_models_v2" / "no_show_model.joblib").exists()
    else BASE_DIR / "trained_models"
)
MODELS_DIR = Path(os.getenv("GOSTEADY_MODELS_DIR", _DEFAULT_MODELS_DIR))
MODEL_PATH = MODELS_DIR / "no_show_model.joblib"
METADATA_PATH = MODELS_DIR / "no_show_model_metadata.json"

LOW_RISK_THRESHOLD = float(os.getenv("NO_SHOW_LOW_THRESHOLD", "0.25"))
HIGH_RISK_THRESHOLD = float(os.getenv("NO_SHOW_HIGH_THRESHOLD", "0.55"))

app = FastAPI(
    title="GoSteady ML Inference Service",
    version="1.0.0",
    description="Dedicated FastAPI inference service for GoSteady's trained scikit-learn models.",
)


class NoShowPredictRequest(BaseModel):
    booking_lead_time_hours: float = Field(..., ge=0, le=720)
    departure_hour: int = Field(..., ge=0, le=23)
    day_of_week: int = Field(..., ge=0, le=6)
    historical_driver_no_show_rate: float = Field(..., ge=0.0, le=1.0)
    historical_commuter_no_show_rate: float = Field(..., ge=0.0, le=1.0)
    driver_completed_rides: int = Field(..., ge=0)
    commuter_completed_rides: int = Field(..., ge=0)
    confirmation_status: Literal["CONFIRMED", "PENDING", "CANCELLED"] = "CONFIRMED"
    check_in_status: Literal["CHECKED_IN", "PENDING", "NOT_REQUIRED", "MISSED"] = "PENDING"
    previous_cancellation_count: int = Field(..., ge=0)
    weather_condition: Literal["CLEAR", "CLOUDY", "RAIN", "STORM"] = "CLEAR"
    traffic_level: Literal["LOW", "MODERATE", "HIGH", "SEVERE"] = "MODERATE"
    reminder_sent: int = Field(1, ge=0, le=1)


class NoShowPredictResponse(BaseModel):
    model_config = {"protected_namespaces": ()}

    prediction: int
    risk_probability: float
    risk_category: Literal["LOW", "MODERATE", "HIGH"]
    model_name: str
    model_version: str
    prediction_timestamp: str
    thresholds: dict[str, float]
    indicators: list[str]
    explanation: str


def _load_artifacts():
    if not MODEL_PATH.exists():
        raise RuntimeError(f"Missing model artifact: {MODEL_PATH}")
    if not METADATA_PATH.exists():
        raise RuntimeError(f"Missing model metadata: {METADATA_PATH}")
    model = joblib.load(MODEL_PATH)
    metadata = json.loads(METADATA_PATH.read_text(encoding="utf-8"))
    return model, metadata


try:
    _MODEL, _METADATA = _load_artifacts()
    _LOAD_ERROR: str | None = None
except Exception as exc:  # pragma: no cover
    _MODEL, _METADATA = None, {}
    _LOAD_ERROR = str(exc)


def _categorize_risk(prob: float) -> Literal["LOW", "MODERATE", "HIGH"]:
    if prob >= HIGH_RISK_THRESHOLD:
        return "HIGH"
    if prob >= LOW_RISK_THRESHOLD:
        return "MODERATE"
    return "LOW"


def _build_indicators(req: NoShowPredictRequest, prob: float) -> list[str]:
    indicators: list[str] = []
    if req.historical_driver_no_show_rate >= 0.15:
        indicators.append(
            f"Elevated historical driver no-show rate ({req.historical_driver_no_show_rate:.2f})"
        )
    if req.previous_cancellation_count >= 2:
        indicators.append(
            f"{req.previous_cancellation_count} previous cancellation(s) in history"
        )
    if req.check_in_status in ("PENDING", "MISSED") and req.booking_lead_time_hours <= 4:
        indicators.append(
            f"Check-in status is {req.check_in_status} close to departure"
        )
    if req.confirmation_status == "PENDING":
        indicators.append("Ride confirmation is still PENDING")
    if req.traffic_level in ("HIGH", "SEVERE"):
        indicators.append(f"Corridor traffic level reported as {req.traffic_level}")
    if req.driver_completed_rides >= 10 and req.historical_driver_no_show_rate < 0.08:
        indicators.append(
            f"Strong completion baseline ({req.driver_completed_rides} completed rides)"
        )
    if not indicators:
        indicators.append(
            f"Model probability {prob:.2f} evaluated across {len(_METADATA.get('feature_columns', []))} features"
        )
    return indicators


@app.get("/health")
def health() -> dict[str, object]:
    return {
        "status": "ok" if _MODEL is not None else "degraded",
        "model_loaded": _MODEL is not None,
        "model_name": _METADATA.get("model_name", "no_show_model"),
        "error": _LOAD_ERROR,
        "timestamp": datetime.now(timezone.utc).isoformat(),
    }


@app.get("/model/info")
def model_info() -> dict[str, object]:
    if _MODEL is None:
        raise HTTPException(status_code=503, detail=_LOAD_ERROR or "Model not loaded")
    return {
        "model_name": _METADATA.get("model_name", "no_show_model"),
        "model_version": "extra-trees-v1",
        "target": _METADATA.get("target", "no_show_label"),
        "feature_columns": _METADATA.get("feature_columns", []),
        "metrics": _METADATA.get("metrics", {}),
        "thresholds": {
            "low_max": LOW_RISK_THRESHOLD,
            "high_min": HIGH_RISK_THRESHOLD,
        },
    }


@app.post("/predict/no-show", response_model=NoShowPredictResponse)
def predict_no_show(req: NoShowPredictRequest) -> NoShowPredictResponse:
    if _MODEL is None:
        raise HTTPException(status_code=503, detail=_LOAD_ERROR or "Model not loaded")

    feature_cols: list[str] = _METADATA.get("feature_columns", [])
    row = req.model_dump()
    df = pd.DataFrame([{col: row[col] for col in feature_cols}])

    try:
        probs = _MODEL.predict_proba(df)[0]
        classes = [str(c) for c in _MODEL.named_steps["model"].classes_]
        pos_idx = classes.index("1") if "1" in classes else 1
        risk_prob = float(probs[pos_idx])
        pred = int(_MODEL.predict(df)[0])
    except Exception as exc:
        raise HTTPException(status_code=422, detail=f"Inference failed: {exc}") from exc

    category = _categorize_risk(risk_prob)
    indicators = _build_indicators(req, risk_prob)
    explanation = (
        f"ExtraTreesClassifier ({_METADATA.get('model_name', 'no_show_model')}) "
        f"estimated {risk_prob:.1%} no-show probability ({category} risk). "
        f"Key indicators: {'; '.join(indicators)}. Advisory only."
    )

    return NoShowPredictResponse(
        prediction=pred,
        risk_probability=round(risk_prob, 4),
        risk_category=category,
        model_name=_METADATA.get("model_name", "no_show_model"),
        model_version="extra-trees-v1",
        prediction_timestamp=datetime.now(timezone.utc).isoformat(),
        thresholds={
            "low_max": LOW_RISK_THRESHOLD,
            "high_min": HIGH_RISK_THRESHOLD,
        },
        indicators=indicators,
        explanation=explanation,
    )
