-- Weekly leaderboard: aggregates real user XP earned from daily challenges
-- this week, unioned with a couple of "bot" rows so the board isn't empty
-- at launch. security definer so it can read across all users' attempts
-- (which are otherwise own-row-only via RLS) while only ever exposing
-- display_name/avatar_initial/weekly_xp — never raw profile rows.

create or replace function get_weekly_leaderboard()
returns table (
  rank bigint,
  display_name text,
  avatar_initial text,
  weekly_xp bigint,
  is_you boolean
)
language sql
security definer
set search_path = public
stable
as $$
  with real_scores as (
    select
      p.id as user_id,
      p.display_name,
      p.avatar_initial,
      coalesce(sum(a.xp_earned), 0)::bigint as weekly_xp
    from profiles p
    left join user_daily_challenge_attempts a
      on a.user_id = p.id
      and a.challenge_date >= date_trunc('week', current_date)::date
    group by p.id, p.display_name, p.avatar_initial
  ),
  bot_scores as (
    select * from (values
      ('Priya S.', 'P', 1240::bigint),
      ('Devon K.', 'D', 790::bigint)
    ) as bots(display_name, avatar_initial, weekly_xp)
  ),
  combined as (
    select display_name, avatar_initial, weekly_xp, (user_id = auth.uid()) as is_you
    from real_scores
    where weekly_xp > 0 or user_id = auth.uid()
    union all
    select display_name, avatar_initial, weekly_xp, false as is_you
    from bot_scores
  )
  select
    row_number() over (order by weekly_xp desc) as rank,
    display_name,
    avatar_initial,
    weekly_xp,
    is_you
  from combined
  order by weekly_xp desc
  limit 20;
$$;

grant execute on function get_weekly_leaderboard() to authenticated;
