# SAFAR — One Platform. Endless Connections.

Student-powered campus & city carpooling application built with **Flutter**, **Dart**, **Serverpod 4.2**, and **PostgreSQL**. Supports both **Cars** and **Bikes / Two-Wheelers** with deterministic corridor matching, multi-passenger stop optimization, live GPS pickup detection, and fair petrol-split calculations.

---

## Architecture & Workspace Structure

```text
safar/
├── .github/workflows/           # CI (analyze, format, tests, Serverpod Cloud deploy)
├── pubspec.yaml                 # Dart pub workspace root
├── safar_server/                # Serverpod 4.2 backend + Embedded/Cloud PostgreSQL
│   ├── bin/main.dart            # Server entrypoint (:8080 API, :8082 Web/Health)
│   ├── config/
│   │   ├── development.yaml     # Local dev config (Embedded PostgreSQL)
│   │   ├── test.yaml            # Automated test config (Embedded PostgreSQL)
│   │   ├── staging.yaml         # Staging host & PostgreSQL SSL template
│   │   ├── production.yaml      # Production host & PostgreSQL SSL template
│   │   └── passwords.example.yaml
│   ├── lib/src/
│   │   ├── models/              # .spy.yaml protocol & PostgreSQL table definitions
│   │   ├── endpoints/           # User, Vehicle, Ride, Passenger, Matching, RideMatch, Demo, Health
│   │   └── services/            # AuthService, ValidationService, MatchingEngine, RoutingProvider
│   ├── migrations/              # Serverpod PostgreSQL migrations
│   ├── test/
│   │   ├── unit/matching_engine_test.dart
│   │   └── integration/safar_backend_test.dart
│   └── web/app/                 # Compiled Flutter Web app served at /
├── safar_client/                # Generated Serverpod typed client (do not edit manually)
└── safar_flutter/               # Adaptive cross-platform Flutter app (Web, Android, Desktop)
    ├── assets/config.json       # Default local API URL fallback
    ├── assets/images/           # SAFAR brand logo
    └── lib/src/
        ├── animations/          # Native Flutter 2D road, car & transition animations
        ├── config/              # SAFAR_ENV & SERVER_URL configuration loader
        ├── screens/             # Splash, Auth, Explore, Offer Ride, Find Ride, Matches, Route Details, Confirmation, My Rides, Profile
        ├── services/            # Serverpod RPC gateway, GPS location service, DTO mappers
        ├── state/               # ChangeNotifier application state backed by live Serverpod endpoints
        └── widgets/             # Reusable ride cards, OpenStreetMap dark canvas, pickers
```

---

## Core Backend Endpoints & Data Models

- **Models (`safar_server/lib/src/models/`)**: `User`, `UserCredential` (`serverOnly`), `UserSession` (`serverOnly`), `Vehicle`, `Ride`, `PassengerRequest`, `RideMatch`, `RideStop`, `RecurringSchedule`, `CompatibilityBreakdown`, `MultiPassengerPlan`, `PassengerCostBreakdown`, `SafarException`.
- **Auth & Users (`UserEndpoint`)**: `registerUser`, `loginUser`, `logoutUser`, `getUserProfile`, `updateUserProfile` using per-user salted 10,000-round HMAC-SHA256 password hashes and SHA-256 hashed bearer tokens.
- **Vehicles (`VehicleEndpoint`)**: `addVehicle`, `getUserVehicles`, `updateVehicle` with strict ownership checks and two-wheeler max-seat enforcement (`<= 2` total seats / `1` pillion).
- **Rides (`RideEndpoint`)**: `createRide`, `getAvailableRides`, `getAvailableRideCards`, `getRideDetails`, `getMyDriverRides`, `updateRide`, `cancelRide`, `completeRide`.
- **Passengers (`PassengerEndpoint`)**: `createPassengerRequest`, `getPassengerRequests`, `getMyPassengerJourneys`, `cancelPassengerRequest`.
- **Matching (`MatchingEndpoint`)**: `findMatches`, `calculateCompatibility`, `optimizeSharedRoute`, `planMultiPassengerRide` (ranks candidates 40% route compatibility, 25% time, 20% detour efficiency, 15% preferences; hard-enforces capacity, pickup-before-dropoff order, detour limit, and departure window; bounded to 3 passengers/bundle).
- **Bookings (`RideMatchEndpoint`)**: `requestToJoin`, `acceptRequest`, `rejectRequest`, `cancelJoinRequest`, `getMatchDetails`, `getConfirmedPassengers` using PostgreSQL `FOR UPDATE` row locking and duplicate-request conflict guards.
- **Demo Mode (`DemoEndpoint`)**: `enterHyderabadDemoMode`, `seedHyderabadRides` (clearly labelled `DEMO MODE`, idempotently seeds Hyderabad Car & Bike rides in PostgreSQL).
- **Health (`HealthEndpoint` + `/health`)**: verifies live PostgreSQL connectivity and query latency.

---

## Environment Configuration

1. **Backend secrets (`safar_server/config/passwords.yaml`)**:
   - `passwords.yaml` is gitignored. Copy `safar_server/config/passwords.example.yaml` to `safar_server/config/passwords.yaml` for custom local overrides if needed.
   - In Serverpod Cloud / production, set `SERVERPOD_DATABASE_PASSWORD` and `SERVERPOD_SERVICE_SECRET` via `serverpod cloud secret` / environment configuration.
2. **PostgreSQL**:
   - Local development and automated tests use Serverpod's **Embedded PostgreSQL** (`safar_server/config/development.yaml` / `test.yaml`), requiring no external Docker or standalone Postgres setup.
3. **Flutter runtime configuration**:
   - `--dart-define=SAFAR_ENV=development|staging|production`
   - `--dart-define=SERVER_URL=https://api.your-serverpod-cloud-domain/` (defaults to `safar_flutter/assets/config.json`: `http://localhost:8080`).

