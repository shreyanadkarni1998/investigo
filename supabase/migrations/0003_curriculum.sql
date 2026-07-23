-- Curriculum catalog: public-read (any authenticated user), admin-write only.

create table phases (
  id text primary key,               -- 'beginner' | 'intermediate' | 'advanced' | 'certification'
  title text not null,
  subtitle text not null,
  order_index int not null unique
);

create table lessons (
  id uuid primary key default gen_random_uuid(),
  phase_id text not null references phases(id) on delete cascade,
  slug text not null unique,
  order_index int not null,          -- 1-based position within phase
  title text not null,
  status text not null default 'stub' check (status in ('authored', 'stub')),
  created_at timestamptz not null default now(),
  unique (phase_id, order_index)
);

-- One row per lesson holding the rich content template (Learning Outcomes,
-- 4 concepts w/ explanation+example, Live Market Insight, Key Takeaways,
-- Common Mistakes, Portfolio Challenge, Lesson Summary).
create table lesson_content (
  lesson_id uuid primary key references lessons(id) on delete cascade,
  learning_outcomes text[] not null default '{}',
  concepts jsonb not null default '[]',   -- [{ "heading": "...", "explanation": "...", "example": "..." }, ...]
  market_insight text,
  key_takeaways text[] not null default '{}',
  common_mistakes text[] not null default '{}',
  portfolio_challenge text,
  lesson_summary text,
  xp_reward int not null default 50,
  coins_reward int not null default 20,
  updated_at timestamptz not null default now()
);

create trigger lesson_content_set_updated_at
  before update on lesson_content
  for each row execute function set_updated_at();

create table quiz_questions (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references lessons(id) on delete cascade,
  order_index int not null,          -- 1..10
  prompt text not null,
  correct_option_key text not null check (correct_option_key in ('a', 'b', 'c', 'd')),
  correct_explanation text not null,
  incorrect_explanation text not null,
  unique (lesson_id, order_index)
);

create table quiz_options (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references quiz_questions(id) on delete cascade,
  option_key text not null check (option_key in ('a', 'b', 'c', 'd')),
  label text not null,
  unique (question_id, option_key)
);

alter table phases enable row level security;
alter table lessons enable row level security;
alter table lesson_content enable row level security;
alter table quiz_questions enable row level security;
alter table quiz_options enable row level security;

create policy "phases: read (authenticated)" on phases
  for select using (auth.role() = 'authenticated');
create policy "phases: admin write insert" on phases
  for insert with check (is_admin(auth.uid()));
create policy "phases: admin write update" on phases
  for update using (is_admin(auth.uid()));
create policy "phases: admin write delete" on phases
  for delete using (is_admin(auth.uid()));

create policy "lessons: read (authenticated)" on lessons
  for select using (auth.role() = 'authenticated');
create policy "lessons: admin write insert" on lessons
  for insert with check (is_admin(auth.uid()));
create policy "lessons: admin write update" on lessons
  for update using (is_admin(auth.uid()));
create policy "lessons: admin write delete" on lessons
  for delete using (is_admin(auth.uid()));

create policy "lesson_content: read (authenticated)" on lesson_content
  for select using (auth.role() = 'authenticated');
create policy "lesson_content: admin write insert" on lesson_content
  for insert with check (is_admin(auth.uid()));
create policy "lesson_content: admin write update" on lesson_content
  for update using (is_admin(auth.uid()));
create policy "lesson_content: admin write delete" on lesson_content
  for delete using (is_admin(auth.uid()));

create policy "quiz_questions: read (authenticated)" on quiz_questions
  for select using (auth.role() = 'authenticated');
create policy "quiz_questions: admin write insert" on quiz_questions
  for insert with check (is_admin(auth.uid()));
create policy "quiz_questions: admin write update" on quiz_questions
  for update using (is_admin(auth.uid()));
create policy "quiz_questions: admin write delete" on quiz_questions
  for delete using (is_admin(auth.uid()));

create policy "quiz_options: read (authenticated)" on quiz_options
  for select using (auth.role() = 'authenticated');
create policy "quiz_options: admin write insert" on quiz_options
  for insert with check (is_admin(auth.uid()));
create policy "quiz_options: admin write update" on quiz_options
  for update using (is_admin(auth.uid()));
create policy "quiz_options: admin write delete" on quiz_options
  for delete using (is_admin(auth.uid()));
