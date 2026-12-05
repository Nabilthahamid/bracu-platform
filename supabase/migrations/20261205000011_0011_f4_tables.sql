-- 0011 (F4): opportunities and referral tracking, tables, row level security and the public view.
-- Tables follow bracu_platform_v2.dbml. No client writes any of these tables directly: every
-- change goes through the functions in 0012 and 0013 (safety rule c). RLS is on for each table
-- in this file (safety rule a).

-- ------------------------------------------------------------------ enums
create type public.opportunity_type as enum ('job', 'internship', 'scholarship', 'fellowship', 'hackathon');
create type public.referral_status as enum
  ('requested', 'referred', 'interview', 'outcome_offer', 'outcome_rejected', 'withdrawn', 'declined');

-- ------------------------------------------------------------------ app_settings
create table public.app_settings (
  key text primary key,
  value jsonb not null,
  updated_by uuid references public.users (id),
  updated_at timestamptz not null default now()
);
insert into public.app_settings (key, value) values ('opportunity_posting', '"verified_users"');

-- ------------------------------------------------------------------ alumni_open_to
create table public.alumni_open_to (
  user_id uuid primary key references public.users (id),
  mentoring boolean default false,
  referrals boolean default false,
  talks boolean default false,
  office_hours boolean default false,
  resume_review boolean default false,
  max_mentees smallint default 3,
  ask_weekly_limit smallint default 3,
  ask_paused_until timestamptz,
  topics text[]
);

-- ------------------------------------------------------------------ opportunities
create table public.opportunities (
  id uuid primary key default gen_random_uuid(),
  type public.opportunity_type not null,
  title varchar(250) not null,
  organization varchar(200),
  company_id uuid references public.companies (id),
  posted_by uuid not null references public.users (id),
  description text,
  requirements jsonb,
  location varchar(150),
  is_remote boolean,
  has_referral boolean default false,
  deadline_at timestamptz,
  apply_url varchar(500),
  apply_email varchar(200),
  moderation public.moderation_status not null default 'pending',
  scam_score numeric(4, 3),
  embedding extensions.vector(1024),
  reviewed_by uuid references public.users (id),
  reviewed_at timestamptz,
  reject_reason varchar(300),
  closed_at timestamptz,
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  search tsvector generated always as (
    setweight(to_tsvector('simple', coalesce(title, '')), 'A') ||
    setweight(to_tsvector('simple', coalesce(organization, '')), 'B') ||
    setweight(to_tsvector('simple', coalesce(description, '')), 'C')
  ) stored,
  constraint opportunities_contact_chk check (apply_url is not null or apply_email is not null),
  constraint opportunities_reject_reason_chk check (reject_reason is null or char_length(reject_reason) <= 300)
);
create index opportunities_type_deadline_idx on public.opportunities (type, deadline_at);
create index opportunities_moderation_idx on public.opportunities (moderation);
create index opportunities_posted_by_idx on public.opportunities (posted_by);
create index opportunities_search_idx on public.opportunities using gin (search);

-- Part B (AI) fills this table later; nothing writes to it in this version.
create table public.opportunity_matches (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users (id),
  opportunity_id uuid references public.opportunities (id),
  score numeric(5, 4),
  missing_skills text[],
  eligibility_ok boolean,
  notified_at timestamptz,
  dismissed_at timestamptz,
  unique (user_id, opportunity_id)
);

-- ------------------------------------------------------------------ referrals
create table public.referral_requests (
  id uuid primary key default gen_random_uuid(),
  opportunity_id uuid not null references public.opportunities (id),
  student_id uuid not null references public.users (id),
  alumni_id uuid not null references public.users (id),
  resume_file_id uuid references public.files (id),
  message text,
  status public.referral_status not null default 'requested',
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  unique (opportunity_id, student_id, alumni_id),
  constraint referral_message_len check (message is null or char_length(message) <= 500),
  constraint referral_not_self check (student_id <> alumni_id)
);
create index referral_requests_student_idx on public.referral_requests (student_id);
create index referral_requests_alumni_idx on public.referral_requests (alumni_id);

create table public.referral_status_history (
  id uuid primary key default gen_random_uuid(),
  referral_id uuid not null references public.referral_requests (id),
  from_status public.referral_status,
  to_status public.referral_status not null,
  changed_by uuid references public.users (id),
  changed_at timestamptz default now(),
  note varchar(300)
);
create index referral_history_referral_idx on public.referral_status_history (referral_id, changed_at);

-- ------------------------------------------------------------------ scam rules and checks
create table public.scam_signals (
  signal text primary key,
  weight numeric(3, 2) not null check (weight between 0 and 1)
);
insert into public.scam_signals (signal, weight) values
  ('upfront_fee', 0.40), ('chat_app_only', 0.20), ('unverified_company', 0.15),
  ('sensitive_data', 0.30), ('pressure', 0.10), ('too_good', 0.15);

-- Staff can add or change the keyword patterns (case-insensitive regular expressions) without a
-- code change. Weights above are fixed by the specification.
create table public.scam_patterns (
  id uuid primary key default gen_random_uuid(),
  signal text not null references public.scam_signals (signal),
  pattern text not null check (char_length(pattern) between 2 and 300),
  is_active boolean not null default true
);
create index scam_patterns_signal_idx on public.scam_patterns (signal);

create table public.scam_checks (
  id uuid primary key default gen_random_uuid(),
  target_kind public.entity_kind,
  target_id uuid,
  score numeric(4, 3),
  signals jsonb,
  decision public.moderation_status,
  checked_at timestamptz default now()
);
create index scam_checks_target_idx on public.scam_checks (target_kind, target_id, checked_at);

