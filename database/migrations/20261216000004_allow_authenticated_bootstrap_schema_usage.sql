begin;
-- The public SECURITY INVOKER RPC delegates to this private, guarded bootstrap function.
-- Allow authenticated callers to resolve the private schema; the schema remains unexposed.
grant usage on schema giro_private to authenticated;
commit;
