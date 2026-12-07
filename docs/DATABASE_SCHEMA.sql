-- ==============================================================================
-- SmartFleet Complete PostgreSQL Database Schema (Supabase / Self-Hosted)
-- Run this entire script in Supabase Dashboard -> SQL Editor -> New Query
-- ==============================================================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 1. Users & Drivers
CREATE TABLE IF NOT EXISTS public.users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    role TEXT NOT NULL DEFAULT 'driver' CHECK (role IN ('admin', 'super_admin', 'dispatcher', 'driver')),
    name TEXT NOT NULL,
    phone TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE,
    pin_hash TEXT NOT NULL DEFAULT '',
    vehicle_plate TEXT,
    license_no TEXT,
    status TEXT NOT NULL DEFAULT 'pending_verification',
    fcm_token TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 2. Shipments
CREATE TABLE IF NOT EXISTS public.shipments (
    id TEXT PRIMARY KEY,
    code TEXT UNIQUE NOT NULL,
    origin_city TEXT NOT NULL,
    origin_code TEXT NOT NULL,
    dest_city TEXT NOT NULL,
    dest_code TEXT NOT NULL,
    cargo_title TEXT NOT NULL,
    weight_tons DOUBLE PRECISION NOT NULL DEFAULT 0,
    allowance_amount INTEGER NOT NULL DEFAULT 0,
    receiver_name TEXT NOT NULL,
    receiver_phone TEXT NOT NULL,
    receiver_otp TEXT,
    assigned_driver_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
    truck_plate TEXT,
    status TEXT NOT NULL DEFAULT 'assigned',
    progress DOUBLE PRECISION NOT NULL DEFAULT 0,
    total_distance_km DOUBLE PRECISION NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 3. Proof of Delivery (POD)
CREATE TABLE IF NOT EXISTS public.proof_of_delivery (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    shipment_id TEXT UNIQUE NOT NULL REFERENCES public.shipments(id) ON DELETE CASCADE,
    receiver_name TEXT NOT NULL,
    otp_verified BOOLEAN NOT NULL DEFAULT true,
    photo_url TEXT,
    signature_url TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 4. Indexes
CREATE INDEX IF NOT EXISTS idx_shipments_driver ON public.shipments(assigned_driver_id);
CREATE INDEX IF NOT EXISTS idx_shipments_status ON public.shipments(status);

-- 5. Row-Level Security (RLS)
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.shipments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.proof_of_delivery ENABLE ROW LEVEL SECURITY;
