-- Per-user progress and quiz attempts — own-row read/write only.

create table user_lesson_progress (
  user_id uuid not null references profiles(id) on delete cascade,
  lesson_id uuid not null references lessons(id) on delete cascade,
  status text not null default 'locked' check (status in ('locked', 'current', 'completed')),
  score int,
  attempts int not null default 0,
  completed_at timestamptz,
  updated_at timestamptz not null default now(),
  primary key (user_id, lesson_id)
);

create trigger user_lesson_progress_set_updated_at
  before update on user_lesson_progress
  for each row execute function set_updated_at();

create table user_quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references profiles(id) on delete cascade,
  question_id uuid not null references quiz_questions(id) on delete cascade,
  selected_option_key text not null check (selected_option_key in ('a', 'b', 'c', 'd')),
  is_correct boolean not null,
  attempt_number int not null default 1,
  created_at timestamptz not null default now()
);

alter table user_lesson_progress enable row level security;
alter table user_quiz_attempts enable row level security;

create policy "user_lesson_progress: own row select" on user_lesson_progress
  for select using (auth.uid() = user_id);
create policy "user_lesson_progress: own row insert" on user_lesson_progress
  for insert with check (auth.uid() = user_id);
create policy "user_lesson_progress: own row update" on user_lesson_progress
  for update using (auth.uid() = user_id);

create policy "user_quiz_attempts: own row select" on user_quiz_attempts
  for select using (auth.uid() = user_id);
create policy "user_quiz_attempts: own row insert" on user_quiz_attempts
  for insert with check (auth.uid() = user_id);
