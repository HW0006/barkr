-- ============================================================
-- Barkr — Supabase setup
-- Run this in the Supabase SQL editor (Dashboard → SQL Editor).
-- Creates the dogs / walkers / bookings tables, seeds the 3
-- demo walkers, and sets up Row Level Security for the anon key.
-- ============================================================

create extension if not exists pgcrypto;

-- Dogs the user adds in the app
create table if not exists public.dogs (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  breed text,
  emoji text,
  created_at timestamptz not null default now()
);

-- Walker directory shown in the booking flow
create table if not exists public.walkers (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  emoji text,
  rating numeric,
  walks int,
  specialty text,
  rate numeric
);

-- Confirmed bookings (one row per booking)
create table if not exists public.bookings (
  id uuid primary key default gen_random_uuid(),
  dog_name text,
  walker_name text,
  minutes int,
  price numeric,
  activity text,
  created_at timestamptz not null default now()
);

-- Seed the 3 demo walkers (same data as the app's built-in list)
insert into public.walkers (name, emoji, rating, walks, specialty, rate) values
  ('Renata O.', '🧑🏽', 4.98, 612, 'Walk', 0.9),
  ('Devon K.', '🧑🏻', 4.86, 214, 'Hike', 0.7),
  ('Priya S.', '🧑🏾', 4.93, 389, 'Run', 0.8);

-- Row Level Security: anon can read everything, and can insert
-- dogs + bookings. (No anon insert/update/delete on walkers.)
alter table public.dogs enable row level security;
alter table public.walkers enable row level security;
alter table public.bookings enable row level security;

create policy "anon can read dogs" on public.dogs
  for select to anon using (true);
create policy "anon can add dogs" on public.dogs
  for insert to anon with check (true);

create policy "anon can read walkers" on public.walkers
  for select to anon using (true);

create policy "anon can read bookings" on public.bookings
  for select to anon using (true);
create policy "anon can add bookings" on public.bookings
  for insert to anon with check (true);
