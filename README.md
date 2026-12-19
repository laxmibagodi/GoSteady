# RideSure — Never Get Stranded. Commute Together.

An AI-powered daily commuting reliability, **Zero-Stranding recovery**, and sustainable shared mobility platform built with **Flutter**, **Serverpod 4.2.0**, and **PostgreSQL**, aligned with **UN SDG 11** (Targets 11.2 & 11.6).

## Architecture Overview

Built as a modular monolithic Serverpod 4.2.0 application following the approved Eraser architecture diagram:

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
  - `SdgAnalyticsService` — transparent VKT & CO2 estimate accounting for driver detours.
  - `VoiceAssistantService` — authenticated intent routing with explicit confirmation for critical actions.

## External Integrations & Honesty Notice

All external providers sit behind replaceable interfaces under `my_app_server/lib/src/adapters/`:

| Interface | Current Provider | Status |
|---|---|---|
| `IGnaniVoiceProvider` | `MockGnaniVoiceProvider` (`gnani-dev-fallback`) | **Development fallback** — no live Gnani API credentials configured |
| `IRoutingProvider` | `MockRoutingProvider` (`mock-haversine-dev`) | **Estimated routing** — urban Haversine heuristic (no live GPS/traffic claimed) |
| `INotificationGateway` | `LocalNotificationGateway` (`local-dev-gateway`) | **In-app + Serverpod streams** — ready for FCM swap |
| `IRiskPredictor` | `RuleBasedRiskPredictor` (`rule-based-v1`) | **Explainable baseline** — replaceable with external ML predictor |

## Development Demo Accounts (Dev/Test Only)

Sign-in via **Quick Demo Sign-In** in the app (blocked automatically in `production` run mode):

| Role | Name | Email |
|---|---|---|
| Passenger | Aarav Kulkarni | `aarav.passenger@ridesure.demo` |
| Driver | Priya Sharma | `priya.driver@ridesure.demo` |
| Admin | Rohan Nair | `rohan.admin@ridesure.demo` |

## Hackathon Demo Scenario

1. Open **Serverpod App Studio** (or start the server with `serverpod start --no-docker` against native PostgreSQL).
2. Sign in as **Passenger (Aarav)** or **Driver (Priya)** via Quick Demo Sign-In.
3. On **Home** (or **Recovery**), tap **Driver Cancels** to disrupt **Morning College Express** (3 confirmed passengers).
4. Watch the **Zero-Stranding Engine** generate ranked backup options and notify all 3 passengers in real time.
5. Switch to **Passenger (Aarav)** → **Recovery** → tap **Accept** on a ranked option to reserve the replacement seat atomically.
6. Switch to **Admin (Rohan)** → **Admin & SDG 11** to inspect live recovery metrics, dispute queue, and estimated CO2 avoided.
7. Try **Voice AI** with prompts like *"My driver cancelled. Find another ride."* or *"What's my TrustScore?"* or *"Report a vehicle breakdown."* (confirmation required).

## Key Tests

- Unit tests: `my_app_server/test/unit/ridesure_adapters_test.dart`
- Integration tests: `my_app_server/test/integration/ridesure_flow_test.dart`
- Concurrency tests: `my_app_server/test/integration/ridesure_concurrency_test.dart`
- Flutter tests: `my_app_flutter/test/widget_test.dart`
