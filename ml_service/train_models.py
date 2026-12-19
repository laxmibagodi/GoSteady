"""
GoSteady multi-model training pipeline.

Expected input files (place all eight CSVs in --data-dir):
  users.csv, rides.csv, route_matching.csv, punctuality_prediction.csv,
  reliability_prediction.csv, no_show_prediction.csv, delay_prediction.csv,
  recovery_analytics.csv

Trains six supervised models and saves fitted pipelines, metrics, and feature
metadata under --output-dir. The script intentionally excludes post-outcome
columns from prediction features to reduce target leakage.
"""

from __future__ import annotations

import argparse
import json
import warnings
from pathlib import Path

import joblib
import numpy as np
import pandas as pd

from sklearn.compose import ColumnTransformer
from sklearn.ensemble import ExtraTreesClassifier, ExtraTreesRegressor, RandomForestClassifier, RandomForestRegressor
from sklearn.impute import SimpleImputer
from sklearn.metrics import (
    accuracy_score, balanced_accuracy_score, classification_report,
    confusion_matrix, f1_score, mean_absolute_error, mean_squared_error,
    r2_score, roc_auc_score
)
from sklearn.model_selection import train_test_split
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import OneHotEncoder, StandardScaler

warnings.filterwarnings("ignore", category=UserWarning)

RANDOM_STATE = 42


def load_csv(data_dir: Path, filename: str) -> pd.DataFrame:
    path = data_dir / filename
    if not path.exists():
        raise FileNotFoundError(f"Missing required dataset: {path}")
    # utf-8-sig handles both UTF-8 and UTF-8 with BOM.
    frame = pd.read_csv(path, encoding="utf-8-sig")
    if frame.empty:
        raise ValueError(f"{filename} is empty.")
    return frame


def make_preprocessor(X: pd.DataFrame) -> ColumnTransformer:
    numeric_cols = X.select_dtypes(include=["number", "bool"]).columns.tolist()
    categorical_cols = [c for c in X.columns if c not in numeric_cols]

    numeric_pipe = Pipeline([
        ("imputer", SimpleImputer(strategy="median")),
        ("scaler", StandardScaler()),
    ])
    categorical_pipe = Pipeline([
        ("imputer", SimpleImputer(strategy="most_frequent")),
        ("onehot", OneHotEncoder(handle_unknown="ignore")),
    ])

    return ColumnTransformer([
        ("numeric", numeric_pipe, numeric_cols),
        ("categorical", categorical_pipe, categorical_cols),
    ], remainder="drop")


def split_data(X, y, task, test_size=0.2):
    stratify = y if task == "classification" and y.nunique() > 1 and y.value_counts().min() >= 2 else None
    return train_test_split(
        X, y, test_size=test_size, random_state=RANDOM_STATE, stratify=stratify
    )


def train_classifier(name, frame, target, feature_cols, output_dir, imbalance=False):
    X = frame[feature_cols].copy()
    y = frame[target].copy()

    # Drop rows without labels; keep feature missingness for imputation.
    valid = y.notna()
    X, y = X.loc[valid], y.loc[valid]
    if y.nunique() < 2:
        raise ValueError(f"{name}: target '{target}' has fewer than two classes.")

    X_train, X_test, y_train, y_test = split_data(X, y, "classification")
    model = ExtraTreesClassifier(
        n_estimators=350,
        min_samples_leaf=2,
        max_features="sqrt",
        class_weight="balanced" if imbalance else None,
        random_state=RANDOM_STATE,
        n_jobs=-1,
    )
    pipe = Pipeline([("preprocess", make_preprocessor(X_train)), ("model", model)])
    pipe.fit(X_train, y_train)

    pred = pipe.predict(X_test)
    metrics = {
        "task": "classification",
        "target": target,
        "rows": int(len(X)),
        "train_rows": int(len(X_train)),
        "test_rows": int(len(X_test)),
        "accuracy": float(accuracy_score(y_test, pred)),
        "balanced_accuracy": float(balanced_accuracy_score(y_test, pred)),
        "macro_f1": float(f1_score(y_test, pred, average="macro", zero_division=0)),
        "classification_report": classification_report(
            y_test, pred, output_dict=True, zero_division=0
        ),
        "confusion_matrix": confusion_matrix(y_test, pred).tolist(),
        "classes": [str(c) for c in pipe.named_steps["model"].classes_],
    }
    if hasattr(pipe, "predict_proba") and y.nunique() == 2:
        probs = pipe.predict_proba(X_test)[:, 1]
        try:
            metrics["roc_auc"] = float(roc_auc_score(y_test, probs))
        except ValueError:
            metrics["roc_auc"] = None

    save_model(name, pipe, feature_cols, target, metrics, output_dir)
    print(f"\n[{name}]")
    print(json.dumps({k: v for k, v in metrics.items()
                      if k not in ("classification_report", "confusion_matrix")}, indent=2))
    return metrics


def train_regressor(name, frame, target, feature_cols, output_dir):
    X = frame[feature_cols].copy()
    y = pd.to_numeric(frame[target], errors="coerce")
    valid = y.notna()
    X, y = X.loc[valid], y.loc[valid]

    X_train, X_test, y_train, y_test = split_data(X, y, "regression")
    model = ExtraTreesRegressor(
        n_estimators=350,
        min_samples_leaf=2,
        max_features=1.0,
        random_state=RANDOM_STATE,
        n_jobs=-1,
    )
    pipe = Pipeline([("preprocess", make_preprocessor(X_train)), ("model", model)])
    pipe.fit(X_train, y_train)
    pred = pipe.predict(X_test)

    metrics = {
        "task": "regression",
        "target": target,
        "rows": int(len(X)),
        "train_rows": int(len(X_train)),
        "test_rows": int(len(X_test)),
        "mae": float(mean_absolute_error(y_test, pred)),
        "rmse": float(np.sqrt(mean_squared_error(y_test, pred))),
        "r2": float(r2_score(y_test, pred)),
    }
    save_model(name, pipe, feature_cols, target, metrics, output_dir)
    print(f"\n[{name}]")
    print(json.dumps(metrics, indent=2))
    return metrics