---

## Local Setup & Verification Commands

From `safar/`:

1. **Install dependencies:**
   ```powershell
   dart pub get
   ```
2. **Regenerate Serverpod models & client (only after editing `.spy.yaml` or endpoints):**
   ```powershell
   cd safar_server
   serverpod generate
   ```
3. **Run all static checks & automated tests:**
   ```powershell
   cd safar_server
   dart analyze
   dart test

   cd ..\safar_flutter
   flutter analyze
   flutter test
   ```
4. **Build Flutter Web & bundle into Serverpod (`web/app`):**
   ```powershell
   cd safar_flutter
   flutter build web --base-href / --pwa-strategy=none
   Remove-Item ..\safar_server\web\app -Recurse -Force -ErrorAction SilentlyContinue
   Copy-Item build\web\* ..\safar_server\web\app -Recurse -Force
   ```
5. **Start the Serverpod backend + web app (`:8080` API, `:8082` Web/Health):**
   ```powershell
   cd safar_server
   dart bin/main.dart --mode development --apply-migrations
   ```
   Open `http://localhost:8082/` in any browser, or run Flutter natively in Chrome / Android:
   ```powershell
   cd safar_flutter
   flutter run -d chrome --dart-define=SAFAR_ENV=development --dart-define=SERVER_URL=http://localhost:8080/
   ```
6. **Build Android Release APK:**
   ```powershell
   cd safar_flutter
   flutter build apk --release --dart-define=SAFAR_ENV=production --dart-define=SERVER_URL=<YOUR_SERVERPOD_API_URL>
   ```

---

## Two-Minute Hackathon Demo Script (Repeatable)

1. Open `http://localhost:8082/` → watch the animated vehicle splash screen connect to live Serverpod & PostgreSQL.
2. On Login, click **`DEMO MODE · Seed Hyderabad & Enter`** (idempotently seeds Car & Bike Hyderabad corridors in PostgreSQL and signs in as `Aarav Reddy (Demo)`).
3. **Explore (`Tab 1`)**: Search hubs (`kukatpally`, `hitec`), toggle `All | Car | Bike`, inspect the dark interactive Hyderabad street map (`200px` or fullscreen), and tap **`Request`** on a ride to create a live PostgreSQL join request (`Request Sent` → `View in My Rides`).
4. **Find Ride (`Tab 3`)**: Pick any two campus hubs (or **Use GPS**), pick `Any Vehicle` / `Car Only` / `Bike / Pillion`, adjust seats/window, and tap **`Search Compatible Rides`** to show live ranked compatibility explanations & stop sequence.
5. **Offer Ride (`Tab 2`)**: Toggle **Car** vs **Bike / Two-Wheeler** (notice pillion seat automatically locks to `1`), preview fuel split & animated route corridor, and publish to PostgreSQL.
6. **My Rides (`Tab 4`)**: Switch between **Upcoming**, **Requests & Pending**, **Completed**, and **Cancelled / Rejected**; drivers can **Optimize** (multi-passenger bundle + pickup-before-dropoff timeline), **Accept**, **Reject**, **Complete**, or **Cancel** safely.

---

## Serverpod Cloud Deployment Instructions

SAFAR is configured to deploy exclusively on **Serverpod Cloud** (see `.github/workflows/deploy.yml` and `safar_server/config/production.yaml`):

1. **Authenticate the Serverpod Cloud CLI (one-time browser login):**
   ```powershell
   cd safar_server
   serverpod cloud auth login
   ```
2. **Initialize & launch the Serverpod Cloud project (creates `scloud.yaml` & provisions managed PostgreSQL):**
   ```powershell
   serverpod cloud launch
   ```
3. **Configure `SERVER_URL` & Web Hosting:**
   - Update `safar_server/config/production.yaml` `publicHost` values to match your assigned Serverpod Cloud API/Web URLs.
   - Rebuild the Flutter web bundle pointing to your Serverpod Cloud API URL and copy to `safar_server/web/app/` (served directly by Serverpod Cloud's `FlutterRoute` at `/`, or hosted on compatible static hosting using `--dart-define=SERVER_URL=https://<your-api-host>/`).
   - Run `serverpod cloud deploy` (or create a CI token with `serverpod cloud auth create-token --no-idle-ttl`, set GitHub secret `SERVERPOD_CLOUD_TOKEN`, and push to the `deploy` branch).

---

## Known Limitations & Remaining Tasks

- **Cloud Hosting Activation**: Live deployment to Serverpod Cloud requires an interactive account login (`serverpod cloud auth login` + `serverpod cloud launch`), so the current verified deployment runs locally via Serverpod + Embedded PostgreSQL.
- **Android Release APK Environment**: `AndroidManifest.xml` includes `INTERNET` and location permissions, but building an APK locally (`flutter build apk --release`) requires the Android SDK (`ANDROID_HOME`), which is not installed on the current workstation.
- **Simulated Road Routing Table**: When no external routing API key (OSRM / Google Routes) is configured, `DemoRoadRoutingProvider` estimates road distance using curated Hyderabad road segments and a `1.28x` circuity multiplier over Haversine proximity (explicitly labelled `DEMO_ROAD_ROUTING` / `demo routing` in API responses and UI).
- **Android Keystore Signing**: Local `flutter build apk --release` signs with Android debug keys unless `SERVERPOD_APP_BUILD` + release keystore environment variables (`ANDROID_KEYSTORE_*`) are configured for Play Store distribution.
- **Student Email Verification**: `.edu` / `.ac.*` domains auto-mark as `verified` at registration; full OTP/college-ID email confirmation is not yet enabled for the hackathon MVP.
