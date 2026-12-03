-- ============================================================
-- VIDEO LEDGER – READ-ONLY HEALTH CHECK
-- Paste into Supabase Dashboard -> SQL Editor -> Run.
-- It only READS. It changes nothing.
-- Run it before and after supabase_setup.sql and compare.
-- ============================================================
select json_build_object(
  'profiles',              (select count(*) from public.profiles),
  'videos',                (select count(*) from public.videos),
  'users',                 (select count(*) from auth.users),
  'users_without_profile', (select count(*) from auth.users u
                             where not exists (select 1 from public.profiles p where p.id = u.id)),
  'unconfirmed_users',     (select count(*) from auth.users where email_confirmed_at is null),
  'avatar_files',          (select count(*) from storage.objects where bucket_id = 'avatars'),
  'buckets',               (select json_agg(json_build_object(
                               'id', id, 'public', public,
                               'size_limit', file_size_limit,
                               'types', allowed_mime_types))
                             from storage.buckets),
  'storage_policies',      (select json_agg(policyname order by policyname) from pg_policies
                             where schemaname = 'storage' and tablename = 'objects'),
  'delete_fn_exists',      (select count(*) from pg_proc where proname = 'delete_my_account')
) as report;

-- Expected AFTER running supabase_setup.sql:
--   users_without_profile = 0
--   buckets: avatars with "public": true, size_limit 2097152
--   storage_policies includes the 4 "...their own avatar" / "publicly accessible" policies
--   delete_fn_exists = 1
