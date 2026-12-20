<p align="center">
  <img src="my_app_flutter/assets/images/gosteady_logo.jpg" alt="GoSteady Logo" width="280" />
</p>

<h1 align="center">GoSteady</h1>

<p align="center">
  <strong>"Same route. Same time. Reliable squad."</strong><br/>
  <em>No more last-minute breakups with your commute.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.44.0-02569B?logo=flutter&logoColor=white" alt="Flutter 3.44.0" />
  <img src="https://img.shields.io/badge/Serverpod-4.2.0-111827?logo=dart&logoColor=white" alt="Serverpod 4.2.0" />
  <img src="https://img.shields.io/badge/PostgreSQL-19-336791?logo=postgresql&logoColor=white" alt="PostgreSQL 19" />
  <img src="https://img.shields.io/badge/ML%20Service-FastAPI%20%2B%20scikit--learn-009688?logo=fastapi&logoColor=white" alt="FastAPI + scikit-learn" />
  <img src="https://img.shields.io/badge/UN%20SDG%2011-Targets%2011.2%20%26%2011.6-2E7D32" alt="UN SDG 11" />
</p>

---

**GoSteady** is a reliability-first, Hyderabad-based shared commuting and ride-recovery platform built with **Flutter**, **Serverpod 4.2.0**, **PostgreSQL**, and a dedicated **Python FastAPI ML inference service**.

Instead of acting as a generic ride-booking app, GoSteady is engineered as an **intelligent commuter reliability network** centered around its flagship **Zero-Stranding Engine**: when a confirmed driver cancels, breaks down, or triggers SOS, GoSteady automatically identifies affected passengers, ranks the top compatible backup drivers with verified **TrustScores**, obtains explicit passenger consent, and atomically reserves replacement seats in PostgreSQL—falling back to **Dynamic Commute Rescue Groups** if individual seats are unavailable.

---

## Key Innovations

- **Zero-Stranding Engine (`M2`)**: Idempotent disruption orchestration with `LockMode.forUpdate` transactional seat reservations, ranked top-3 backup recommendations with driver TrustScores, explicit passenger Accept/Reject consent, and Rescue Network group fallback.
- **Predictive No-Show Intelligence (`M1` + `ml_service/`)**: Separate Python FastAPI + `ExtraTreesClassifier` inference pipeline behind `INoShowPredictionProvider` with automatic rule-based fallback. Predictions are strictly advisory and never auto-deduct TrustScore.
- **Explainable TrustScore & Rewards (`M6`)**: Auditable reliability ledger (`TrustScoreHistory` + `ReliabilityEvent`), late-cancellation penalty rules, automatic penalty waivers for verified emergencies, punctuality rewards, and admin-reviewed disputes (`M8`).
- **Role-Based Portals**:
  - **Driver Portal**: Persistent sidebar (`DriverLayout`), live Hyderabad route map, ride publishing, passenger request approvals, approach simulation, TrustScore & ML no-show risk checks, performance analytics, and SOS/breakdown reporting.
  - **Commuter Portal**: Persistent sidebar (`CommuterLayout`), Hyderabad corridor search & interactive map, immediate top-3 backup driver recovery cards with TrustScores and Accept/Reject controls, Smart ETA, Rescue Network groups, and Voice AI.
  - **Admin Command Center**: Dark operational theme, live recovery queue, ML service health & prediction monitoring, dispute resolution, user verification/suspension, and UN SDG 11 impact analytics (VKT & CO₂ avoided).

---

## System Architecture

```mermaid
flowchart LR
  subgraph Client["Flutter App (my_app_flutter)"]
    UI["Role-Based Portals\n(Driver / Commuter / Admin)"]
    Ctrl["RideSureController\n+ Serverpod Streams"]
    GenClient["Generated Typed Client\n(my_app_client)"]
    UI --> Ctrl --> GenClient
  end

  subgraph Server["Serverpod 4.2.0 Backend (my_app_server)"]
    API["Typed RPC Endpoints\n& Real-Time Streams"]
    Auth["Serverpod Auth Core\n& RBAC AuthGuard"]
    Services["Domain Services (M1–M8)\nZeroStrandingEngine • RideLifecycle\nTrustScore • SmartETA • RescueNetwork\nEmergency • Dispute • SdgAnalytics • Voice"]
    Adapters["Replaceable Adapters\nINoShowPredictionProvider\nIRoutingProvider • INotificationGateway\nIGnaniVoiceProvider • IRiskPredictor"]
    API --> Auth --> Services --> Adapters
  end

  subgraph Data["Persistence & Inference"]
    PG[("PostgreSQL 19\nCore, Recovery, Trust,\nML Prediction & Outcome Tables")]
    ML["FastAPI ML Service (ml_service/)\nExtraTrees No-Show Pipeline\nGET /health • POST /predict/no-show"]
  end

  GenClient <-->|HTTPS + WebSocket| API
  Services <-->|Serverpod ORM & Transactions| PG
  Adapters -->|HTTP + 3s Timeout + Fallback| ML
```

---

## Repository Structure

