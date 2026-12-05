-- 0007: Q&A forum (F6) tables, row level security and the read-only views.
-- Nothing here lets a normal user read the base tables questions or answers: they read
-- through questions_public, answers_public and comments_public, which drop the author of an
-- anonymous question (safety rule f). All writes go through functions (migration 0008).

-- ------------------------------------------------------------------ enums
create type public.entity_kind as enum
  ('question', 'answer', 'comment', 'opportunity', 'admission_result', 'business_listing', 'user');
create type public.moderation_status as enum ('pending', 'approved', 'rejected', 'flagged', 'removed');
create type public.question_status as enum ('open', 'routed', 'answered', 'closed');
create type public.question_visibility as enum ('public', 'private');

-- ------------------------------------------------------------------ tables
create table public.tags (
  id uuid primary key default gen_random_uuid(),
  name varchar(60) not null unique,
  is_active boolean not null default true
);

create table public.questions (
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references public.users (id),
  title varchar(250) not null check (char_length(title) between 10 and 250),
  body text check (body is null or char_length(body) <= 10000),
  accepted_answer_id uuid,
  is_anonymous boolean not null default false,
  visibility public.question_visibility not null default 'public',
  status public.question_status not null default 'open',
  origin varchar(20) not null default 'forum',
  source_message_id uuid,            -- F5 hand-off; the foreign key is added when that table exists
  view_count int not null default 0, -- unused in this version
  score int not null default 0,
  moderation public.moderation_status not null default 'approved',
  embedding extensions.vector(1024), -- unused in this version
  created_at timestamptz not null default now(),
  edited_at timestamptz,
  deleted_at timestamptz,
  search tsvector generated always as (
    setweight(to_tsvector('simple', coalesce(title, '')), 'A') ||
    setweight(to_tsvector('simple', coalesce(body, '')), 'B')
  ) stored
);
create index questions_search_idx on public.questions using gin (search);
create index questions_author_idx on public.questions (author_id);
create index questions_created_idx on public.questions (created_at desc);

create table public.question_tags (
  question_id uuid not null references public.questions (id),
  tag_id uuid not null references public.tags (id),
  primary key (question_id, tag_id)
);
create index question_tags_tag_idx on public.question_tags (tag_id);

create table public.answers (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.questions (id),
  author_id uuid not null references public.users (id),
  body text not null check (char_length(body) between 1 and 10000),
  score int not null default 0,
  is_accepted boolean not null default false,
  approved_for_assistant boolean not null default false,
  approved_by uuid references public.users (id),
  approved_at timestamptz,
  moderation public.moderation_status not null default 'approved',
  created_at timestamptz not null default now(),
  edited_at timestamptz,
  deleted_at timestamptz
);
create index answers_question_idx on public.answers (question_id);
create index answers_author_idx on public.answers (author_id);

alter table public.questions
  add constraint questions_accepted_answer_fkey
  foreign key (accepted_answer_id) references public.answers (id);

create table public.comments (
  id uuid primary key default gen_random_uuid(),
  target_kind public.entity_kind not null check (target_kind in ('question', 'answer')),
  target_id uuid not null,
  author_id uuid not null references public.users (id),
  body text not null check (char_length(body) between 1 and 1000),
  moderation public.moderation_status not null default 'approved',
  created_at timestamptz not null default now(),
  edited_at timestamptz,
  deleted_at timestamptz
);
create index comments_target_idx on public.comments (target_kind, target_id);

create table public.votes (
  user_id uuid not null references public.users (id),
  target_kind public.entity_kind not null check (target_kind in ('question', 'answer')),
  target_id uuid not null,
  value smallint not null check (value in (1, -1)),
  primary key (user_id, target_kind, target_id)
);
create index votes_target_idx on public.votes (target_kind, target_id);

