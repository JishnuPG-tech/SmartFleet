# SmartFleet — Business Owner & Operations Manual

Welcome to **SmartFleet**. This guide explains how to run your fleet operations, manage drivers and shipments, change Admin login details, and control the app—**with zero coding required**.

---

## 1. How the App Works (Two Roles in One APK)
- **Admin / Fleet Manager:** Logs in with Admin email & password. Sees all shipments, dispatches new jobs, approves/rejects new drivers, views Delivery OTPs, and tracks issues.
- **Driver:** Registers with Name, Phone, Vehicle Plate, Driving License, and PIN. Once approved by Admin, sees assigned jobs, accepts/declines, marks Loading/In Transit/Arriving, and completes **Proof of Delivery (POD)**.

---

## 2. Changing Admin Login Email & Password
1. Open your **Supabase Dashboard → Table Editor → `users`**.
2. Find the row where `role` is `admin` (or `super_admin`).
3. Update the `email` column to your new Admin email.
4. For the password/PIN, update `pin_hash` via your backend `/auth/change-password` endpoint or SQL `crypt('NEW_PASSWORD', gen_salt('bf'))`.

---

## 3. Daily Operations Flow
1. **Approve Drivers:** Open the **Drivers** tab. New registrations show a red notification dot. Tap **Approve** to activate the driver's app in real time.
2. **Dispatch a Job:** Open **New Job**, select Origin, Destination, Cargo, Weight, Consignee Name/Phone, and Driver, then tap **Dispatch**.
3. **Proof of Delivery (POD):**
   - Open the shipment in **Shipments** to view the **Delivery OTP** in **Consignee Details**.
   - Share that OTP with the consignee/driver.
   - The driver enters the OTP, takes a cargo photo, and captures the receiver's signature to mark the trip **Delivered**.

---

## 4. Publishing App Updates (OTA)
1. Bump `versionCode` and `versionName` in `app/build.gradle.kts`.
2. Build the release APK (`./gradlew :app:assembleRelease`).
3. Upload `app-release.apk` to a new **GitHub Release** (e.g. `v1.0.75`).
4. All installed phones automatically detect the new release and prompt the user to **Download & Install** in-app.
