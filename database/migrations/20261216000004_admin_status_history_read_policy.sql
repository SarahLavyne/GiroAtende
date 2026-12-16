-- Permite que administradores consultem o histórico de alterações de status.
-- A tabela continua protegida por RLS; usuários comuns não recebem acesso.
create policy status_history_admin_read
on public.status_history
for select
to authenticated
using ((select giro_private.role_of_me()) = 'admin');
