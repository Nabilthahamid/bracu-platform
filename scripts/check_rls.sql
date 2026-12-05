-- Lists every ordinary table in the public schema that has no RLS enabled
-- or has no policy. CI fails if this returns any row.
select c.relname as table_name,
       c.relrowsecurity as rls_enabled,
       (select count(*) from pg_policy p where p.polrelid = c.oid) as policy_count
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relkind in ('r', 'p')
  and not c.relispartition
  and (
    not c.relrowsecurity
    or not exists (select 1 from pg_policy p where p.polrelid = c.oid)
  )
order by c.relname;
