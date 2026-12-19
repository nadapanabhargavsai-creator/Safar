# SAFAR — Your journey, shared.

Student-powered carpooling application built with **Flutter**, **Dart**, **Serverpod 4.2**, and **PostgreSQL**.

## Workspace Structure

```text
safar/
├── .env.example                 # Environment variable reference
├── pubspec.yaml                 # Dart pub workspace root
├── safar_server/                # Serverpod backend + Embedded PostgreSQL config
│   ├── bin/main.dart            # Server entrypoint
│   ├── config/
│   │   ├── development.yaml     # Local dev config (Embedded PostgreSQL)
│   │   ├── test.yaml            # Automated test config (Embedded PostgreSQL)
│   │   ├── staging.yaml         # Staging config
│   │   ├── production.yaml      # Production config
│   │   └── passwords.example.yaml
│   ├── lib/src/
│   │   ├── health/              # HealthStatus model, HealthService, HealthEndpoint
│   │   ├── greetings/           # Baseline GreetingEndpoint
│   │   └── web/routes/          # HTTP routes (/health, /assets/assets/config.json)
│   └── test/integration/        # Serverpod + PostgreSQL integration tests
├── safar_client/                # Generated Serverpod client (do not edit manually)
└── safar_flutter/               # Flutter frontend
    ├── assets/config.json       # Default local API URL fallback
    ├── lib/src/
    │   ├── config/              # Environment-aware AppConfig
    │   ├── logging/             # Structured client logger
    │   ├── services/            # Serverpod RPC wrapper & error handling
    │   ├── theme/               # Material 3 SAFAR theme
    │   └── screens/             # Home & health verification UI
    └── test/                    # Flutter widget tests
```

## Environment Configuration

1. **Backend secrets (`safar_server/config/passwords.yaml`)**:
   - `config/passwords.yaml` is gitignored. Never commit real credentials.
   - For local development, `serverpod create` generated `safar_server/config/passwords.yaml`. If missing, copy `safar_server/config/passwords.example.yaml` to `safar_server/config/passwords.yaml`.
   - For staging/production, provide `SERVERPOD_DATABASE_PASSWORD` and `SERVERPOD_SERVICE_SECRET` via environment variables or Serverpod Cloud secrets, and set `SERVERPOD_RUN_MODE` (`development`, `test`, `staging`, or `production`).
2. **PostgreSQL**:
   - Local development and tests use Serverpod's **Embedded PostgreSQL** (`dataPath: .serverpod/development/pgdata` in `safar_server/config/development.yaml`). No separate PostgreSQL or Docker installation is required to run locally.
3. **Flutter runtime configuration**:
   - `--dart-define=SAFAR_ENV=development|staging|production` (defaults to `development`).
   - `--dart-define=SERVER_URL=http://localhost:8080/` (optional override; otherwise reads `safar_flutter/assets/config.json`).

## Local Setup & Run Commands

From `safar/`:

1. **Resolve workspace dependencies:**
   ```powershell
   dart pub get
   ```
2. **Generate Serverpod protocol & client code (after editing `.spy.yaml` or endpoints):**
   ```powershell
   cd safar_server
   serverpod generate
   ```
3. **Run static analysis and tests:**
   ```powershell
   cd safar_server
   dart analyze
   dart test

   cd ..\safar_flutter
   flutter analyze
   flutter test
   ```
4. **Start the Serverpod backend (boots Embedded PostgreSQL + API on `:8080` + Web/Health on `:8082`):**
   ```powershell
   cd safar_server
   dart bin/main.dart --mode development --apply-migrations
   ```
   *(Or run `serverpod start` from `safar/` for full hot-reload runner mode.)*
5. **Start the Flutter application (Chrome web example):**
   ```powershell
   cd safar_flutter
   flutter run -d chrome --dart-define=SAFAR_ENV=development --dart-define=SERVER_URL=http://localhost:8080/
   ```

## Health Check Endpoints

- **Serverpod RPC:** `client.health.check()` → returns `BackendHealth` with PostgreSQL status & latency.
- **HTTP Route:** `GET http://localhost:8082/health` → returns JSON readiness payload.
