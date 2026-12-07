# Customizing Hubs, Cargo & Admin Pages

This guide explains how a business owner or developer can edit **Origin/Destination Hubs**, **Cargo options**, and **Admin Page labels/items** in the SmartFleet Android app.

---

## 1. How to Update or Add Origin & Destination Hubs

All Origin and Destination hubs shown in the **New Job** dropdowns are defined in:
`app/src/main/java/com/example/data/local/Entities.kt` (inside `object KeralaHubs`).

### Example: Editing or Adding a Hub
Open `Entities.kt` and find `val all = listOf(...)` inside `KeralaHubs`:
```kotlin
HubLocation("KOC", "Kochi", 9.9312, 76.2673),
HubLocation("CLT", "Kozhikode", 11.2588, 75.7804),
```
- **To rename a hub:** Change `"Kochi"` to your hub name (e.g. `"Cochin Port"`).
- **To add a new hub:** Add a new line inside `listOf(...)` with a unique 3-letter code and city name:
  ```kotlin
  HubLocation("BLR", "Bengaluru", 12.9716, 77.5946),
  ```
- **To remove a hub:** Delete its `HubLocation(...)` line.

---

## 2. How to Edit Other Items on Admin Pages

| What You Want to Change | File to Edit |
| --- | --- |
| **New Job Form (Cargo presets, Allowance, Fields)** | `app/src/main/java/com/example/ui/screens/AdminDispatchAndDriversScreens.kt` |
| **Shipments List, Filters, Consignee Details, Timeline** | `app/src/main/java/com/example/ui/screens/AdminShipmentsScreens.kt` |
| **Drivers List & Pending Applications** | `app/src/main/java/com/example/ui/screens/AdminDispatchAndDriversScreens.kt` |
| **All Button Labels, Titles & Malayalam/English Text** | `app/src/main/java/com/example/i18n/AppStrings.kt` |
| **App Name** | `app/src/main/res/values/strings.xml` (`app_name`) |
| **App Colors & Theme** | `app/src/main/java/com/example/ui/theme/Color.kt` |

---

## 3. Rebuild & Publish Your Changes
After editing any file above:
1. Increase `versionCode` (e.g. `1` → `2`) and `versionName` (e.g. `"1.0.0"` → `"1.0.1"`) in `app/build.gradle.kts`.
2. Build the release APK:
   ```bash
   ./gradlew :app:assembleRelease
   ```
3. Upload `app/build/outputs/apk/release/app-release.apk` to a new **GitHub Release** (e.g. `v1.0.1`) so all installed phones receive the OTA update automatically.
