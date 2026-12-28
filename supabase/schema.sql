-- Schéma SQL Supabase partagé entre l'équipe Administrateur et l'équipe Coursier

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  email text unique not null,
  phone text,
  role text not null check (role in ('courier', 'supervisor', 'admin')) default 'courier',
  is_active boolean not null default true,
  habilitations text[] not null default '{}',
  vehicle_plate text,
  vehicle_type text,
  created_at timestamptz not null default now()
);

create table if not exists public.tube_types (
  id text primary key,
  label text not null,
  cap_color_hex text not null,
  storage_temp text not null,
  display_order int not null default 1
);

create table if not exists public.pickup_sites (
  id uuid primary key default gen_random_uuid(),
  tournee_id text not null,
  courier_id uuid references public.profiles(id),
  site_code text not null,
  name text not null,
  address text not null,
  latitude double precision not null,
  longitude double precision not null,
  access_instructions text,
  scheduled_time timestamptz not null,
  cut_off_time timestamptz not null,
  is_urgent boolean not null default false,
  urgent_reason text,
  contact_phone text,
  is_photo_required boolean not null default false,
  status text not null check (status in ('locked', 'pending', 'inProgress', 'completed', 'delayed')) default 'pending',
  arrival_timestamp timestamptz,
  departure_timestamp timestamptz,
  collected_tubes jsonb not null default '{}'::jsonb,
  remote_photo_url text,
  incident_report text
);

create table if not exists public.pickup_logs (
  id uuid primary key default gen_random_uuid(),
  site_id text not null,
  arrival_at timestamptz,
  departure_at timestamptz,
  collected_tubes jsonb not null default '{}'::jsonb,
  photo_url text,
  photo_urls jsonb not null default '{}'::jsonb,
  incident_report text,
  synced_at timestamptz not null default now()
);

alter table public.pickup_logs
  add column if not exists photo_urls jsonb not null default '{}'::jsonb;

-- Activation du Temps Réel (Realtime) pour les courses urgentes et la révocation de comptes
alter publication supabase_realtime add table public.pickup_sites;
alter publication supabase_realtime add table public.profiles;

-- Politiques Row Level Security (RLS)
alter table public.profiles enable row level security;
alter table public.pickup_sites enable row level security;
alter table public.pickup_logs enable row level security;

create policy "Courier reads own profile"
  on public.profiles for select
  using (auth.uid() = id);

create policy "Courier reads assigned sites"
  on public.pickup_sites for select
  using (auth.uid() = courier_id);

create policy "Courier inserts pickup logs"
  on public.pickup_logs for insert
  with check (auth.role() = 'authenticated');
