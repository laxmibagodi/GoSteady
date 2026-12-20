<div align="center">

# GoSteady

### Same route. Same time. Reliable squad.

**A reliability-first shared commuting platform built around predictive intelligence, trust, and disruption recovery.**

[![Flutter](https://img.shields.io/badge/Client-Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Serverpod](https://img.shields.io/badge/Backend-Serverpod%204.2.0-5B5BD6)](https://serverpod.dev/)
[![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-4169E1?logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![FastAPI](https://img.shields.io/badge/ML%20API-FastAPI-009688?logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![Python](https://img.shields.io/badge/ML-Python-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![SDG 11](https://img.shields.io/badge/UN%20SDG-11%20Sustainable%20Cities-orange)](https://sdgs.un.org/goals/goal11)

</div>

---

## The idea

Daily commuters do not just need a ride match. They need confidence that their journey will still happen when plans change.

GoSteady is a Hyderabad-focused, reliability-first shared commuting platform. It brings drivers and commuters together around recurring routes, while adding a layer of **predictive no-show intelligence, transparent trust signals, and coordinated ride recovery**.

Its central promise is simple:

> **Finding a ride is one problem. Ensuring commuters have a reliable journey, even when plans change, is another.**

When a confirmed ride is disrupted, GoSteady's **Zero-Stranding Engine** works to identify affected commuters, find compatible alternatives, rank available backup rides, and coordinate consent-based recovery. If individual alternatives are unavailable, the platform can fall back to a shared commute-rescue group.

<img width="407" height="866" alt="Screenshot 2026-12-20 045026" src="https://github.com/user-attachments/assets/dcc16835-7689-489e-b65a-714862f21dae" />

## At a glance

| Area | What GoSteady provides |
|---|---|
| Multi-role experience | Separate Driver, Commuter, and Admin portals |
| Predictive intelligence | Advisory no-show risk predictions with explainable indicators |
| Ride recovery | Top-three backup recommendations and accept/reject flow |
| Trust & accountability | TrustScore, reliability ledger, rewards, disputes, and emergency waivers |
| Commute coordination | Recurring primary and backup commute groups |
| Journey awareness | Smart ETA, route views, delay reporting, and location simulation |
| Operations | Admin monitoring, user controls, dispute handling, and SDG analytics |

---

## Product experience

### Driver portal
- Driver dashboard with availability controls and ride metrics.
- Vehicle and ride management, plus passenger request handling.
- TrustScore and reliability overview.
- ML-based ride no-show risk check.
- Route view, delay and breakdown reporting, and SOS support.

### Commuter portal
- Search, view, and book rides.
- Ride status, tracking experience, and Smart ETA.
- Backup-driver recovery cards after a confirmed disruption.
- Accept or reject individual recovery options.
- Dynamic Commute Rescue Network, TrustScore, rewards, disputes, notifications, and Voice AI entry points.

### Admin command center
- Operational overview and recovery queue.
- ML no-show service monitoring.
- User verification and suspension controls.
- Dispute resolution and system configuration.
- Sustainable mobility / SDG 11 impact analytics.

---

## The core innovation: Zero-Stranding Engine

A cancellation should not automatically leave commuters without a plan.

1. **Detect a disruption** to a confirmed ride.
2. **Identify affected commuters** and create or update a recovery case.
3. **Find eligible alternatives** using seat availability, route compatibility, pickup and destination fit, timing, ETA, and detour constraints.
4. **Rank the best options** and present up to three recommendations with relevant driver trust information.
5. **Ask for commuter consent** through explicit Accept / Reject actions.
6. **Revalidate and reserve atomically** on the backend so two recovery requests cannot claim the same seat.
7. **Use group fallback** through the Dynamic Commute Rescue Network if a suitable individual ride is not available.

The recovery ranking uses normalized components:

```text
RankingScore =
    0.50 × DriverReliabilityScore
  + 0.20 × RouteCompatibilityScore
  + 0.15 × DepartureTimeCompatibilityScore
  + 0.10 × ETACompatibilityScore
  + 0.05 × AvailabilityScore
```

Eligibility checks happen before ranking. A recommendation is not a confirmed booking: availability is revalidated when the commuter accepts.

---

## System architecture

The architecture separates the Flutter multi-role client, Serverpod business backend, PostgreSQL persistence, and replaceable external adapters. The standalone FastAPI service provides the ML inference boundary.

<div align="center">

![GoSteady system architecture]<img width="1686" height="822" alt="image" src="https://github.com/user-attachments/assets/096122e8-768b-4ea2-9bdb-67f2eeea2c01" />


<sub>System architecture — Flutter client, Serverpod services, PostgreSQL, external adapters, and Gnani voice interface.</sub>

</div>

### Backend domain services

| Service | Responsibility |
|---|---|
| `RideLifecycleService` | Ride state transitions, corridor matching, and concurrency-safe seat reservations |
| `ZeroStrandingEngine` | Disruption workflow, recovery requests, ranked alternatives, consent, and recovery fallback |
| `RescueNetworkService` | Recurring commute groups and backup commute pods |
| `SmartEtaService` | ETA calculation, location updates, approach simulation, and delay recovery triggers |
| `TrustScoreService` | Verified reliability events, score history, rewards, penalties, and emergency waivers |
| `PredictiveIntelligenceService` | Advisory no-show predictions, caching, and outcome separation |
| `EmergencyService` | SOS, breakdown, emergency cancellation, and recovery initiation |
| `DisputeService` | Complaints, evidence metadata, appeals, admin review, and audit trail |
| `NotificationService` | In-app notifications and realtime event delivery |
| `SdgAnalyticsService` | Mobility impact calculations and SDG-oriented analytics |
| `VoiceAssistantService` | Provider-independent voice assistant integration |
| `SeedService` | Local development demo data and development-admin provisioning |

### External adapters

GoSteady uses provider interfaces so integrations can be replaced without rewriting core business logic.

- **Routing:** Geoapify adapter and deterministic mock routing provider.
- **No-show prediction:** FastAPI inference adapter with rule-based fallback.
- **Notifications:** local notification gateway and FCM adapter.
- **Voice:** Gnani AI provider interface with a mock implementation when live credentials are unavailable.

> Integration boundaries are implemented through adapters. A mock or placeholder provider should not be interpreted as a live third-party integration.

---

## Technology stack

<div align="center">

![GoSteady technology stack]<img width="1262" height="492" alt="Screenshot 2026-12-20 045009" src="https://github.com/user-attachments/assets/7652c0d0-d506-4687-b891-2fb2ae77ec5e" />


<sub>Technology stack — Flutter, Serverpod + PostgreSQL, and the standalone FastAPI ML service.</sub>

</div>

| Layer | Technologies |
|---|---|
| Multi-role application | Flutter, Dart |
| Backend and typed RPC | Serverpod 4.2.0, Dart |
| Database | PostgreSQL 19 |
| Authentication | Serverpod Auth IDP, JWT-based authentication |
| ML inference API | Python, FastAPI |
| ML pipeline | scikit-learn 1.5.2, ExtraTreesClassifier |
| Mapping and routing | OpenStreetMap ecosystem, OSRM / Geoapify adapters |
| Realtime updates | Authenticated Serverpod streams |
| Notifications | In-app notification persistence, FCM adapter |
| Voice interface | Gnani AI adapter interface |
| Testing | Dart test, Flutter test, pytest |
| Source control | Git and GitHub |

---

## Predictive no-show intelligence

The ML service is a separate FastAPI application. It keeps model inference isolated from the Serverpod business backend and exposes:

| Endpoint | Purpose |
|---|---|
| `GET /health` | Service health check |
| `GET /model/info` | Model and metadata information |
| `POST /predict/no-show` | Generate a no-show risk prediction |

The training pipeline uses a scikit-learn `ExtraTreesClassifier` pipeline and 13 ride, driver, commuter, and contextual features. The reported holdout evaluation used 400 rows from a 2,000-row dataset.

### Reported holdout metrics

| Metric | Result |
|---|---:|
| Accuracy | 0.8725 |
| Balanced accuracy | 0.4958 |
| Macro F1 | 0.4847 |
| ROC-AUC | 0.5179 |

**Important model limitation:** the reported accuracy is substantially higher than balanced accuracy, while ROC-AUC is close to random ranking. These results do not establish strong predictive discrimination. Treat the current model as an experimental/advisory component, not as a reliable basis for punitive or high-impact decisions. Further class-imbalance analysis, threshold evaluation, calibration, feature review, and validation on representative real-world data are needed before operational reliance.

### Prediction safeguards
- A prediction is an estimate, not proof of misconduct.
- Predictions do not directly deduct TrustScore or reliability points.
- Actual ride outcomes are recorded separately from model predictions.
- Risk thresholds are configurable: `LOW`, `MODERATE`, and `HIGH`.
- Server-side fallback logic is available if the inference service is unavailable.

---

## Trust, fairness, and accountability

GoSteady keeps predictive risk separate from verified behaviour.

- **TrustScore** represents a reliability signal derived from verified ride events.
- **Reliability events** are recorded in an auditable ledger.
- **Rewards** recognize completed and punctual rides.
- **Emergency waivers** prevent verified emergencies from being treated as ordinary misconduct.
- **Disputes and appeals** provide a path to review and correct contested events.
- New users should not be treated as unreliable simply because they have limited ride history.

The system is designed so that a model prediction alone cannot trigger a penalty.

---

## Repository structure

```text
my_app/
├── my_app_flutter/              # Flutter multi-role client
│   ├── lib/
│   │   ├── state/               # Shared RideSureController
│   │   ├── theme/               # GoSteady themes
│   │   └── ...                  # Driver, commuter, admin screens
│   └── assets/
│       ├── images/
│       └── videos/
│
├── my_app_server/               # Serverpod 4.2.0 backend
│   ├── lib/
│   │   └── src/
│   │       ├── endpoints/       # Typed RPC endpoints
│   │       ├── services/        # Domain/business services
│   │       ├── adapters/        # Replaceable integrations
│   │       └── ...              # Generated code and models
│   ├── config/                  # Local configuration (keep secrets private)
│   └── migrations/              # Database migrations
│
├── my_app_client/                # Generated Serverpod client
│
├── ml_service/                   # Standalone FastAPI ML service
│   ├── app.py
│   ├── train_models.py
│   └── trained_models_v2/
│
└── README.md
```

---

## Local development

### Prerequisites

- Flutter SDK compatible with the project's `pubspec.yaml` constraints.
- Dart SDK compatible with the workspace.
- Python environment for the ML service.
- PostgreSQL 19 (or a compatible PostgreSQL version).
- Serverpod CLI 4.2.0.

### 1. Configure the backend

Configure the local database connection in the Serverpod configuration files under `my_app_server/config/`. Keep passwords and API keys in local, ignored configuration files or environment variables. **Do not commit secrets.**

### 2. Start the ML inference service

From the `ml_service` directory, activate the Python environment and install the dependencies defined by the project. Then start the FastAPI application:

```bash
uvicorn app:app --reload
```

The command assumes `app.py` exports the FastAPI instance as `app`. Check the service's dependency file and configuration for the exact environment requirements.

### 3. Start Serverpod

In a terminal:

```powershell
cd my_app_server
serverpod start --no-docker
```

This starts the backend against the locally configured PostgreSQL instance.

### 4. Build the Flutter web client

In another terminal, from `my_app_server`:

### Prerequisites
- **Flutter** `3.44.0` / **Dart** `3.12.0+`
- **Serverpod CLI** `4.2.0`
- **PostgreSQL** running locally (`my_app` and `my_app_test` databases)
- **Python** `3.10+` (for `ml_service/`)

### 1. Start the ML Inference Service
```powershell
serverpod run flutter_build
```

The configured `flutter_build` script builds the Flutter web application and copies the output into `my_app_server/web/app`.

### 5. Preview locally

Open the local Serverpod web address printed by the server startup output. The Flutter app is served through the `FlutterRoute` registered at `/`.

> If you change the Flutter app, rebuild it with `serverpod run flutter_build` before expecting the updated production web bundle to appear in the server's web directory.

---

## Verification

The following results were reported for the project snapshot documented here:

| Component | Verification | Reported result |
|---|---|---:|
| ML service | `python -m pytest -v` | 2 passed |
| Serverpod backend | `dart analyze` | No issues found |
| Serverpod backend | `dart test` | 22 passed |
| Flutter client | `dart analyze` | No issues found |
| Flutter client | `flutter test` | 1 passed |

Test results describe the tested project snapshot and may change as code evolves. Re-run the commands against the current checkout before relying on them.

---

## Sustainable mobility

GoSteady is aligned with **UN Sustainable Development Goal 11: Sustainable Cities and Communities**, particularly:

- **Target 11.2:** support accessible, safe, affordable, and sustainable transport systems.
- **Target 11.6:** contribute to reducing the environmental impact of cities.

The SDG analytics module is intended to estimate mobility impact, including avoided vehicle-kilometres and associated CO₂ estimates. Such figures should be presented with their assumptions and calculation methodology; they are estimates, not independently verified environmental measurements.

---

## Security and responsible use

- Enforce authentication, role checks, and resource ownership on the server—not only in the Flutter UI.
- Keep database credentials, signing secrets, API keys, and production admin credentials out of source control.
- Use HTTPS for deployed API traffic.
- Request location permissions transparently and share location only for a clear ride-related purpose.
- Distinguish simulated location from real GPS tracking.
- Revalidate seat availability server-side at booking and recovery acceptance.
- Keep predictions advisory and provide fair review paths for verified events.

---

## Project status and scope

GoSteady is a hackathon-built project with a modular architecture and a tested implementation snapshot. Some external integrations are represented by replaceable adapters or mock providers where live credentials or production configuration are not available. The presence of an adapter does not by itself mean the external service is live in the deployed environment.

For a live demonstration, verify the deployed backend, database, ML service URL, routing credentials, notification provider, and voice provider configuration independently.

---

## Team

**Team Zenith** — GoSteady, Yugamora Hackathon 2026.

---

<div align="center">

### GoSteady
**Same route. Same time. Reliable squad.**

*Making shared commutes more dependable—especially when plans change.*

</div>