create table public.content_reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid not null references public.users (id),
  target_kind public.entity_kind not null,
  target_id uuid not null,
  reason varchar(60) not null check (reason in ('scam', 'spam', 'harassment', 'wrong_info', 'other')),
  detail text check (detail is null or char_length(detail) <= 1000),
  status public.moderation_status not null default 'pending',
  handled_by uuid references public.users (id),
  created_at timestamptz not null default now(),
  handled_at timestamptz,
  unique (reporter_id, target_kind, target_id)
);
create index content_reports_target_idx on public.content_reports (target_kind, target_id);

-- At most 5 tags on a question, even if something other than post_question() ever inserts.
create function public.question_tags_limit()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  if (select count(*) from public.question_tags where question_id = new.question_id) >= 5 then
    raise exception 'a question can have at most 5 tags' using errcode = '22023';
  end if;
  return new;
end;
$$;
create trigger question_tags_limit_trg before insert on public.question_tags
  for each row execute function public.question_tags_limit();

-- ------------------------------------------------------------------ row level security
alter table public.tags enable row level security;
alter table public.questions enable row level security;
alter table public.question_tags enable row level security;
alter table public.answers enable row level security;
alter table public.comments enable row level security;
alter table public.votes enable row level security;
alter table public.content_reports enable row level security;

-- Tags: active members read the active ones; staff read all. Writes: staff_manage_tag() only.
create policy tags_select on public.tags for select to authenticated
  using ((public.is_active_user() and is_active) or public.is_staff());

-- Questions and answers: only staff pass RLS. Normal users read the views instead.
create policy questions_staff_select on public.questions for select to authenticated
  using (public.is_staff());
create policy answers_staff_select on public.answers for select to authenticated
  using (public.is_staff());
create policy comments_staff_select on public.comments for select to authenticated
  using (public.is_staff());
create policy question_tags_staff_select on public.question_tags for select to authenticated
  using (public.is_staff());

-- Votes: a person reads only their own (to show "you voted"). Writes: cast_vote() only.
create policy votes_select_own on public.votes for select to authenticated
  using (user_id = (select auth.uid()));

-- Reports: staff read them. Members file them through report_content().
create policy content_reports_staff_select on public.content_reports for select to authenticated
  using (public.is_staff());

-- ------------------------------------------------------------------ table privileges
-- No client writes. Reads are column-limited: the author column is never selectable, not even
-- by staff, so a lookup of an anonymous author has to go through staff_reveal_author().
revoke all on public.tags, public.questions, public.question_tags, public.answers,
  public.comments, public.votes, public.content_reports from anon, authenticated;

grant select on public.tags to authenticated;
grant select (id, title, body, accepted_answer_id, is_anonymous, visibility, status, origin,
              score, moderation, created_at, edited_at, deleted_at)
  on public.questions to authenticated;
grant select (question_id, tag_id) on public.question_tags to authenticated;
grant select (id, question_id, body, score, is_accepted, moderation, created_at, edited_at, deleted_at)
  on public.answers to authenticated;
grant select (id, target_kind, target_id, body, moderation, created_at, edited_at, deleted_at)
  on public.comments to authenticated;
grant select on public.votes to authenticated;
grant select (id, target_kind, target_id, reason, detail, status, created_at, handled_at)
  on public.content_reports to authenticated;

-- ------------------------------------------------------------------ the views
-- Views run as their owner, so they bypass the table privileges above. Each one enforces the
-- rules itself: active members only, approved, not deleted, public.

