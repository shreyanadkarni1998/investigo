-- is_admin(): security definer helper reused by every admin-write RLS policy.
-- Runs with elevated rights internally (so it isn't blocked by the caller's
-- own RLS on profiles) but only ever returns a boolean.
create or replace function is_admin(uid uuid)
returns boolean
language sql
security definer
set search_path = public
stable
as $$
  select exists(
    select 1 from profiles where id = uid and role = 'admin'
  );
$$;
