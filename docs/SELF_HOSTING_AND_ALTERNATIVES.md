# Self-Hosting & Alternative Backend Guide (VPS, MongoDB, Firebase)

You can host SmartFleet on **Supabase** (easiest, zero server maintenance), or on **your own VPS/server**, **MongoDB**, or **Firebase**.

---

## Option A: Self-Hosted VPS (Ubuntu + Docker + PostgreSQL + Node/Deno)
1. Rent any Ubuntu 22.04+ VPS (DigitalOcean, Hetzner, AWS EC2, Contabo).
2. Install Docker & Docker Compose:
   ```bash
   curl -fsSL https://get.docker.com | sh
   ```
3. Run PostgreSQL 16 and execute `docs/DATABASE_SCHEMA.sql`.
4. Run your REST API container behind **Nginx** or **Caddy** with automatic HTTPS (`https://api.yourdomain.com`).
5. Update `BASE_URL` in `app/src/main/java/com/example/data/remote/SmartFleetApi.kt` to `https://api.yourdomain.com/` and rebuild the APK.

---

## Option B: Using MongoDB
1. Create a free cluster on [MongoDB Atlas](https://www.mongodb.com/atlas).
2. Create collections: `users`, `shipments`, `proof_of_delivery`, `tracking_pings`.
3. Point your Node.js/Express backend to `MONGODB_URI` and keep the exact same JSON request/response shapes expected by `SmartFleetApi.kt`.

---

## Option C: Using Firebase (Firestore + Cloud Functions)
1. Enable **Firestore Database** and **Cloud Functions** in your Firebase Console.
2. Mirror the `users`, `shipments`, `proof_of_delivery`, and `tracking_pings` collections in Firestore.
3. Expose the REST endpoints via Firebase HTTPS Cloud Functions and set `BASE_URL` in `SmartFleetApi.kt`.
