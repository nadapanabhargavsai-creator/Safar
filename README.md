<div align="center">
  <img src="safar_flutter/assets/images/safar_logo.jpg" alt="SAFAR Logo" width="88" />
  <h1>Safar.</h1>
  <p><strong>One Platform. Endless Connections.</strong></p>
  <p>Campus &amp; city carpooling for students — supporting both <strong>Cars</strong> and <strong>Bikes / Two-Wheelers</strong> with smart route matching, saved places, and fair petrol splits.</p>

  <p>
    <a href="https://safar-hyd.serverpod.space/"><strong>🌐 Live App</strong></a> ·
    <a href="https://safar-hyd.serverpod.space/health"><strong>✅ Health Check</strong></a> ·
    <a href="#-try-it-in-30-seconds"><strong>⚡ Demo Login</strong></a> ·
    <a href="#-run-locally"><strong>💻 Run Locally</strong></a>
  </p>

  <p>
    <img src="https://img.shields.io/badge/Flutter-Web%20%7C%20Mobile%20%7C%20Desktop-02569B?logo=flutter&logoColor=white" alt="Flutter" />
    <img src="https://img.shields.io/badge/Serverpod-4.2-1A1F2B?logo=dart&logoColor=white" alt="Serverpod 4.2" />
    <img src="https://img.shields.io/badge/PostgreSQL-Cloud%20%26%20Embedded-336791?logo=postgresql&logoColor=white" alt="PostgreSQL" />
    <img src="https://img.shields.io/badge/Python-3%20Analytics%20CLI-3776AB?logo=python&logoColor=white" alt="Python 3" />
  </p>
</div>

---

## ✨ Key Features

- **Car & Bike Pooling** — Supports 4-wheelers and 2-wheelers (automatically enforces 1 pillion seat limit for bikes).
- **Google Maps-Style Search** — Live autocomplete across 50+ Hyderabad & CMREC areas (`Kukatpally`, `KPHB`, `CMREC Kandlakoya`, `HITEC City`, `Gachibowli`, `Medchal`, `Kompally`, and more) plus custom locality entry.
- **Saved Places (`Home`, `College`, `Work`)** — Save, edit, or remove favourite locations with GPS support, persisted in browser storage.
- **Smart Route Matching** — Ranks rides by corridor alignment (40%), departure time (25%), detour efficiency (20%), and preferences (15%), with pickup-before-dropoff stop optimization and fair petrol split.
- **Student Profiles & Photos** — Verified `.ac.in` / `.edu` student accounts with salted HMAC-SHA256 passwords, profile editing, and profile photo upload (auto-cropped `256×256` JPEG) or image URL.
- **Safe Booking Flow** — PostgreSQL row-locked seat requests (`Request → Accept / Reject / Cancel / Complete`) so seats never double-book.
- **Python Corridor Analytics** — Zero-dependency Python script for road-distance, fuel-split, CO₂ savings, and live health checks.

---

## ⚡ Try It in 30 Seconds

1. Open **[https://safar-hyd.serverpod.space/](https://safar-hyd.serverpod.space/)**.
2. Click **`DEMO MODE · Seed Hyderabad & Enter`** — or click **`Fill Sample Student Credentials → Continue to Safar`**:
   - **Email:** `aarav.reddy@cmrec.ac.in`
   - **Password:** `safar2026`
3. Explore live rides from **Bhargav Sai**, **Deepak Reddy**, **Umesh Kumar**, **Diya Sharma**, **Rohan Varma**, and **Sneha Kulkarni**.
4. Try typing `kukat` or `cmrec` in search, saving **Home / College / Work**, requesting a seat, or uploading a profile photo.

---

## 🛠 Tech Stack

| Layer | Technology |
| --- | --- |
| **Frontend** | Flutter, Dart, `flutter_map` (OpenStreetMap), Lucide Icons |
| **Backend** | Serverpod 4.2 (Dart) with typed RPC client (`safar_client`) |
| **Database** | PostgreSQL (Serverpod Cloud in prod, Embedded PostgreSQL locally) |
| **Analytics CLI** | Python 3 (stdlib only — `scripts/safar_analytics.py`) |
| **Hosting & CI** | Serverpod Cloud (`safar-hyd`) & GitHub Actions |

---

## 📁 Project Structure

```text
safar/
├── safar_flutter/          # Adaptive Flutter app (Web, Android, Desktop)
├── safar_server/           # Serverpod 4.2 backend, models, endpoints & migrations
│   └── web/app/            # Built Flutter Web bundle served at /
├── safar_client/           # Auto-generated typed Serverpod client
├── scripts/
│   └── safar_analytics.py  # Python fuel-split, CO2 & health probe script
└── .github/workflows/      # CI checks and Serverpod Cloud deploy workflow
```

---

## 💻 Run Locally

> Local dev uses Serverpod's **Embedded PostgreSQL** — no Docker required.

**1. Install dependencies**
```powershell
dart pub get
```

**2. Start the backend (`:8080` API, `:8082` Health)**
```powershell
cd safar_server
dart bin/main.dart --mode development --apply-migrations
```

**3. Launch the Flutter web app** *(in a second terminal)*
```powershell
cd safar_flutter
flutter run -d chrome --dart-define=SAFAR_ENV=development --dart-define=SERVER_URL=http://localhost:8080/
```

**4. Run the Python analytics & live health probe**
```powershell
python scripts/safar_analytics.py --health https://safar-hyd.serverpod.space/health
```

---

## 🚀 Testing & Checks

```powershell
# Backend
cd safar_server
dart analyze
dart test        # 22/22 tests passing

# Frontend
cd ..\safar_flutter
flutter analyze
flutter test     # 6/6 widget tests passing
```

---

## ☁️ Deploy to Serverpod Cloud

```powershell
# 1. Build Flutter Web pointing at your Serverpod Cloud API
cd safar_flutter
flutter build web --base-href / --pwa-strategy=none --dart-define=SAFAR_ENV=production --dart-define=SERVER_URL=https://safar-hyd.api.serverpod.space/
Remove-Item ..\safar_server\web\app -Recurse -Force -ErrorAction SilentlyContinue
Copy-Item build\web\* ..\safar_server\web\app -Recurse -Force

# 2. Deploy backend + web app
cd ..\safar_server
serverpod cloud auth login   # first time only
serverpod cloud deploy
```

| Environment | URL |
| --- | --- |
| **Web App** | `https://safar-hyd.serverpod.space/` |
| **API** | `https://safar-hyd.api.serverpod.space/` |
| **Health** | `https://safar-hyd.serverpod.space/health` |

---

## 📌 Notes & Current MVP Scope

- **Demo Road Routing:** Uses curated Hyderabad road segments with a `1.28×` circuity factor over Haversine distance when no external routing API key is configured.
- **Email Verification:** `.ac.*` and `.edu` student emails auto-verify in the MVP (full OTP verification is planned for future releases).
- **Android APK:** Building a signed release APK requires the Android SDK (`ANDROID_HOME`) and release keystore variables.
- **Hidden Diagnostics Card:** The Serverpod status, `Seed Demo`, and debug toggles are kept commented out in `profile_screen.dart` for a cleaner submission UI.