-- Is this question one a member may see? (also used by the answer and comment views)
create function public.forum_question_visible(p_question uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.is_active_user() and exists (
    select 1 from public.questions q
    where q.id = p_question and q.moderation = 'approved'
      and q.deleted_at is null and q.visibility = 'public'
  );
$$;
revoke all on function public.forum_question_visible(uuid) from public, anon;
grant execute on function public.forum_question_visible(uuid) to authenticated;

create view public.questions_public as
select
  q.id,
  q.title,
  q.body,
  q.status,
  q.is_anonymous,
  q.score,
  q.accepted_answer_id,
  -- anonymous items: day precision only, so timing cannot point at one person
  case when q.is_anonymous then date_trunc('day', q.created_at) else q.created_at end as created_at,
  case when q.is_anonymous and q.edited_at is not null
       then date_trunc('day', q.edited_at) else q.edited_at end as edited_at,
  case when q.is_anonymous then null else q.author_id end as author_id,
  case when q.is_anonymous then null else u.full_name end as author_name,
  -- the role would narrow down an anonymous asker, so it is hidden too
  case when q.is_anonymous then null
       when coalesce(p.is_alumni, false) then 'alumnus' else 'student' end as author_role,
  (q.author_id = (select auth.uid())) as is_mine,
  (select v.value from public.votes v
    where v.user_id = (select auth.uid()) and v.target_kind = 'question' and v.target_id = q.id) as my_vote,
  (select count(*)::int from public.answers a
    where a.question_id = q.id and a.moderation = 'approved' and a.deleted_at is null) as answer_count,
  coalesce((select jsonb_agg(jsonb_build_object('id', t.id, 'name', t.name) order by t.name)
              from public.question_tags qt join public.tags t on t.id = qt.tag_id
             where qt.question_id = q.id and t.is_active), '[]'::jsonb) as tags
from public.questions q
join public.users u on u.id = q.author_id
left join public.profiles p on p.user_id = q.author_id
where public.is_active_user()
  and q.moderation = 'approved' and q.deleted_at is null and q.visibility = 'public';

create view public.answers_public as
select
  a.id,
  a.question_id,
  a.body,
  a.score,
  a.is_accepted,
  case when hide.anon then date_trunc('day', a.created_at) else a.created_at end as created_at,
  case when hide.anon and a.edited_at is not null then date_trunc('day', a.edited_at) else a.edited_at end as edited_at,
  case when hide.anon then null else a.author_id end as author_id,
  case when hide.anon then null else u.full_name end as author_name,
  case when hide.anon then null
       when coalesce(p.is_alumni, false) then 'alumnus' else 'student' end as author_role,
  (a.author_id = (select auth.uid())) as is_mine,
  (select v.value from public.votes v
    where v.user_id = (select auth.uid()) and v.target_kind = 'answer' and v.target_id = a.id) as my_vote
from public.answers a
join public.questions q on q.id = a.question_id
join public.users u on u.id = a.author_id
left join public.profiles p on p.user_id = a.author_id
-- an answer by the asker of an anonymous question would give the asker away
cross join lateral (select (q.is_anonymous and a.author_id = q.author_id) as anon) hide
where public.is_active_user()
  and a.moderation = 'approved' and a.deleted_at is null
  and q.moderation = 'approved' and q.deleted_at is null and q.visibility = 'public';

create view public.comments_public as
select
  c.id,
  c.target_kind,
  c.target_id,
  c.body,
  case when hide.anon then date_trunc('day', c.created_at) else c.created_at end as created_at,
  case when hide.anon and c.edited_at is not null then date_trunc('day', c.edited_at) else c.edited_at end as edited_at,
  case when hide.anon then null else c.author_id end as author_id,
  case when hide.anon then null else u.full_name end as author_name,
  case when hide.anon then null
       when coalesce(p.is_alumni, false) then 'alumnus' else 'student' end as author_role,
  (c.author_id = (select auth.uid())) as is_mine
from public.comments c
join public.users u on u.id = c.author_id
left join public.profiles p on p.user_id = c.author_id
join lateral (
  -- the question this comment belongs to, whether it hangs on the question or on an answer
  select q.id, q.is_anonymous, q.author_id, q.moderation, q.deleted_at, q.visibility
    from public.questions q
   where q.id = case c.target_kind
                  when 'question' then c.target_id
                  else (select a.question_id from public.answers a
                         where a.id = c.target_id and a.moderation = 'approved' and a.deleted_at is null)
                end
) q on true
cross join lateral (select (q.is_anonymous and c.author_id = q.author_id) as anon) hide
where public.is_active_user()
  and c.moderation = 'approved' and c.deleted_at is null
  and q.moderation = 'approved' and q.deleted_at is null and q.visibility = 'public';

revoke all on public.questions_public, public.answers_public, public.comments_public from public, anon, authenticated;
grant select on public.questions_public, public.answers_public, public.comments_public to authenticated;
