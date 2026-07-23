-- Extensions
create extension if not exists pgcrypto;

-- updated_at helper, reused by every table with an updated_at column
create or replace function set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- profiles: 1:1 with auth.users
create table profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'Investor',
  avatar_initial text generated always as (upper(left(display_name, 1))) stored,
  role text not null default 'user' check (role in ('user', 'admin')),
  onboarding_completed boolean not null default false,
  experience text check (experience in ('never', 'some', 'exp')),
  goals text[] not null default '{}',
  risk text check (risk in ('conservative', 'balanced', 'aggressive')),
  xp integer not null default 0,
  coins integer not null default 0,
  streak_days integer not null default 0,
  last_activity_date date,
  level integer not null default 1,
  cash_balance numeric(12, 2) not null default 0,
  dark_mode boolean not null default false,
  notifications_enabled boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger profiles_set_updated_at
  before update on profiles
  for each row execute function set_updated_at();

-- auto-create a profile row when a new auth user signs up
create or replace function handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, display_name)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', new.raw_user_meta_data ->> 'name', 'Investor')
  );
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function handle_new_user();

alter table profiles enable row level security;

create policy "profiles: select own" on profiles
  for select using (auth.uid() = id);

create policy "profiles: update own" on profiles
  for update using (auth.uid() = id);
