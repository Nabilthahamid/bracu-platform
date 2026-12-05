-- 0004 (P2): profile graph, notifications, outbound messages and the job queue.
-- Tables follow bracu_platform_v2.dbml. RLS is enabled on every table in this file.

create type public.suggestion_status as enum ('pending', 'accepted', 'rejected');
create type public.notification_channel as enum ('push', 'email', 'sms', 'in_app');
create type public.job_status as enum ('queued', 'running', 'done', 'failed');

-- ---------------------------------------------------------------- tables
create table public.profile_suggestions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  source_file_id uuid references public.files (id),
  suggested jsonb,
  status public.suggestion_status default 'pending',
  created_at timestamptz default now(),
  decided_at timestamptz
);

create table public.skills (
  id uuid primary key default gen_random_uuid(),
  name varchar(100) not null unique,
  category varchar(60),
  embedding extensions.vector(1024)
);

create table public.user_skills (
  user_id uuid not null references public.users (id),
  skill_id uuid not null references public.skills (id),
  level smallint check (level between 1 and 5),
  source varchar(30) default 'self',
  primary key (user_id, skill_id)
);

create table public.companies (
  id uuid primary key default gen_random_uuid(),
  name varchar(150) not null,
  website varchar(255),
  industry varchar(80),
  country varchar(60),
  is_verified boolean default false
);

create table public.education_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  institution varchar(200),
  degree varchar(100),
  field varchar(100),
  start_year smallint,
  end_year smallint,
  gpa numeric(3, 2),
  check (end_year is null or start_year is null or end_year >= start_year)
);

create table public.work_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  company_id uuid references public.companies (id),
  title varchar(150),
  start_date date,
  end_date date,
  is_current boolean,
  description text,
  check (end_date is null or start_date is null or end_date >= start_date)
);

create table public.notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users (id),
  type varchar(40),
  title varchar(200),
  body varchar(500),
  deep_link varchar(300),
  read_at timestamptz,
  created_at timestamptz default now()
);
create index notifications_user_created_idx on public.notifications (user_id, created_at);

create table public.notification_preferences (
  user_id uuid not null references public.users (id),
  type varchar(40) not null,
  channel public.notification_channel not null,
  enabled boolean default true,
  quiet_hours jsonb,
  primary key (user_id, type, channel)
);

create table public.outbound_messages (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users (id),
  channel public.notification_channel,
  template_key varchar(60),
  payload jsonb,
  status varchar(20) default 'queued',
  sent_at timestamptz
);

create table public.jobs (
  id uuid primary key default gen_random_uuid(),
  type varchar(60) not null,
  payload jsonb,
  status public.job_status default 'queued',
  run_at timestamptz default now(),
  attempts smallint default 0,
  last_error text,
  locked_at timestamptz,
  created_at timestamptz default now()
);
create index jobs_status_run_at_idx on public.jobs (status, run_at);

-- indexes for the foreign keys the policies filter on
create index profile_suggestions_user_idx on public.profile_suggestions (user_id);
create index education_entries_user_idx on public.education_entries (user_id);
create index work_entries_user_idx on public.work_entries (user_id);
create index user_skills_skill_idx on public.user_skills (skill_id);

