from fastapi.testclient import TestClient

from app import app

client = TestClient(app)


def test_health_and_model_info():
    r = client.get("/health")
    assert r.status_code == 200
    body = r.json()
    assert body["status"] == "ok"
    assert body["model_loaded"] is True

    info = client.get("/model/info")
    assert info.status_code == 200
    meta = info.json()
    assert meta["model_name"] == "no_show_model"
    assert len(meta["feature_columns"]) == 13
    assert "accuracy" in meta["metrics"]


def test_predict_no_show_valid_and_invalid():
    payload = {
        "booking_lead_time_hours": 12.0,
        "departure_hour": 8,
        "day_of_week": 1,
        "historical_driver_no_show_rate": 0.04,
        "historical_commuter_no_show_rate": 0.03,
        "driver_completed_rides": 18,
        "commuter_completed_rides": 12,
        "confirmation_status": "CONFIRMED",
        "check_in_status": "CHECKED_IN",
        "previous_cancellation_count": 0,
        "weather_condition": "CLEAR",
        "traffic_level": "LOW",
        "reminder_sent": 1,
    }
    r = client.post("/predict/no-show", json=payload)
    assert r.status_code == 200
    data = r.json()
    assert 0.0 <= data["risk_probability"] <= 1.0
    assert data["risk_category"] in ("LOW", "MODERATE", "HIGH")
    assert data["model_name"] == "no_show_model"
    assert len(data["indicators"]) >= 1

    # Invalid departure_hour should be rejected with 422
    bad = dict(payload, departure_hour=29)
    r_bad = client.post("/predict/no-show", json=bad)
    assert r_bad.status_code == 422
