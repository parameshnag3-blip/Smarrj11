-- SMARTEJ 11 Supabase starter schema
-- Run in Supabase SQL Editor only after creating a project.
-- No wallet, deposits, paid contests, cash prizes or withdrawals.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'Fan',
  created_at timestamptz not null default now()
);

create table if not exists public.fantasy_teams (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  sport text not null check (sport in ('Cricket','Football','Kabaddi')),
  team_name text not null default 'My Practice Team',
  captain text not null,
  vice_captain text not null,
  credits_used integer not null check (credits_used between 1 and 100),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (captain <> vice_captain)
);

create table if not exists public.fantasy_team_players (
  id uuid primary key default gen_random_uuid(),
  fantasy_team_id uuid not null references public.fantasy_teams(id) on delete cascade,
  player_name text not null,
  player_role text not null,
  credit_cost integer not null check (credit_cost between 1 and 100),
  created_at timestamptz not null default now(),
  unique (fantasy_team_id, player_name)
);

create table if not exists public.arena_points (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  activity_key text not null,
  points integer not null check (points between 0 and 100),
  created_at timestamptz not null default now(),
  unique (user_id, activity_key)
);

create index if not exists fantasy_teams_user_id_idx on public.fantasy_teams(user_id);
create index if not exists arena_points_user_id_idx on public.arena_points(user_id);

alter table public.profiles enable row level security;
alter table public.fantasy_teams enable row level security;
alter table public.fantasy_team_players enable row level security;
alter table public.arena_points enable row level security;

drop policy if exists "profile read own" on public.profiles;
create policy "profile read own" on public.profiles for select to authenticated using (auth.uid() = id);
drop policy if exists "profile update own" on public.profiles;
create policy "profile update own" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
drop policy if exists "profile create own" on public.profiles;
create policy "profile create own" on public.profiles for insert to authenticated with check (auth.uid() = id);

drop policy if exists "teams read own" on public.fantasy_teams;
create policy "teams read own" on public.fantasy_teams for select to authenticated using (auth.uid() = user_id);
drop policy if exists "teams create own" on public.fantasy_teams;
create policy "teams create own" on public.fantasy_teams for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "teams update own" on public.fantasy_teams;
create policy "teams update own" on public.fantasy_teams for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "teams delete own" on public.fantasy_teams;
create policy "teams delete own" on public.fantasy_teams for delete to authenticated using (auth.uid() = user_id);

drop policy if exists "players access through own team" on public.fantasy_team_players;
create policy "players access through own team" on public.fantasy_team_players for all to authenticated
using (exists (select 1 from public.fantasy_teams t where t.id = fantasy_team_id and t.user_id = auth.uid()))
with check (exists (select 1 from public.fantasy_teams t where t.id = fantasy_team_id and t.user_id = auth.uid()));

drop policy if exists "points read own" on public.arena_points;
create policy "points read own" on public.arena_points for select to authenticated using (auth.uid() = user_id);
-- Deliberately no client insert/update policy for points.
-- Award points only through a trusted server/Edge Function after validating an activity.

-- Admin privileges must be checked server-side using trusted auth claims or a
-- private server-managed role table. Never grant admin by editing a public profile.

-- Create a profile automatically when a user signs up.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(nullif(new.raw_user_meta_data ->> 'display_name', ''), 'Fan'))
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- Keep fantasy-team updated_at reliable for future server-backed sync.
create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists set_fantasy_teams_updated_at on public.fantasy_teams;
create trigger set_fantasy_teams_updated_at
  before update on public.fantasy_teams
  for each row execute procedure public.set_updated_at();