-- ---------------------------------------------------------------- helper
-- May the signed-in person see this user's profile details (skills, education, work)?
-- Same rule as profiles: owner, staff, or an active user when the profile is public/bracu_only.
create function public.can_view_profile(target uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select target = (select auth.uid())
    or public.is_staff()
    or (
      public.is_active_user()
      and exists (
        select 1 from public.profiles p
        where p.user_id = target and p.visibility in ('public', 'bracu_only')
      )
    );
$$;
revoke all on function public.can_view_profile(uuid) from public, anon;
grant execute on function public.can_view_profile(uuid) to authenticated;

-- ---------------------------------------------------------------- RLS
alter table public.profile_suggestions enable row level security;
alter table public.skills enable row level security;
alter table public.user_skills enable row level security;
alter table public.companies enable row level security;
alter table public.education_entries enable row level security;
alter table public.work_entries enable row level security;
alter table public.notifications enable row level security;
alter table public.notification_preferences enable row level security;
alter table public.outbound_messages enable row level security;
alter table public.jobs enable row level security;

-- skills: a shared catalogue. Active users read it; staff manage it.
create policy skills_select on public.skills for select to authenticated using (public.is_active_user() or public.is_staff());
create policy skills_staff_insert on public.skills for insert to authenticated with check (public.is_staff());
create policy skills_staff_update on public.skills for update to authenticated using (public.is_staff()) with check (public.is_staff());
revoke update (embedding) on public.skills from authenticated;  -- embeddings are written by the server

-- user_skills: owner manages (self-declared only); others read per profile visibility.
create policy user_skills_select on public.user_skills for select to authenticated
  using (public.can_view_profile(user_id));
create policy user_skills_insert_own on public.user_skills for insert to authenticated
  with check (user_id = (select auth.uid()) and source = 'self');
create policy user_skills_update_own on public.user_skills for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()) and source = 'self');
create policy user_skills_delete_own on public.user_skills for delete to authenticated
  using (user_id = (select auth.uid()));

-- companies: anyone active can add one (never pre-verified); only staff verify.
create policy companies_select on public.companies for select to authenticated using (public.is_active_user() or public.is_staff());
create policy companies_insert on public.companies for insert to authenticated
  with check ((public.is_active_user() or public.is_staff()) and is_verified is not true);
create policy companies_staff_update on public.companies for update to authenticated
  using (public.is_staff()) with check (public.is_staff());

-- education / work entries: owner manages; others read per profile visibility.
create policy education_select on public.education_entries for select to authenticated using (public.can_view_profile(user_id));
create policy education_insert_own on public.education_entries for insert to authenticated with check (user_id = (select auth.uid()));
create policy education_update_own on public.education_entries for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy education_delete_own on public.education_entries for delete to authenticated using (user_id = (select auth.uid()));

create policy work_select on public.work_entries for select to authenticated using (public.can_view_profile(user_id));
create policy work_insert_own on public.work_entries for insert to authenticated with check (user_id = (select auth.uid()));
create policy work_update_own on public.work_entries for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy work_delete_own on public.work_entries for delete to authenticated using (user_id = (select auth.uid()));

-- profile_suggestions: the owner reads. Rows are created by the server; the decision goes
-- through decide_profile_suggestion() so the status is never client-written.
create policy profile_suggestions_select on public.profile_suggestions for select to authenticated
  using (user_id = (select auth.uid()));

create function public.decide_profile_suggestion(suggestion uuid, accept boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  update public.profile_suggestions
     set status = case when accept then 'accepted'::public.suggestion_status else 'rejected'::public.suggestion_status end,
         decided_at = now()
   where id = suggestion and user_id = (select auth.uid()) and status = 'pending';
  if not found then
    raise exception 'no pending suggestion' using errcode = 'P0002';
  end if;
end;
$$;
revoke all on function public.decide_profile_suggestion(uuid, boolean) from public, anon;
grant execute on function public.decide_profile_suggestion(uuid, boolean) to authenticated;

-- notifications: the owner reads and may mark as read. Created by the server only.
create policy notifications_select on public.notifications for select to authenticated using (user_id = (select auth.uid()));
create policy notifications_update_own on public.notifications for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
revoke update on public.notifications from authenticated;
grant update (read_at) on public.notifications to authenticated;

create policy notification_prefs_own on public.notification_preferences for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

-- outbound_messages and jobs: no client access. Staff may read for support.
create policy outbound_messages_staff_select on public.outbound_messages for select to authenticated using (public.is_staff());
create policy jobs_staff_select on public.jobs for select to authenticated using (public.is_staff());

revoke all on all tables in schema public from anon;
