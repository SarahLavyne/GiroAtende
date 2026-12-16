begin;
grant update(must_change_password) on public.profiles to authenticated;
drop policy if exists profile_update_self on public.profiles;
create policy profile_update_self on public.profiles for update to authenticated
using (id = (select auth.uid()) and active = true)
with check (id = (select auth.uid()) and active = true);
create or replace function public.complete_first_access()
returns void
language plpgsql
security invoker
set search_path = ''
as $$
begin
  if auth.uid() is null then raise exception 'Sessão não autenticada'; end if;
  update public.profiles set must_change_password=false where id=auth.uid() and active=true;
  if not found then raise exception 'Perfil não autorizado'; end if;
end;
$$;
revoke all on function public.complete_first_access() from public,anon;
grant execute on function public.complete_first_access() to authenticated;
commit;