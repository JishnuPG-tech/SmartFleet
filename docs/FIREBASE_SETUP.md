# Firebase Cloud Messaging (FCM) Complete Setup Guide

SmartFleet uses **Firebase Cloud Messaging (FCM)** to send instant push notifications to Drivers (new job assigned, account approved) and Admins (new driver registration, delivery completed).

---

## Step 1: Create a Firebase Project
1. Go to [console.firebase.google.com](https://console.firebase.google.com) and click **Add project**.
2. Name it `SmartFleet` and click **Continue** → **Create project**.

---

## Step 2: Register the Android App
1. In your Firebase project, click the **Android** icon (`Add app`).
2. Enter the **Android package name** from `app/build.gradle.kts` (`applicationId`, e.g. `com.aistudio.smartfleet.vhnklx`).
3. Download **`google-services.json`**.
4. Replace `app/google-services.json` in this repository with your downloaded file.

---

## Step 3: Generate Server Credentials (for Instant Push)
1. In Firebase Console, go to **Project Settings (gear icon) → Service accounts**.
2. Click **Generate new private key** → **Generate key** (downloads a `.json` file).
3. Open the downloaded `.json` file and copy:
   - `project_id` → `FCM_PROJECT_ID`
   - `client_email` → `FCM_CLIENT_EMAIL`
   - `private_key` → `FCM_PRIVATE_KEY`
4. Add those 3 values to **Supabase Dashboard → Edge Functions → Secrets** (or your `.env` file).
