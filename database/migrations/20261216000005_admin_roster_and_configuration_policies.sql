begin;
grant select, insert, update on public.staff to authenticated;
grant select, insert, update on public.staff_details to authenticated;
grant select, insert, update, delete on public.desks to authenticated;
grant select, update on public.rotation_settings to authenticated;

drop policy if exists status_change on public.staff;
create policy staff_admin_insert on public.staff for insert to authenticated
with check ((select giro_private.role_of_me()) = 'admin');
create policy staff_admin_update on public.staff for update to authenticated
using ((select giro_private.role_of_me()) = 'admin')
with check ((select giro_private.role_of_me()) = 'admin');
create policy staff_self_status_update on public.staff for update to authenticated
using (active and user_id = (select auth.uid()) and (select giro_private.role_of_me()) = 'user')
with check (active and user_id = (select auth.uid()) and (select giro_private.role_of_me()) = 'user');

create policy staff_details_admin_insert on public.staff_details for insert to authenticated
with check ((select giro_private.role_of_me()) = 'admin');
create policy staff_details_admin_update on public.staff_details for update to authenticated
using ((select giro_private.role_of_me()) = 'admin')
with check ((select giro_private.role_of_me()) = 'admin');

create policy desks_admin_insert on public.desks for insert to authenticated
with check ((select giro_private.role_of_me()) = 'admin');
create policy desks_admin_update on public.desks for update to authenticated
using ((select giro_private.role_of_me()) = 'admin')
with check ((select giro_private.role_of_me()) = 'admin');
create policy desks_admin_delete on public.desks for delete to authenticated
using ((select giro_private.role_of_me()) = 'admin');

create policy rotation_settings_admin_update on public.rotation_settings for update to authenticated
using ((select giro_private.role_of_me()) = 'admin')
with check ((select giro_private.role_of_me()) = 'admin');
commit;