-- ------------------------------------------------------------------ placements
create table public.placements (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users (id),
  company_id uuid references public.companies (id),
  opportunity_id uuid references public.opportunities (id),
  referral_id uuid references public.referral_requests (id) unique,
  source varchar(30) check (source in ('referral', 'ocsar_portal', 'self_reported')),
  role_title varchar(150),
  start_date date,
  is_verified boolean not null default false,
  verified_by uuid references public.users (id),
  verified_at timestamptz,
  created_at timestamptz default now()
);
create index placements_user_idx on public.placements (user_id);

-- ================================================================== row level security
alter table public.app_settings enable row level security;
alter table public.alumni_open_to enable row level security;
alter table public.opportunities enable row level security;
alter table public.opportunity_matches enable row level security;
alter table public.referral_requests enable row level security;
alter table public.referral_status_history enable row level security;
alter table public.scam_signals enable row level security;
alter table public.scam_patterns enable row level security;
alter table public.scam_checks enable row level security;
alter table public.placements enable row level security;

-- Nothing is granted to clients by default; each grant below is deliberate.
revoke all on public.app_settings, public.alumni_open_to, public.opportunities,
  public.opportunity_matches, public.referral_requests, public.referral_status_history,
  public.scam_signals, public.scam_patterns, public.scam_checks, public.placements
  from anon, authenticated;

-- app_settings: signed-in people read; only the function staff_set_opportunity_posting writes.
grant select on public.app_settings to authenticated;
create policy app_settings_select on public.app_settings for select to authenticated using (true);

-- alumni_open_to: you manage your own row; staff read; others learn of you only through
-- referral_candidates().
grant select on public.alumni_open_to to authenticated;
grant insert (user_id, mentoring, referrals, talks, office_hours, resume_review, max_mentees, topics)
  on public.alumni_open_to to authenticated;
grant update (mentoring, referrals, talks, office_hours, resume_review, max_mentees, topics)
  on public.alumni_open_to to authenticated;
create policy alumni_open_to_select on public.alumni_open_to for select to authenticated
  using (user_id = (select auth.uid()) or public.is_staff());
create policy alumni_open_to_insert on public.alumni_open_to for insert to authenticated
  with check (user_id = (select auth.uid()) and public.has_role('alumni'));
create policy alumni_open_to_update on public.alumni_open_to for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

-- opportunities: only staff read the base table (it holds scam_score and apply_email). Everyone
-- else reads opportunities_public, my_opportunities() and the search function.
grant select on public.opportunities to authenticated;
create policy opportunities_staff_select on public.opportunities for select to authenticated
  using (public.is_staff());

-- opportunity_matches: Part B. Read your own rows; nobody writes.
grant select on public.opportunity_matches to authenticated;
create policy opportunity_matches_select on public.opportunity_matches for select to authenticated
  using (user_id = (select auth.uid()));

-- referral_requests: the student and the alumnus of one request see it; nobody else, staff
-- included. No client write.
grant select on public.referral_requests to authenticated;
create policy referral_requests_select on public.referral_requests for select to authenticated
  using (student_id = (select auth.uid()) or alumni_id = (select auth.uid()));

-- history is append-only and only the functions append.
grant select on public.referral_status_history to authenticated;
create policy referral_history_select on public.referral_status_history for select to authenticated
  using (exists (
    select 1 from public.referral_requests r
    where r.id = referral_id and (r.student_id = (select auth.uid()) or r.alumni_id = (select auth.uid()))));

-- scam rules: staff read and adjust the patterns. Weights and checks are read-only for staff.
grant select on public.scam_signals to authenticated;
create policy scam_signals_select on public.scam_signals for select to authenticated
  using (public.is_staff());
grant select, insert, delete on public.scam_patterns to authenticated;
grant update (pattern, is_active) on public.scam_patterns to authenticated;
create policy scam_patterns_select on public.scam_patterns for select to authenticated using (public.is_staff());
create policy scam_patterns_insert on public.scam_patterns for insert to authenticated with check (public.is_staff());
create policy scam_patterns_update on public.scam_patterns for update to authenticated
  using (public.is_staff()) with check (public.is_staff());
create policy scam_patterns_delete on public.scam_patterns for delete to authenticated using (public.is_staff());
grant select on public.scam_checks to authenticated;
create policy scam_checks_select on public.scam_checks for select to authenticated using (public.is_staff());

-- placements: staff read all; a student reads their own. No client write.
grant select on public.placements to authenticated;
create policy placements_select on public.placements for select to authenticated
  using (public.is_staff() or user_id = (select auth.uid()));

-- ------------------------------------------------------------------ the public view
-- Approved, open, not past the deadline. apply_email only for active members (the view is
-- closed to anon and returns nothing to anyone who is not an active member).
create view public.opportunities_public as
select o.id, o.type, o.title, o.organization, o.company_id, o.description, o.requirements,
       o.location, o.is_remote, o.has_referral, o.deadline_at, o.apply_url,
       case when public.is_active_user() then o.apply_email end as apply_email,
       o.created_at, o.updated_at, (o.posted_by = (select auth.uid())) as is_mine, o.search
from public.opportunities o
where public.is_active_user()
  and o.moderation = 'approved'
  and o.closed_at is null
  and (o.deadline_at is null or o.deadline_at > now());
revoke all on public.opportunities_public from public, anon;
grant select on public.opportunities_public to authenticated;
