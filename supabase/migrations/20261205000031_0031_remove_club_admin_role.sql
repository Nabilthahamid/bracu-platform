-- 0031: remove the unused club_admin role (owner's request). No feature ever used it. Anyone who
-- held it loses only that role.
delete from public.user_roles where role_id in (select id from public.roles where code = 'club_admin');
delete from public.roles where code = 'club_admin';