def save_model(name, pipeline, feature_cols, target, metrics, output_dir):
    joblib.dump(pipeline, output_dir / f"{name}.joblib")
    metadata = {
        "model_name": name,
        "target": target,
        "feature_columns": feature_cols,
        "metrics": metrics,
        "random_state": RANDOM_STATE,
    }
    with open(output_dir / f"{name}_metadata.json", "w", encoding="utf-8") as f:
        json.dump(metadata, f, indent=2)


def main():
    parser = argparse.ArgumentParser(description="Train GoSteady ML models from synthetic CSVs.")
    parser.add_argument("--data-dir", default="data", help="Folder containing the eight CSV files.")
    parser.add_argument("--output-dir", default="trained_models", help="Where models and metrics are saved.")
    args = parser.parse_args()

    data_dir = Path(args.data_dir)
    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    # Dataset 3: accept/reject candidate ride pairs.
    matching = load_csv(data_dir, "route_matching.csv")
    matching_features = [
        "pickup_distance_km", "destination_distance_km", "route_overlap_percentage",
        "detour_distance_km", "detour_duration_minutes",
        "departure_time_difference_minutes", "estimated_arrival_difference_minutes",
        "available_seats", "requested_seats", "driver_reliability_score",
        "route_compatibility_score",
    ]
    train_classifier("route_match_model", matching, "match_accepted",
                     matching_features, output_dir, imbalance=True)

    # Dataset 4: predict on-time arrival. Actual delay columns are outcome data
    # and are deliberately excluded from model inputs.
    punctuality = load_csv(data_dir, "punctuality_prediction.csv")
    punctuality_features = [
        "departure_hour", "day_of_week", "distance_km", "estimated_duration_minutes",
        "historical_on_time_percentage", "historical_average_delay_minutes",
        "driver_completed_rides", "weather_condition", "traffic_level",
        "route_congestion_score", "pickup_distance_km", "previous_ride_delay_minutes",
        "scheduled_departure_time",
    ]
    train_classifier("punctuality_model", punctuality, "was_on_time",
                     punctuality_features, output_dir, imbalance=True)

    # Dataset 5: future reliability score. The future category is derived from
    # the target and is excluded.
    reliability = load_csv(data_dir, "reliability_prediction.csv")
    reliability_features = [
        "account_age_days", "completed_rides", "cancelled_rides",
        "late_cancellations", "early_cancellations",
        "verified_emergency_cancellations", "no_show_count",
        "on_time_percentage", "average_delay_minutes", "average_rating",
        "dispute_count", "resolved_dispute_count", "historical_reliability_score",
    ]
    train_regressor("reliability_model", reliability, "future_reliability_score",
                    reliability_features, output_dir)

    # Dataset 6: predict verified no-show. Actual show status is label-derived.
    no_show = load_csv(data_dir, "no_show_prediction.csv")
    no_show_features = [
        "booking_lead_time_hours", "departure_hour", "day_of_week",
        "historical_driver_no_show_rate", "historical_commuter_no_show_rate",
        "driver_completed_rides", "commuter_completed_rides",
        "confirmation_status", "check_in_status", "previous_cancellation_count",
        "weather_condition", "traffic_level", "reminder_sent",
    ]
    train_classifier("no_show_model", no_show, "no_show_label",
                     no_show_features, output_dir, imbalance=True)

    # Dataset 7: predict delay category. actual_delay_minutes is not an input.
    delay = load_csv(data_dir, "delay_prediction.csv")
    delay_features = [
        "departure_hour", "day_of_week", "distance_km", "scheduled_duration_minutes",
        "traffic_level", "weather_condition", "route_congestion_score",
        "historical_average_delay", "previous_ride_delay_minutes",
    ]
    train_classifier("delay_category_model", delay, "delay_category",
                     delay_features, output_dir, imbalance=True)

    # Dataset 8: predict full recovery success. Status and recovered count are
    # post-recovery outcomes, so they are deliberately excluded.
    recovery = load_csv(data_dir, "recovery_analytics.csv")
    recovery_features = [
        "affected_commuter_count", "original_ride_cancelled", "recovery_trigger",
        "time_to_departure_minutes", "alternative_rides_found",
        "compatible_rides_found", "backup_seats_available",
        "group_fallback_available", "recovery_attempts", "recovery_time_minutes",
    ]
    train_classifier("recovery_success_model", recovery, "recovery_success",
                     recovery_features, output_dir, imbalance=True)

    # Save a compact run-level index for later adapter integration.
    with open(output_dir / "model_registry.json", "w", encoding="utf-8") as f:
        json.dump({
            "models": [
                "route_match_model", "punctuality_model", "reliability_model",
                "no_show_model", "delay_category_model", "recovery_success_model"
            ],
            "note": "Use each model's *_metadata.json for exact feature order and target."
        }, f, indent=2)

    print(f"\nTraining complete. Artifacts saved to: {output_dir.resolve()}")


if __name__ == "__main__":
    main()