```text
my_app/
├── my_app_flutter/              # Flutter frontend (Web, Mobile, Desktop)
│   ├── assets/
│   │   ├── images/gosteady_logo.jpg
│   │   └── videos/gosteady_intro.mp4
│   └── lib/
│       ├── screens/             # Intro splash, onboarding, Driver/Commuter/Admin portals, maps, recovery
│       ├── state/               # RideSureController & real-time stream handling
│       ├── theme/               # Role-specific GoSteady themes (Driver, Commuter, Admin dark)
│       └── widgets/             # Reusable headers, maps, TrustScore cards, status pills
├── my_app_server/               # Serverpod 4.2.0 monolithic backend
│   ├── lib/src/
│   │   ├── adapters/            # Geoapify, Gnani Voice, FCM, ML No-Show, Risk Predictor, Registry
│   │   ├── endpoints/           # 12 typed endpoints (auth, ride, recovery, trust, eta, admin, etc.)
│   │   ├── models/              # .spy.yaml protocol & PostgreSQL table definitions
│   │   └── services/            # Domain services (M1–M8, SeedService, NotificationService, SDG 11)
│   ├── migrations/              # Serverpod PostgreSQL migration history
│   └── test/integration/        # Serverpod + PostgreSQL integration & concurrency tests
├── my_app_client/               # Auto-generated Serverpod protocol & RPC client
└── ml_service/                  # Standalone Python FastAPI ML inference service
    ├── app.py                   # /health, /model/info, /predict/no-show
    ├── train_models.py          # Reproducible scikit-learn training & evaluation pipeline
    ├── data/                    # Training CSV datasets
    ├── trained_models/          # Original merged model artifacts
    ├── trained_models_v2/       # scikit-learn 1.5.2 compatible trained pipelines & metadata
    └── test_ml_service.py       # Pytest suite for FastAPI inference endpoints
```

---

## Backend Modules & Endpoints

| Endpoint (`my_app_server/lib/src/endpoints/`) | Backing Services | Key Responsibilities |
|---|---|---|
| `ridesure_auth_endpoint.dart` | `AuthGuard`, Serverpod Auth Core | Email/username + password auth, role-based registration, profile & vehicle management |
| `ride_endpoint.dart` | `RideLifecycleService` (`M5`) | Ride publishing, Hyderabad corridor search, `LockMode.forUpdate` atomic bookings, check-ins |
| `recovery_endpoint.dart` | `ZeroStrandingEngine` (`M2`), `EmergencyService` (`M7`) | Disruption trigger, ranked top-3 backup drivers with TrustScores, Accept/Reject, SOS |
| `rescue_network_endpoint.dart` | `RescueNetworkService` (`M3`) | Primary & backup commute pods with corridor seat capacity |
| `eta_endpoint.dart` | `SmartEtaService` (`M4`), `IRoutingProvider` | Route calculation, ephemeral driver location updates, approach simulation, delay alerts |
| `trust_endpoint.dart` | `TrustScoreService` (`M6`), `PredictiveIntelligenceService` (`M1`) | Verified reliability ledger, penalties/rewards, driver dashboard stats, ML no-show predictions |
| `dispute_endpoint.dart` | `DisputeService` (`M8`) | Filing, evidence metadata, admin review, and score reversals |
| `notification_endpoint.dart` | `NotificationService` | Persisted deduplicated notifications + authenticated `Stream<RealtimeEvent>` |
| `voice_endpoint.dart` | `VoiceAssistantService`, `IGnaniVoiceProvider` | Authenticated voice intent routing with confirmation for critical actions |
| `analytics_endpoint.dart` | `SdgAnalyticsService` | UN SDG 11.2 & 11.6 metrics (VKT saved, CO₂ avoided accounting for detours) |
| `admin_endpoint.dart` | `AuthGuard` (admin scope) | Operational KPIs, ML service monitoring (`getMlOverview`), user verification, system config |
| `demo_endpoint.dart` | `SeedService` | Idempotent Hyderabad demo seeding & cancellation recovery demo trigger |

---

## ML No-Show Inference Service (`ml_service/`)

A standalone **FastAPI** service serves the trained `ExtraTreesClassifier` pipeline (`ml_service/trained_models_v2/`) behind Serverpod's `INoShowPredictionProvider` (`FastApiNoShowPredictionProvider`). If the ML service is unreachable, Serverpod automatically falls back to an explainable rule-based predictor.

- **Endpoints**:
  - `GET /health` — Service health & model load status
  - `GET /model/info` — Model version, 13 feature schema, risk thresholds (`LOW < 0.25 <= MODERATE < 0.55 <= HIGH`), and holdout metrics
  - `POST /predict/no-show` — Returns `prediction`, `risk_probability`, `risk_category`, `model_version`, and feature-level explanation
- **Measured Holdout Metrics** (`400` test rows out of `2000`, `scikit-learn 1.5.2`):
  - Accuracy: `0.8725` | Balanced Accuracy: `0.4958` | Macro F1: `0.4847` | ROC-AUC: `0.5179`
