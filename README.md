# GoSteady — *No more last-minute breakups with your commute.*

An AI-powered daily commuting reliability, **Zero-Stranding recovery**, and sustainable shared mobility platform built with **Flutter**, **Serverpod 4.2.0**, and **PostgreSQL**, aligned with **UN SDG 11** (Targets 11.2 & 11.6).

## Branding & Launch Experience

- **Official Logo**: `my_app_flutter/assets/images/gosteady_logo.jpg` (preserved verbatim with original colors, wordmark, and tagline).
- **Intro Video**: `my_app_flutter/assets/videos/gosteady_intro.mp4` integrated via `video_player` in `IntroSplashScreen` with muted autoplay for Web compatibility, Mute/Unmute toggle, **Skip** button, graceful fallback, and smooth transition into the GoSteady logo reveal → Onboarding / Home.
- Replay anytime from the top-right account menu (**Replay Intro Video**).

## Architecture Overview

Built as a modular monolithic Serverpod 4.2.0 application (preserving the complete RideSure technical architecture):

- **API & Streaming Layer**: Typed RPC endpoints (`ridesure_auth`, `ride`, `recovery`, `rescue_network`, `eta`, `trust`, `dispute`, `notification`, `voice`, `analytics`, `admin`, `demo`) plus authenticated `Stream<RealtimeEvent>` via `session.messages`.
- **Auth & RBAC Guard**: Serverpod Auth Core + `UserProfile` bound to `authUserId`, with strict server-side role & ownership enforcement (`AuthGuard`).
- **Core Domain Services (`my_app_server/lib/src/services/`)**:
  - `RideLifecycleService` (M5) — state machine, route matching, atomic `LockMode.forUpdate` seat reservations.
  - `ZeroStrandingEngine` (M2) — idempotent disruption & recovery orchestration, ranked backup recommendations, explicit passenger consent, atomic replacement booking, rescue fallback.
  - `RescueNetworkService` (M3) — recurring primary & backup commute groups with corridor capacity.
  - `SmartEtaService` (M4) — ETA, ephemeral driver location updates, delay alerts, severe-delay recovery trigger.
  - `TrustScoreService` (M6) — explainable verified reliability ledger, new-user fairness, emergency waiver exclusion, dispute corrections.
  - `PredictiveIntelligenceService` (M1) — independent advisory risk scoring separate from TrustScore.
  - `EmergencyService` (M7) — breakdowns, SOS, admin alerts, automatic TrustScore penalty waivers.
  - `DisputeService` (M8) — filing, evidence metadata, appeals, admin review & immutable audit trail.
  - `NotificationService` — persisted deduplicated alerts + push gateway + real-time stream broadcast.
  - `SdgAnalyticsService` — transparent VKT & CO₂ estimate accounting for driver detours.
  - `VoiceAssistantService` — authenticated intent routing with explicit confirmation for critical actions.

## External Integrations & Honesty Notice

| Interface | Current Provider | Status |
|---|---|---|
| `IGnaniVoiceProvider` | `MockGnaniVoiceProvider` (`gnani-dev-fallback`) | **Development fallback** — no live Gnani API credentials configured |
| `IRoutingProvider` | `MockRoutingProvider` (`mock-haversine-dev`) | **Estimated routing** — urban Haversine heuristic (no live GPS/traffic claimed) |
| `INotificationGateway` | `LocalNotificationGateway` (`local-dev-gateway`) | **In-app + Serverpod streams** — ready for FCM swap |
| `IRiskPredictor` | `RuleBasedRiskPredictor` (`rule-based-v1`) | **Explainable baseline** — replaceable with external ML predictor |

## Development Demo Accounts (Dev/Test Only)

Sign in via **Quick Demo Sign-In** (blocked automatically in `production` run mode):

| Role | Name | Email |
|---|---|---|
| Passenger | Aarav Kulkarni | `aarav.passenger@ridesure.demo` |
| Driver | Priya Sharma | `priya.driver@ridesure.demo` |
| Admin | Rohan Nair | `rohan.admin@ridesure.demo` |

## Hackathon Demo Scenario

1. Watch the **GoSteady intro video** → logo reveal (or tap **Skip**).
2. Sign in via **Quick Demo Sign-In** as **Driver (Priya)** or **Passenger (Aarav)**.
3. On **Home** or **Recovery**, tap **Driver Cancels** (or **Breakdown**) to disrupt **Morning College Express** (3 confirmed passengers).
4. Watch the **Zero-Stranding Engine** rank compatible backup options and notify all 3 passengers live.
5. Switch to **Passenger (Aarav)** → **Recovery** → tap **Accept** to reserve the replacement seat atomically.
6. Tap **Details** on any ride to view **Smart ETA**, participants, and check-in timeline.
7. Open **Ride History** or **Rescue Network** (including **New Group**) from the top bar.
8. Switch to **Admin (Rohan)** → **Admin & SDG 11** to view live recovery metrics, disputes, and estimated CO₂ avoided.
9. Open **Voice AI** to test commands (`gnani-dev-fallback` mode).

## ML No-Show Inference Service (`ml_service/`)

A standalone FastAPI service serves the trained `ExtraTrees` no-show prediction pipeline (`ml_service/trained_models_v2/`) behind Serverpod's `INoShowPredictionProvider` (`FastApiNoShowPredictionProvider`). Serverpod falls back to an explainable rule-based predictor if the ML service is offline.

```powershell
cd ml_service
python -m pip install -r requirements.txt
python -m uvicorn app:app --host 127.0.0.1 --port 8000
```

- **Backend configuration**: Serverpod reads `ML_SERVICE_URL` from the environment (defaults to `http://127.0.0.1:8000`).
- **Endpoints**: `GET /health`, `GET /model/info`, `POST /predict/no-show`.
- **Measured holdout metrics** (`400` test rows, `scikit-learn 1.5.2`): accuracy `0.8725`, balanced accuracy `0.4958`, macro F1 `0.4847`, ROC-AUC `0.5179`.

## Local Development Admin Account

In non-production run modes (`development`, `staging`, `test`), `SeedService.ensureLocalDevAdmin` provisions an idempotent admin account:

- **Email**: `admin@gosteady.local`
- **Password**: `GoSteady@Admin2026!`
