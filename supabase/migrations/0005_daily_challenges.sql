-- Daily Games: 5 authored market-scenario questions, public-read/admin-write
-- catalog + own-row attempts (one completion per user per day).

create table daily_challenge_questions (
  id uuid primary key default gen_random_uuid(),
  order_index int not null unique,   -- 1..5
  prompt text not null,
  correct_option_key text not null check (correct_option_key in ('a', 'b', 'c', 'd')),
  correct_explanation text not null,
  incorrect_explanation text not null
);

create table daily_challenge_options (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references daily_challenge_questions(id) on delete cascade,
  option_key text not null check (option_key in ('a', 'b', 'c', 'd')),
  label text not null,
  unique (question_id, option_key)
);

create table user_daily_challenge_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references profiles(id) on delete cascade,
  challenge_date date not null default current_date,
  score int not null,
  xp_earned int not null,
  coins_earned int not null,
  created_at timestamptz not null default now(),
  unique (user_id, challenge_date)
);

alter table daily_challenge_questions enable row level security;
alter table daily_challenge_options enable row level security;
alter table user_daily_challenge_attempts enable row level security;

create policy "daily_challenge_questions: read (authenticated)" on daily_challenge_questions
  for select using (auth.role() = 'authenticated');
create policy "daily_challenge_questions: admin write insert" on daily_challenge_questions
  for insert with check (is_admin(auth.uid()));
create policy "daily_challenge_questions: admin write update" on daily_challenge_questions
  for update using (is_admin(auth.uid()));
create policy "daily_challenge_questions: admin write delete" on daily_challenge_questions
  for delete using (is_admin(auth.uid()));

create policy "daily_challenge_options: read (authenticated)" on daily_challenge_options
  for select using (auth.role() = 'authenticated');
create policy "daily_challenge_options: admin write insert" on daily_challenge_options
  for insert with check (is_admin(auth.uid()));
create policy "daily_challenge_options: admin write update" on daily_challenge_options
  for update using (is_admin(auth.uid()));
create policy "daily_challenge_options: admin write delete" on daily_challenge_options
  for delete using (is_admin(auth.uid()));

create policy "user_daily_challenge_attempts: own row select" on user_daily_challenge_attempts
  for select using (auth.uid() = user_id);
create policy "user_daily_challenge_attempts: own row insert" on user_daily_challenge_attempts
  for insert with check (auth.uid() = user_id);
