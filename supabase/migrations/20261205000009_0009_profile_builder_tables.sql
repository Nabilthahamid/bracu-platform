-- 0009: Profile builder tables, columns, row level security and the masked profile view.
-- A person reads and writes only their own rows. Other members read through
-- profiles_public, which hides every field its owner marked hidden. References are never
-- returned to other members. Verification columns are never client-writable.

create type public.field_visibility as enum ('public', 'members', 'hidden');

-- ------------------------------------------------------------------ profiles: new columns
alter table public.profiles
  add column date_of_birth date,
  add column gender varchar(30),
  add column nationality varchar(60),
  add column religion varchar(60),
  add column blood_group varchar(3),
  add column objective varchar(300),
  add column open_to text[] not null default '{}',
  add column contact_email varchar(255),
  add column phone varchar(30),
  add column portfolio_url varchar(255),
  add column cv_file_id uuid references public.files (id);

-- not valid: rows written before this migration are not re-checked, new writes are.
alter table public.profiles
  add constraint profiles_bio_len check (bio is null or char_length(bio) <= 500) not valid,
  add constraint profiles_dob_range check (
    date_of_birth is null or date_of_birth between date '1900-01-01' and date '2100-01-01'),
  add constraint profiles_blood_group check (
    blood_group is null or blood_group in ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')),
  add constraint profiles_open_to check (
    open_to <@ array['mentoring', 'referrals', 'hiring', 'internships']::text[]),
  add constraint profiles_linkedin_https check (linkedin_url is null or linkedin_url ~* '^https://[^[:space:]]+$') not valid,
  add constraint profiles_github_https check (github_url is null or github_url ~* '^https://[^[:space:]]+$') not valid,
  add constraint profiles_portfolio_https check (portfolio_url is null or portfolio_url ~* '^https://[^[:space:]]+$'),
  add constraint profiles_email_shape check (contact_email is null or contact_email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'),
  add constraint profiles_phone_shape check (phone is null or phone ~ '^[+0-9][0-9 ()-]{5,28}$');

-- Clients may edit these columns and no others. Server-controlled: is_alumni, embedding,
-- avatar_file_id and cv_file_id (set by register_profile_file, which checks type and size).
revoke insert, update on public.profiles from authenticated;
grant insert (
  user_id, headline, bio, department_id, batch_year, current_cgpa, current_city, current_country,
  linkedin_url, github_url, visibility, updated_at, date_of_birth, gender, nationality, religion,
  blood_group, objective, open_to, contact_email, phone, portfolio_url
) on public.profiles to authenticated;
grant update (
  headline, bio, department_id, batch_year, current_cgpa, current_city, current_country,
  linkedin_url, github_url, visibility, updated_at, date_of_birth, gender, nationality, religion,
  blood_group, objective, open_to, contact_email, phone, portfolio_url
) on public.profiles to authenticated;

-- Other members no longer read the profiles table: they use profiles_public (below).
drop policy profiles_select on public.profiles;
create policy profiles_select on public.profiles for select to authenticated
  using (user_id = (select auth.uid()) or public.is_staff());

-- ------------------------------------------------------------------ education: new columns
alter table public.education_entries
  add column program varchar(150),
  add column result_kind varchar(10) check (result_kind in ('cgpa', 'class')),
  add column cgpa_scale numeric(3, 1) check (cgpa_scale in (4.0, 5.0)),
  add column result_class varchar(40),
  add column is_ongoing boolean not null default false,
  add column verified_at timestamptz,
  add column verified_by uuid references public.users (id);

alter table public.education_entries
  add constraint education_result_shape check (
    (result_kind is null)
    or (result_kind = 'cgpa' and gpa is not null and cgpa_scale is not null and gpa <= cgpa_scale)
    or (result_kind = 'class' and result_class is not null));

revoke insert, update on public.education_entries from authenticated;
grant insert (user_id, institution, degree, field, start_year, end_year, gpa, program, result_kind,
              cgpa_scale, result_class, is_ongoing) on public.education_entries to authenticated;
grant update (institution, degree, field, start_year, end_year, gpa, program, result_kind,
              cgpa_scale, result_class, is_ongoing) on public.education_entries to authenticated;

-- Changing what an entry says removes its verified mark: staff verified the old wording.
create function public.education_reset_verification()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if (new.institution, new.degree, new.program, new.end_year, new.gpa)
       is distinct from (old.institution, old.degree, old.program, old.end_year, old.gpa) then
    new.verified_at := null;
    new.verified_by := null;
  end if;
  return new;
end;
$$;
create trigger education_reset_verification_trg before update on public.education_entries
  for each row execute function public.education_reset_verification();

-- ------------------------------------------------------------------ employment: new columns
alter table public.work_entries
  add column department varchar(100),
  add column company_name varchar(150);
alter table public.work_entries
  add constraint work_description_len check (description is null or char_length(description) <= 500) not valid;

-- ------------------------------------------------------------------ new list tables
create table public.profile_trainings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  title varchar(200) not null check (char_length(btrim(title)) > 0),
  provider varchar(200),
  year smallint check (year between 1950 and 2100),
  file_id uuid references public.files (id),
  created_at timestamptz not null default now()
);
create table public.profile_languages (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  name varchar(60) not null check (char_length(btrim(name)) > 0),
  read_level smallint not null default 2 check (read_level between 1 and 3),
  write_level smallint not null default 2 check (write_level between 1 and 3),
  speak_level smallint not null default 2 check (speak_level between 1 and 3)
);
create unique index profile_languages_unique on public.profile_languages (user_id, lower(name));
create table public.profile_projects (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  title varchar(200) not null check (char_length(btrim(title)) > 0),
  link varchar(500) check (link is null or link ~* '^https://[^[:space:]]+$'),
  description varchar(1000),
  year smallint check (year between 1950 and 2100)
);
create table public.profile_references (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  name varchar(150) not null check (char_length(btrim(name)) > 0),
  position varchar(150),
  organization varchar(200),
  relation varchar(100),
  contact varchar(200)
);
create table public.profile_field_visibility (
  user_id uuid not null references public.users (id),
  field varchar(40) not null check (field in (
    'date_of_birth', 'gender', 'nationality', 'religion', 'blood_group', 'contact_email', 'phone',
    'city', 'country', 'linkedin_url', 'github_url', 'portfolio_url')),
  level public.field_visibility not null default 'members',
  primary key (user_id, field)
);
create index profile_trainings_user_idx on public.profile_trainings (user_id);
create index profile_languages_user_idx on public.profile_languages (user_id);
create index profile_projects_user_idx on public.profile_projects (user_id);
create index profile_references_user_idx on public.profile_references (user_id);

-- ------------------------------------------------------------------ limits
-- Row caps per person, so no list can be filled without end. Skills: 30.
create function public.profile_list_limit()
returns trigger
language plpgsql set search_path = ''
as $$
declare n int;
begin
  execute format('select count(*) from %I.%I where user_id = $1', tg_table_schema, tg_table_name)
    into n using new.user_id;
  if n >= tg_argv[0]::int then
    raise exception 'profile_list_full' using errcode = '22023';
  end if;
  return new;
end;
$$;
create trigger user_skills_limit before insert on public.user_skills
  for each row execute function public.profile_list_limit(30);
create trigger education_limit before insert on public.education_entries
  for each row execute function public.profile_list_limit(20);
create trigger work_limit before insert on public.work_entries
  for each row execute function public.profile_list_limit(30);
create trigger trainings_limit before insert on public.profile_trainings
  for each row execute function public.profile_list_limit(30);
create trigger languages_limit before insert on public.profile_languages
  for each row execute function public.profile_list_limit(15);
create trigger projects_limit before insert on public.profile_projects
  for each row execute function public.profile_list_limit(30);
create trigger references_limit before insert on public.profile_references
  for each row execute function public.profile_list_limit(10);

-- A certificate file must be one of your own.
create function public.training_file_is_own()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if new.file_id is not null and not exists (
       select 1 from public.files f where f.id = new.file_id and f.owner_id = new.user_id) then
    raise exception 'not_allowed' using errcode = '42501';
  end if;
  return new;
end;
$$;
create trigger training_file_is_own_trg before insert or update on public.profile_trainings
  for each row execute function public.training_file_is_own();

-- ------------------------------------------------------------------ row level security
alter table public.profile_trainings enable row level security;
alter table public.profile_languages enable row level security;
alter table public.profile_projects enable row level security;
alter table public.profile_references enable row level security;
alter table public.profile_field_visibility enable row level security;

-- trainings, languages, projects: owner manages; others read by profile visibility.
create policy trainings_select on public.profile_trainings for select to authenticated using (public.can_view_profile(user_id));
create policy trainings_insert on public.profile_trainings for insert to authenticated with check (user_id = (select auth.uid()));
create policy trainings_update on public.profile_trainings for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy trainings_delete on public.profile_trainings for delete to authenticated using (user_id = (select auth.uid()));

create policy languages_select on public.profile_languages for select to authenticated using (public.can_view_profile(user_id));
create policy languages_insert on public.profile_languages for insert to authenticated with check (user_id = (select auth.uid()));
create policy languages_update on public.profile_languages for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy languages_delete on public.profile_languages for delete to authenticated using (user_id = (select auth.uid()));

create policy projects_select on public.profile_projects for select to authenticated using (public.can_view_profile(user_id));
create policy projects_insert on public.profile_projects for insert to authenticated with check (user_id = (select auth.uid()));
create policy projects_update on public.profile_projects for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy projects_delete on public.profile_projects for delete to authenticated using (user_id = (select auth.uid()));

-- references: owner and staff only. Never another member.
create policy references_select on public.profile_references for select to authenticated
  using (user_id = (select auth.uid()) or public.is_staff());
create policy references_insert on public.profile_references for insert to authenticated with check (user_id = (select auth.uid()));
create policy references_update on public.profile_references for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy references_delete on public.profile_references for delete to authenticated using (user_id = (select auth.uid()));

-- visibility settings: only the owner sees or changes them.
create policy field_visibility_select on public.profile_field_visibility for select to authenticated
  using (user_id = (select auth.uid()));
create policy field_visibility_insert on public.profile_field_visibility for insert to authenticated
  with check (user_id = (select auth.uid()));
create policy field_visibility_update on public.profile_field_visibility for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy field_visibility_delete on public.profile_field_visibility for delete to authenticated
  using (user_id = (select auth.uid()));

revoke all on public.profile_trainings, public.profile_languages, public.profile_projects,
  public.profile_references, public.profile_field_visibility from anon;

-- ------------------------------------------------------------------ masked view for other members
-- Runs as its owner, so it enforces the rules itself: an active member, and either the owner,
-- staff, or a profile that is public or bracu_only. A field marked hidden is null for everyone
-- else. No row in profile_field_visibility means "members" (shown to active members).
create view public.profiles_public as
select
  p.user_id,
  u.full_name,
  p.headline,
  p.bio,
  p.avatar_file_id,
  p.department_id,
  p.batch_year,
  p.is_alumni,
  p.objective,
  p.open_to,
  case when see.all or coalesce(fv.m ->> 'city', 'members') <> 'hidden' then p.current_city end as current_city,
  case when see.all or coalesce(fv.m ->> 'country', 'members') <> 'hidden' then p.current_country end as current_country,
  case when see.all or coalesce(fv.m ->> 'linkedin_url', 'members') <> 'hidden' then p.linkedin_url end as linkedin_url,
  case when see.all or coalesce(fv.m ->> 'github_url', 'members') <> 'hidden' then p.github_url end as github_url,
  case when see.all or coalesce(fv.m ->> 'portfolio_url', 'members') <> 'hidden' then p.portfolio_url end as portfolio_url,
  case when see.all or coalesce(fv.m ->> 'contact_email', 'members') <> 'hidden' then p.contact_email end as contact_email,
  case when see.all or coalesce(fv.m ->> 'phone', 'members') <> 'hidden' then p.phone end as phone,
  case when see.all or coalesce(fv.m ->> 'date_of_birth', 'members') <> 'hidden' then p.date_of_birth end as date_of_birth,
  case when see.all or coalesce(fv.m ->> 'gender', 'members') <> 'hidden' then p.gender end as gender,
  case when see.all or coalesce(fv.m ->> 'nationality', 'members') <> 'hidden' then p.nationality end as nationality,
  case when see.all or coalesce(fv.m ->> 'religion', 'members') <> 'hidden' then p.religion end as religion,
  case when see.all or coalesce(fv.m ->> 'blood_group', 'members') <> 'hidden' then p.blood_group end as blood_group
from public.profiles p
join public.users u on u.id = p.user_id
cross join lateral (
  select (p.user_id = (select auth.uid()) or public.is_staff()) as "all") see
left join lateral (
  select jsonb_object_agg(v.field, v.level) as m
    from public.profile_field_visibility v where v.user_id = p.user_id) fv on true
where see.all
   or (public.is_active_user() and p.visibility in ('public', 'bracu_only'));

revoke all on public.profiles_public from public, anon, authenticated;
grant select on public.profiles_public to authenticated;
