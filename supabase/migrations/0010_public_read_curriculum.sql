-- InvestiGo no longer has accounts — every request reads as the `anon` role,
-- not `authenticated`. Replace the old authenticated-only read policies on
-- the curriculum tables with true public-read (still admin-write only via
-- the existing is_admin() policies, which are untouched).

drop policy "phases: read (authenticated)" on phases;
create policy "phases: public read" on phases
  for select using (true);

drop policy "lessons: read (authenticated)" on lessons;
create policy "lessons: public read" on lessons
  for select using (true);

drop policy "lesson_content: read (authenticated)" on lesson_content;
create policy "lesson_content: public read" on lesson_content
  for select using (true);

drop policy "quiz_questions: read (authenticated)" on quiz_questions;
create policy "quiz_questions: public read" on quiz_questions
  for select using (true);

drop policy "quiz_options: read (authenticated)" on quiz_options;
create policy "quiz_options: public read" on quiz_options
  for select using (true);
