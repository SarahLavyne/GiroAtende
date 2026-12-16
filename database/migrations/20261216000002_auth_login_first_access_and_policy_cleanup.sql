begin;
alter table public.profiles add column if not exists must_change_password boolean not null default false;
drop policy if exists favorites_write on public.favorites;
create policy favorites_insert on public.favorites for insert to authenticated with check (giro_private.owns_staff(staff_id));
create policy favorites_update on public.favorites for update to authenticated using (giro_private.owns_staff(staff_id)) with check (giro_private.owns_staff(staff_id));
create policy favorites_delete on public.favorites for delete to authenticated using (giro_private.owns_staff(staff_id));
create index if not exists assignments_staff_id_idx on public.assignments(staff_id);
create index if not exists conditions_staff_id_idx on public.conditions(staff_id);
create index if not exists favorites_staff_id_idx on public.favorites(staff_id);
create index if not exists operational_events_staff_id_idx on public.operational_events(staff_id);
create index if not exists password_requests_profile_id_idx on public.password_requests(profile_id);
create index if not exists status_history_changed_by_idx on public.status_history(changed_by);
create index if not exists status_history_staff_id_idx on public.status_history(staff_id);
create index if not exists ticket_messages_ticket_id_idx on public.ticket_messages(ticket_id);
create index if not exists ticket_owners_owner_id_idx on public.ticket_owners(owner_id);
create or replace function public.complete_first_access()
returns void language plpgsql security definer set search_path = ''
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