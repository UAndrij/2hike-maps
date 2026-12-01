-- 2hike Live Route Conditions & Access Codes (Supabase Stage 2 Schema)
-- Run once in Supabase SQL Editor to enable shared Live updates across all users.

create table if not exists public.route_conditions (
  id bigint generated always as identity primary key,
  route_slug text not null,
  author_name text not null,
  status_tag text not null,
  summary text not null,
  gps_verified boolean default false,
  created_at timestamptz default now()
);

create index if not exists idx_route_conditions_slug on public.route_conditions (route_slug, created_at desc);

create table if not exists public.access_codes (
  id bigint generated always as identity primary key,
  code text unique not null,
  plan_name text default 'season',
  duration_days int not null default 30,
  is_active boolean default true,
  activated_by_email text,
  created_at timestamptz default now()
);

alter table public.route_conditions enable row level security;
alter table public.access_codes enable row level security;

create policy "Public read route_conditions" on public.route_conditions for select using (true);
create policy "Public insert route_conditions" on public.route_conditions for insert with check (true);
create policy "Public read active access_codes" on public.access_codes for select using (is_active = true);

-- Example starter codes (matching Selldone Virtual product 745155):
insert into public.access_codes (code, plan_name, duration_days)
values
  ('2HIKE-LIVE', '1 місяць', 30),
  ('2HIKE-SEASON', 'Сезон 6 міс', 180),
  ('2HIKE-CLUB', 'Річний Клуб', 365)
on conflict (code) do nothing;
