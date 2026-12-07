# SmartFleet — Android Fleet Dispatch & Logistics App

**SmartFleet** is a Kotlin + Jetpack Compose Android application for fleet dispatch, driver management, and Proof-of-Delivery (POD) verification.

---

## Repository Structure

```text
SmartFleet/
├── app/
│   ├── build.gradle.kts              # App versionCode, versionName, dependencies, signing
│   ├── google-services.json          # Firebase Cloud Messaging config
│   └── src/main/java/com/example/
│       ├── MainActivity.kt           # Entry point & runtime permissions
│       ├── data/
│       │   ├── local/                # Room DB, Entities, SmartFleetDao
│       │   ├── remote/               # Retrofit API client (SmartFleetApi.kt)
│       │   └── repository/           # Offline-first sync (SmartFleetRepository.kt)
│       ├── ota/                      # WorkManager OTA updater (OtaUpdateManager.kt, OtaDownloadWorker.kt)
│       ├── notifications/            # FCM push service
│       └── ui/
│           ├── SmartFleetApp.kt      # Navigation & role routing
│           ├── SmartFleetViewModel.kt
│           ├── components/           # Reusable Material 3 components
│           └── screens/              # Admin, Driver, Auth, POD, Settings screens
├── docs/
│   └── BACKEND_DEPLOYMENT.md         # Step-by-step Supabase & APK setup guide
├── .env.example                      # Environment variables template
├── LICENSE                           # MIT License
└── README.md
```

---

## Where to Edit & Customize the APK

| What to Change | File Path |
| --- | --- |
| **App Version (`versionCode` / `versionName`)** | `app/build.gradle.kts` |
| **Backend API URL & Supabase Key** | `app/src/main/java/com/example/data/remote/SmartFleetApi.kt` |
| **GitHub OTA Update Repo** | `app/src/main/java/com/example/ota/OtaUpdateManager.kt` |
| **Firebase Push Notifications** | `app/google-services.json` |
| **App Name & Strings** | `app/src/main/res/values/strings.xml` & `i18n/AppStrings.kt` |

---

## Backend & Database Setup

See [`docs/BACKEND_DEPLOYMENT.md`](docs/BACKEND_DEPLOYMENT.md) for a complete, non-technical step-by-step guide to hosting the database and Edge Functions on Supabase and connecting them to this APK.

---

## Build Release APK

```bash
./gradlew :app:assembleRelease
```

Output APK: `app/build/outputs/apk/release/app-release.apk`
