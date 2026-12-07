# Backend & Database Deployment Guide (Step-by-Step)

This guide explains how to host the SmartFleet database and backend on **Supabase** and connect it to the Android APK—even if you are not a backend developer.

---

## Step 1: Create a Free Supabase Project
1. Go to [supabase.com](https://supabase.com) and sign in.
2. Click **New Project**, choose a name (e.g. `SmartFleet`), set a strong **Database Password** (save it!), and select your nearest region.
3. Wait ~1 minute for the project to finish provisioning.

---

## Step 2: Get Your API Keys & Project Ref
1. Open **Project Settings → API** in your Supabase Dashboard.
2. Copy:
   - **Project URL** (`https://YOUR_PROJECT_REF.supabase.co`)
   - **anon / public** key
   - **service_role** key (keep this secret!)
3. Copy your **Project Ref** (the random letters in your URL, e.g. `mmxpbgslpxjojylkppbq`).

---

## Step 3: Set Up the Database Tables
1. In Supabase Dashboard, open **SQL Editor → New Query**.
2. Paste your schema/migration SQL files and click **Run** (or run via CLI):
   ```bash
   npx supabase login
   npx supabase link --project-ref YOUR_PROJECT_REF
   npx supabase db push --remote
   ```

---

## Step 4: Deploy the Backend Edge Function (`api`)
1. From the repository root, run:
   ```bash
   npx supabase@latest functions deploy api --no-verify-jwt --remote=YOUR_PROJECT_REF --yes
   ```
2. Add your secrets in **Supabase Dashboard → Edge Functions → Secrets**:
   - `SUPABASE_URL`
   - `SUPABASE_SERVICE_ROLE_KEY`
   - `FCM_PROJECT_ID`, `FCM_CLIENT_EMAIL`, `FCM_PRIVATE_KEY` (for push notifications)

---

## Step 5: Connect the Android APK to Your Backend
Open the Android project in `C:\Users\JISHNU PG\Music\SmartFleet` and update:
1. **API Base URL & Anon Key:** `app/src/main/java/com/example/data/remote/SmartFleetApi.kt` — replace the `BASE_URL` with `https://YOUR_PROJECT_REF.supabase.co/functions/v1/api/` and your `anon` key.
2. **Firebase Push Notifications:** Replace `app/google-services.json` with your own Firebase project's `google-services.json`.
3. **OTA Updates:** In `app/src/main/java/com/example/ota/OtaUpdateManager.kt`, update `VERSION_JSON_URL` and `GITHUB_LATEST_RELEASE_URL` to point to your GitHub repository.
4. **Build the APK:**
   ```bash
   ./gradlew :app:assembleRelease
   ```
   The signed APK will be at `app/build/outputs/apk/release/app-release.apk`.