- **Persistence Separation**: Predictions (`NoShowPrediction`), model metadata (`NoShowModelMetadata`), and verified outcomes (`RideOutcome`) are stored in separate PostgreSQL tables.

---

## External Integrations & Honesty Notice

| Interface | Active Provider | Status |
|---|---|---|
| `INoShowPredictionProvider` | `FastApiNoShowPredictionProvider` | **Live local FastAPI ML service** (`ML_SERVICE_URL`, defaults to `http://127.0.0.1:8000`) with rule-based fallback when offline |
| `IRoutingProvider` | `GeoapifyRoutingProvider` / `MockRoutingProvider` | Uses Geoapify when `GEOAPIFY_API_KEY` is configured on server; otherwise urban Haversine heuristic (no live traffic claimed) |
| `IGnaniVoiceProvider` | `MockGnaniVoiceProvider` (`gnani-dev-fallback`) | **Development fallback** — replaceable when live Gnani credentials are configured |
| `INotificationGateway` | `LocalNotificationGateway` (`local-dev-gateway`) | **In-app + Serverpod real-time streams** — FCM adapter (`FcmNotificationGateway`) ready for mobile push |

---

## Quickstart (Local Native PostgreSQL — No Docker Required)

### Prerequisites
- **Flutter** `3.44.0` / **Dart** `3.12.0+`
- **Serverpod CLI** `4.2.0`
- **PostgreSQL** running locally (`my_app` and `my_app_test` databases)
- **Python** `3.10+` (for `ml_service/`)

### 1. Start the ML Inference Service
```powershell
cd ml_service
python -m pip install -r requirements.txt
python -m uvicorn app:app --host 127.0.0.1 --port 8000
```

### 2. Apply Migrations & Start Serverpod Backend
```powershell
cd my_app_server
dart run bin/main.dart --apply-migrations --role maintenance
serverpod runner start --no-docker
```
*(Optional environment variables on the server: `ML_SERVICE_URL=http://127.0.0.1:8000`, `GEOAPIFY_API_KEY=<your-key>`.)*

### 3. Open in Serverpod App Studio or Run Flutter
Open the project in **Serverpod App Studio** to view the live preview alongside server logs, or run `my_app_flutter` directly against `http://localhost:8080`.

---

## Demo Accounts & End-to-End Zero-Stranding Flow

In non-production run modes (`development`, `staging`, `test`), `SeedService` provisions a realistic **Hyderabad** dataset (**IIIT Hyderabad**, **Jubilee Hills**, **Madhapur**, **Raidurg**, **Kondapur**, **HITEC Mindspace**) and an idempotent local Admin account:

| Role | Name | Email / Identifier | Notes |
|---|---|---|---|
| **Passenger** | Aarav Kulkarni | `aarav.passenger@ridesure.demo` | Confirmed on *Morning College Express* |
| **Driver** | Priya Sharma | `priya.driver@ridesure.demo` | Driver of *Morning College Express* (`TS-09-GS-2041`) |
| **Backup Drivers** | Karthik (`94.5`), Kavya (`91.5`), Vikram (`88.5`) | `karthik.ev@ridesure.demo`, `kavya.backup@ridesure.demo`, `vikram.backup@ridesure.demo` | Ranked top 3 candidates on `HYD-JUB-IIIT` |
| **Admin (Seeded)** | Rohan Nair | `rohan.admin@ridesure.demo` | Demo Admin |
| **Admin (Local Dev)** | Local Admin | `admin@gosteady.local` / `GoSteady@Admin2026!` | Provisioned by `SeedService.ensureLocalDevAdmin` |

### Hackathon Demo Walkthrough
1. **Launch**: Watch the **GoSteady** intro video (`gosteady_intro.mp4`) → logo reveal (or tap **Skip**).
2. **Driver Disruption**: Sign in as **Priya Sharma** (`priya.driver@ridesure.demo`) and cancel *Morning College Express* (or report a vehicle breakdown).
3. **Zero-Stranding Recovery**: The backend creates a `RideDisruption` and `RecoveryRequest`, ranks the **top 3 backup drivers** (`Karthik Reddy`, `Kavya Menon`, `Vikram Joshi`) with their **TrustScores**, and pushes real-time notifications.
4. **Immediate Passenger Consent**: Switch to **Aarav Kulkarni** (`aarav.passenger@ridesure.demo`). The Commuter Dashboard immediately displays the **Top 3 Backup Drivers** with TrustScore badges and **Accept / Reject** actions. Tapping **Accept** atomically reserves the seat in PostgreSQL.
5. **Admin & ML Monitoring**: Sign in as **Admin** (`admin@gosteady.local`) to inspect live recovery metrics, ML no-show predictions, dispute queues, and UN SDG 11 CO₂ savings.

---

## Verification & Tests

```powershell
# 1. ML Service unit & API tests
cd ml_service
python -m pytest -v

# 2. Serverpod static analysis & PostgreSQL integration tests
cd ..\my_app_server
dart analyze
dart test

# 3. Flutter static analysis & widget tests
cd ..\my_app_flutter
dart analyze
flutter test
```
