-- Read-only function called every 3 days by .github/workflows/keepalive.yml,
-- so the free Supabase project is never paused for inactivity. Already applied.
create or replace function public.keepalive() returns timestamptz
language sql stable set search_path = '' as $$ select now(); $$;
revoke all on function public.keepalive() from public;
grant execute on function public.keepalive() to anon, authenticated;
