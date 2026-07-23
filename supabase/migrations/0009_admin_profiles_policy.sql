-- Admins need to list all profiles for the /admin/users surface.
create policy "profiles: admin select all" on profiles
  for select using (is_admin(auth.uid()));

-- Security fix: the original "update own" policy (0001) has no column
-- restriction, so an authenticated user could otherwise set their own
-- role to 'admin' via a plain client update. This trigger silently
-- reverts any attempted role change unless the caller is already an admin.
create or replace function protect_profile_role()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  if not is_admin(auth.uid()) and new.role is distinct from old.role then
    new.role := old.role;
  end if;
  return new;
end;
$$;

create trigger profiles_protect_role
  before update on profiles
  for each row execute function protect_profile_role();
