-- Achievements & certificates: public-read catalog / admin-write, own-row unlock state.

create table achievements (
  id text primary key,               -- 'beginner_investor', '10_day_streak', ...
  title text not null,
  description text,
  icon text,                         -- emoji placeholder, per design's "assets" note
  created_at timestamptz not null default now()
);

create table user_achievements (
  user_id uuid not null references profiles(id) on delete cascade,
  achievement_id text not null references achievements(id) on delete cascade,
  earned_at timestamptz not null default now(),
  primary key (user_id, achievement_id)
);

create table certificates (
  id text primary key,               -- 'beginner_investor_cert'
  title text not null,
  phase_id text references phases(id)
);

create table user_certificates (
  user_id uuid not null references profiles(id) on delete cascade,
  certificate_id text not null references certificates(id) on delete cascade,
  status text not null default 'in_progress' check (status in ('in_progress', 'earned')),
  earned_at timestamptz,
  primary key (user_id, certificate_id)
);

alter table achievements enable row level security;
alter table user_achievements enable row level security;
alter table certificates enable row level security;
alter table user_certificates enable row level security;

create policy "achievements: read (authenticated)" on achievements
  for select using (auth.role() = 'authenticated');
create policy "achievements: admin write insert" on achievements
  for insert with check (is_admin(auth.uid()));
create policy "achievements: admin write update" on achievements
  for update using (is_admin(auth.uid()));
create policy "achievements: admin write delete" on achievements
  for delete using (is_admin(auth.uid()));

create policy "user_achievements: own row select" on user_achievements
  for select using (auth.uid() = user_id);
create policy "user_achievements: own row insert" on user_achievements
  for insert with check (auth.uid() = user_id);

create policy "certificates: read (authenticated)" on certificates
  for select using (auth.role() = 'authenticated');
create policy "certificates: admin write insert" on certificates
  for insert with check (is_admin(auth.uid()));
create policy "certificates: admin write update" on certificates
  for update using (is_admin(auth.uid()));
create policy "certificates: admin write delete" on certificates
  for delete using (is_admin(auth.uid()));

create policy "user_certificates: own row select" on user_certificates
  for select using (auth.uid() = user_id);
create policy "user_certificates: own row insert" on user_certificates
  for insert with check (auth.uid() = user_id);
create policy "user_certificates: own row update" on user_certificates
  for update using (auth.uid() = user_id);
