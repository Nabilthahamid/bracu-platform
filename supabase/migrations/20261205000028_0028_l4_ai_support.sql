-- 0028 (L4 Classroom): AI support. Drafts only. A teacher accepts or rejects every draft; nothing here
-- publishes a grade or adds a question without a human action. Planned, not yet approved by OCSAR
-- (to confirm with OCSAR). Whether student work may be sent to an AI model, and whether students must
-- consent, is to confirm with a lawyer.
--
-- Flow (same as resume reading): a SQL function checks login, class role, class setting, consent and the
-- daily limit, writes a queued row and a job. The AI service worker reads a minimal input through a
-- service_role-only function (no names, no emails, no student ids), and writes the draft back through
-- another one. All AI calls go through services/ai.
--
-- Consent purposes (rows in public.consents, newest row wins):
--   'ai_grading'    - a teacher or ta asks for grade drafts and quiz question drafts.
--   'ai_processing' - a student asks the study assistant (existing purpose).

create table public.class_ai_settings (
  class_id uuid primary key references public.classes (id),
  grading_enabled boolean not null default false,
  quiz_enabled boolean not null default false,
  study_enabled boolean not null default false,
  updated_by uuid references public.users (id),
  updated_at timestamptz not null default now()
);

create table public.ai_grade_drafts (
  id uuid primary key default gen_random_uuid(),
  submission_id uuid not null references public.submissions (id),
  requested_by uuid not null references public.users (id),
  status varchar(10) not null default 'queued'
    check (status in ('queued', 'running', 'ready', 'failed', 'accepted', 'rejected')),
  points numeric(6,2) check (points >= 0),
  feedback varchar(3000),
  rubric_scores jsonb,
  flags text[] not null default '{}',
  model varchar(80),
  error_code varchar(60),
  edited boolean,
  created_at timestamptz not null default now(),
  completed_at timestamptz,
  decided_at timestamptz,
  decided_by uuid references public.users (id)
);
create unique index ai_grade_one_active on public.ai_grade_drafts (submission_id)
  where status in ('queued', 'running', 'ready');

create table public.ai_quiz_drafts (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  requested_by uuid not null references public.users (id),
  topic varchar(300) not null,
  source_material_id uuid references public.class_materials (id),
  wanted_count smallint not null check (wanted_count between 1 and 10),
  wanted_kind varchar(10) not null check (wanted_kind in ('mcq', 'true_false', 'short', 'mixed')),
  status varchar(10) not null default 'queued'
    check (status in ('queued', 'running', 'ready', 'failed', 'rejected')),
  questions jsonb,
  approved int[] not null default '{}',
  model varchar(80),
  error_code varchar(60),
  created_at timestamptz not null default now(),
  completed_at timestamptz
);

create table public.ai_study_asks (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id),
  user_id uuid not null references public.users (id),
  question varchar(500) not null,
  status varchar(10) not null default 'queued' check (status in ('queued', 'running', 'ready', 'failed')),
  answer varchar(4000),
  sources jsonb,
  error_code varchar(60),
  created_at timestamptz not null default now(),
  completed_at timestamptz
);
create index ai_study_user_idx on public.ai_study_asks (user_id, created_at desc);

-- Counts for the daily limits. Never readable by clients.
create table public.ai_usage (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users (id),
  class_id uuid not null references public.classes (id),
  kind varchar(10) not null check (kind in ('grade', 'quiz', 'study')),
  created_at timestamptz not null default now()
);
create index ai_usage_user_idx on public.ai_usage (user_id, kind, created_at desc);

-- ------------------------------------------------------------------ RLS
alter table public.class_ai_settings enable row level security;
alter table public.ai_grade_drafts enable row level security;
alter table public.ai_quiz_drafts enable row level security;
alter table public.ai_study_asks enable row level security;
alter table public.ai_usage enable row level security;

revoke all on public.class_ai_settings, public.ai_grade_drafts, public.ai_quiz_drafts, public.ai_study_asks,
  public.ai_usage from anon, authenticated;
grant select on public.class_ai_settings, public.ai_study_asks to authenticated;
grant select (id, submission_id, requested_by, status, points, feedback, rubric_scores, flags, error_code, created_at, completed_at)
  on public.ai_grade_drafts to authenticated;
grant select (id, class_id, requested_by, topic, wanted_count, wanted_kind, status, questions, approved, error_code, created_at)
  on public.ai_quiz_drafts to authenticated;

create policy ai_settings_select on public.class_ai_settings for select to authenticated
  using (public.is_class_member(class_id));
-- usage rows are for the limits only: no client reads them (an explicit deny, so the table still has a policy)
create policy ai_usage_none on public.ai_usage for select to authenticated using (false);
-- drafts: the class's teacher or ta only. A student never sees a draft.
create policy ai_grade_select on public.ai_grade_drafts for select to authenticated
  using (public.is_class_writer(public.submission_class_id(submission_id)));
create policy ai_quiz_select on public.ai_quiz_drafts for select to authenticated
  using (public.is_class_writer(class_id));
-- a study question is private to the student who asked it (teachers see counts only)
create policy ai_study_select on public.ai_study_asks for select to authenticated
  using (user_id = (select auth.uid()));

-- ------------------------------------------------------------------ internal helpers
-- Newest consent row wins, so a withdrawal takes effect at once.
create function public.l4_consent(p_user uuid, p_purpose text)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select coalesce((select c.granted and c.revoked_at is null from public.consents c
                    where c.user_id = p_user and c.purpose = p_purpose
                    order by c.granted_at desc, c.id desc limit 1), false);
$$;

create function public.l4_limit(p_kind text)
returns int
language sql immutable set search_path = ''
as $$ select case p_kind when 'grade' then 100 when 'quiz' then 20 else 20 end; $$;

-- Counts one use and refuses past the daily limit.
create function public.l4_use(p_user uuid, p_class uuid, p_kind text)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if (select count(*) from public.ai_usage where user_id = p_user and kind = p_kind
        and created_at > now() - interval '1 day') >= public.l4_limit(p_kind) then
    perform public.forum_fail('rate_limited');
  end if;
  insert into public.ai_usage (user_id, class_id, kind) values (p_user, p_class, p_kind);
end;
$$;

create function public.l4_settings(p_class uuid)
returns public.class_ai_settings
language plpgsql stable security definer set search_path = ''
as $$
declare s public.class_ai_settings%rowtype;
begin
  select * into s from public.class_ai_settings where class_id = p_class;
  if not found then s.class_id := p_class; s.grading_enabled := false; s.quiz_enabled := false; s.study_enabled := false; end if;
  return s;
end;
$$;

revoke all on function public.l4_consent(uuid, text), public.l4_limit(text), public.l4_use(uuid, uuid, text),
  public.l4_settings(uuid) from public, anon, authenticated;

-- ------------------------------------------------------------------ settings (teacher)
-- All three start OFF. The teacher turns each on for the class; the change is audited.
create function public.set_class_ai_settings(p_class uuid, p_grading boolean, p_quiz boolean, p_study boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype;
begin
  c := public.class_writable(p_class, true);
  insert into public.class_ai_settings (class_id, grading_enabled, quiz_enabled, study_enabled, updated_by, updated_at)
    values (p_class, coalesce(p_grading, false), coalesce(p_quiz, false), coalesce(p_study, false), me, now())
    on conflict (class_id) do update set grading_enabled = excluded.grading_enabled, quiz_enabled = excluded.quiz_enabled,
      study_enabled = excluded.study_enabled, updated_by = me, updated_at = now();
  perform public.log_audit('class_ai_settings_changed', 'class', p_class,
    jsonb_build_object('grading', coalesce(p_grading, false), 'quiz', coalesce(p_quiz, false), 'study', coalesce(p_study, false)));
end;
$$;

-- What I have used today and my daily limits (one row per kind).
create function public.my_ai_usage(p_class uuid)
returns table (kind text, used int, daily_limit int)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.is_class_member(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query
  select k.kind, (select count(*)::int from public.ai_usage u where u.user_id = me and u.kind = k.kind
                    and u.created_at > now() - interval '1 day'), public.l4_limit(k.kind)
    from (values ('grade'), ('quiz'), ('study')) as k(kind);
end;
$$;

-- ------------------------------------------------------------------ grade drafts
create function public.request_ai_grade(p_submission uuid)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); s public.submissions%rowtype; cid uuid; c public.classes%rowtype; did uuid;
begin
  select * into s from public.submissions where id = p_submission;
  if not found then perform public.forum_fail('not_found'); end if;
  cid := public.submission_class_id(p_submission);
  c := public.class_writable(cid);
  if not (public.l4_settings(cid)).grading_enabled then perform public.forum_fail('ai_disabled'); end if;
  if not public.l4_consent(me, 'ai_grading') then perform public.forum_fail('consent_required'); end if;
  -- text answers only in this version; a file-only submission is graded by hand
  if s.status = 'returned' or char_length(btrim(coalesce(s.body, ''))) = 0 then perform public.forum_fail('invalid_submission'); end if;
  if exists (select 1 from public.ai_grade_drafts where submission_id = p_submission and status in ('queued', 'running', 'ready')) then
    perform public.forum_fail('already_requested');
  end if;
  perform public.l4_use(me, cid, 'grade');
  insert into public.ai_grade_drafts (submission_id, requested_by) values (p_submission, me) returning id into did;
  perform public.enqueue_job('ai_grade_draft', jsonb_build_object('draft_id', did, 'user_id', me));
  return did;
end;
$$;

-- Worker input. No student name, email or id: only the task and the answer.
create function public.ai_grade_input(p_draft uuid)
returns table (requested_by uuid, enabled boolean, title text, instructions text, max_points numeric, rubric jsonb, answer text)
language plpgsql stable security definer set search_path = ''
as $$
begin
  return query
  select d.requested_by, (public.l4_settings(a.class_id)).grading_enabled, a.title::text, a.instructions::text, a.max_points,
         coalesce((select jsonb_agg(jsonb_build_object('label', r.label, 'max_points', r.max_points) order by r.sort_order)
                     from public.assignment_rubric_items r where r.assignment_id = a.id), '[]'::jsonb),
         s.body::text
    from public.ai_grade_drafts d
    join public.submissions s on s.id = d.submission_id
    join public.assignments a on a.id = s.assignment_id
   where d.id = p_draft and d.status in ('queued', 'running');
end;
$$;

create function public.start_ai_grade(p_draft uuid)
returns void
language sql security definer set search_path = ''
as $$ update public.ai_grade_drafts set status = 'running' where id = p_draft and status in ('queued', 'running'); $$;

create function public.complete_ai_grade(p_draft uuid, p_points numeric, p_feedback text, p_rubric jsonb, p_flags text[], p_model text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare mx numeric;
begin
  select a.max_points into mx from public.ai_grade_drafts d join public.submissions s on s.id = d.submission_id
    join public.assignments a on a.id = s.assignment_id where d.id = p_draft and d.status in ('queued', 'running');
  if not found then perform public.forum_fail('not_found'); end if;
  if p_points is null or p_points < 0 or p_points > mx then perform public.forum_fail('invalid_points'); end if;
  update public.ai_grade_drafts
     set status = 'ready', points = p_points, feedback = left(p_feedback, 3000), rubric_scores = p_rubric,
         flags = coalesce(p_flags, '{}'), model = left(p_model, 80), error_code = null, completed_at = now()
   where id = p_draft;
end;
$$;

create function public.fail_ai_grade(p_draft uuid, p_code text)
returns void
language sql security definer set search_path = ''
as $$ update public.ai_grade_drafts set status = 'failed', error_code = left(p_code, 60), completed_at = now()
       where id = p_draft and status in ('queued', 'running'); $$;

-- The only way a draft becomes a grade, and it goes through grade_submission (checks, audit trail).
-- The teacher may change the points and text first. The grade stays UNPUBLISHED; publish_grades is separate.
create function public.accept_ai_grade(p_draft uuid, p_points numeric default null, p_feedback text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); d public.ai_grade_drafts%rowtype; pts numeric; fb text; c public.classes%rowtype;
begin
  select * into d from public.ai_grade_drafts where id = p_draft for update;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(public.submission_class_id(d.submission_id));
  if d.status <> 'ready' then perform public.forum_fail('invalid_status'); end if;
  pts := coalesce(p_points, d.points);
  fb := coalesce(p_feedback, d.feedback);
  perform public.grade_submission(d.submission_id, pts, fb, null, false);
  update public.ai_grade_drafts set status = 'accepted', decided_at = now(), decided_by = me,
         edited = (pts is distinct from d.points or fb is distinct from d.feedback)
   where id = p_draft;
  perform public.log_audit('ai_grade_accepted', 'ai_grade_draft', p_draft,
    jsonb_build_object('submission_id', d.submission_id, 'draft_points', d.points, 'final_points', pts,
                       'edited', (pts is distinct from d.points or fb is distinct from d.feedback)));
end;
$$;

create function public.reject_ai_grade(p_draft uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); d public.ai_grade_drafts%rowtype; c public.classes%rowtype;
begin
  select * into d from public.ai_grade_drafts where id = p_draft for update;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(public.submission_class_id(d.submission_id));
  if d.status not in ('ready', 'failed') then perform public.forum_fail('invalid_status'); end if;
  update public.ai_grade_drafts set status = 'rejected', decided_at = now(), decided_by = me where id = p_draft;
  perform public.log_audit('ai_grade_rejected', 'ai_grade_draft', p_draft, jsonb_build_object('submission_id', d.submission_id));
end;
$$;

-- ------------------------------------------------------------------ quiz question drafts
create function public.request_ai_quiz(p_class uuid, p_topic text, p_count int, p_kind text default 'mixed', p_material uuid default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; did uuid;
begin
  c := public.class_writable(p_class);
  if not (public.l4_settings(p_class)).quiz_enabled then perform public.forum_fail('ai_disabled'); end if;
  if not public.l4_consent(me, 'ai_grading') then perform public.forum_fail('consent_required'); end if;
  p_topic := btrim(coalesce(p_topic, ''));
  if char_length(p_topic) not between 3 and 300 then perform public.forum_fail('invalid_topic'); end if;
  if p_count is null or p_count not between 1 and 10 then perform public.forum_fail('invalid_count'); end if;
  if p_kind not in ('mcq', 'true_false', 'short', 'mixed') then perform public.forum_fail('invalid_kind'); end if;
  if p_material is not null and not exists (
       select 1 from public.class_materials m where m.id = p_material and m.class_id = p_class
          and m.deleted_at is null and m.is_published and m.kind = 'text') then
    perform public.forum_fail('invalid_material');
  end if;
  perform public.l4_use(me, p_class, 'quiz');
  insert into public.ai_quiz_drafts (class_id, requested_by, topic, source_material_id, wanted_count, wanted_kind)
    values (p_class, me, p_topic, p_material, p_count, p_kind) returning id into did;
  perform public.enqueue_job('ai_quiz_draft', jsonb_build_object('draft_id', did, 'user_id', me));
  return did;
end;
$$;

create function public.ai_quiz_input(p_draft uuid)
returns table (requested_by uuid, enabled boolean, topic text, wanted_count int, wanted_kind text, source text)
language plpgsql stable security definer set search_path = ''
as $$
begin
  return query
  select d.requested_by, (public.l4_settings(d.class_id)).quiz_enabled, d.topic::text, d.wanted_count::int, d.wanted_kind::text,
         left(m.body, 12000)::text
    from public.ai_quiz_drafts d left join public.class_materials m on m.id = d.source_material_id
   where d.id = p_draft and d.status in ('queued', 'running');
end;
$$;

create function public.start_ai_quiz(p_draft uuid)
returns void
language sql security definer set search_path = ''
as $$ update public.ai_quiz_drafts set status = 'running' where id = p_draft and status in ('queued', 'running'); $$;

-- questions: [{"kind","prompt","options","correct","explanation"}, ...]. Each is checked with the same rules
-- as a hand-written question; an invalid one makes the whole draft fail (the worker drops bad ones first).
create function public.complete_ai_quiz(p_draft uuid, p_questions jsonb, p_model text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare q jsonb;
begin
  if not exists (select 1 from public.ai_quiz_drafts where id = p_draft and status in ('queued', 'running')) then
    perform public.forum_fail('not_found');
  end if;
  if p_questions is null or jsonb_typeof(p_questions) <> 'array' or jsonb_array_length(p_questions) not between 1 and 10 then
    perform public.forum_fail('invalid_questions');
  end if;
  for q in select * from jsonb_array_elements(p_questions) loop
    perform public.l3_check_question(q ->> 'kind', q ->> 'prompt', q -> 'options', q ->> 'correct', q ->> 'explanation');
  end loop;
  update public.ai_quiz_drafts set status = 'ready', questions = p_questions, model = left(p_model, 80), error_code = null,
         completed_at = now() where id = p_draft;
end;
$$;

create function public.fail_ai_quiz(p_draft uuid, p_code text)
returns void
language sql security definer set search_path = ''
as $$ update public.ai_quiz_drafts set status = 'failed', error_code = left(p_code, 60), completed_at = now()
       where id = p_draft and status in ('queued', 'running'); $$;

-- One question at a time becomes a real bank question. Nothing joins a quiz by itself.
create function public.approve_ai_question(p_draft uuid, p_index int)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare d public.ai_quiz_drafts%rowtype; q jsonb; qid uuid; c public.classes%rowtype;
begin
  select * into d from public.ai_quiz_drafts where id = p_draft for update;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(d.class_id);
  if d.status <> 'ready' then perform public.forum_fail('invalid_status'); end if;
  if p_index is null or p_index < 0 or p_index >= jsonb_array_length(d.questions) then perform public.forum_fail('invalid_index'); end if;
  if p_index = any (d.approved) then perform public.forum_fail('already_approved'); end if;
  q := d.questions -> p_index;
  qid := public.add_question(d.class_id, q ->> 'kind', q ->> 'prompt', q -> 'options', q ->> 'correct', q ->> 'explanation');
  update public.ai_quiz_drafts set approved = array_append(approved, p_index) where id = p_draft;
  perform public.log_audit('ai_question_approved', 'ai_quiz_draft', p_draft, jsonb_build_object('index', p_index, 'question_id', qid));
  return qid;
end;
$$;

create function public.reject_ai_quiz(p_draft uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare d public.ai_quiz_drafts%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into d from public.ai_quiz_drafts where id = p_draft for update;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(d.class_id);
  if d.status not in ('ready', 'failed') then perform public.forum_fail('invalid_status'); end if;
  update public.ai_quiz_drafts set status = 'rejected' where id = p_draft;
end;
$$;

-- ------------------------------------------------------------------ study assistant (student)
create function public.ask_class_ai(p_class uuid, p_question text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); aid uuid;
begin
  if not public.is_class_member(p_class) then perform public.forum_fail('not_found'); end if;
  if (select status from public.classes where id = p_class) <> 'active' then perform public.forum_fail('class_archived'); end if;
  if not (public.l4_settings(p_class)).study_enabled then perform public.forum_fail('ai_disabled'); end if;
  if not public.l4_consent(me, 'ai_processing') then perform public.forum_fail('consent_required'); end if;
  p_question := btrim(coalesce(p_question, ''));
  if char_length(p_question) not between 3 and 500 then perform public.forum_fail('invalid_question'); end if;
  perform public.l4_use(me, p_class, 'study');
  insert into public.ai_study_asks (class_id, user_id, question) values (p_class, me, p_question) returning id into aid;
  perform public.enqueue_job('ai_study_ask', jsonb_build_object('ask_id', aid, 'user_id', me));
  return aid;
end;
$$;

-- Worker input: the question and ONLY this class's published text materials and lessons.
-- Never submissions, grades, other students or quiz answers.
create function public.ai_study_input(p_ask uuid)
returns table (user_id uuid, enabled boolean, question text, title text, body text)
language plpgsql stable security definer set search_path = ''
as $$
begin
  return query
  with a as (select x.* from public.ai_study_asks x where x.id = p_ask and x.status in ('queued', 'running')
               and public.is_class_member_of(x.class_id, x.user_id)),
       src as (
         select m.title::text as t, left(m.body, 10000) as b, a.class_id from a
           join public.class_materials m on m.class_id = a.class_id and m.deleted_at is null and m.is_published and m.kind = 'text'
         union all
         select l.title::text, left(l.body, 10000), a.class_id from a
           join public.lessons l on l.class_id = a.class_id and l.deleted_at is null and l.is_published and l.kind = 'text')
  select a.user_id, (public.l4_settings(a.class_id)).study_enabled, a.question::text, s.t, s.b
    from a left join src s on true
   limit 60;
end;
$$;

create function public.is_class_member_of(p_class uuid, p_user uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$ select exists (select 1 from public.class_members m where m.class_id = p_class and m.user_id = p_user and m.status = 'active'); $$;

create function public.start_ai_study(p_ask uuid)
returns void
language sql security definer set search_path = ''
as $$ update public.ai_study_asks set status = 'running' where id = p_ask and status in ('queued', 'running'); $$;

create function public.complete_ai_study(p_ask uuid, p_answer text, p_sources jsonb)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  update public.ai_study_asks set status = 'ready', answer = left(p_answer, 4000), sources = p_sources, error_code = null, completed_at = now()
   where id = p_ask and status in ('queued', 'running');
  if not found then perform public.forum_fail('not_found'); end if;
end;
$$;

create function public.fail_ai_study(p_ask uuid, p_code text)
returns void
language sql security definer set search_path = ''
as $$ update public.ai_study_asks set status = 'failed', error_code = left(p_code, 60), completed_at = now()
       where id = p_ask and status in ('queued', 'running'); $$;

-- ------------------------------------------------------------------ grants
revoke all on function
  public.set_class_ai_settings(uuid, boolean, boolean, boolean), public.my_ai_usage(uuid),
  public.request_ai_grade(uuid), public.accept_ai_grade(uuid, numeric, text), public.reject_ai_grade(uuid),
  public.request_ai_quiz(uuid, text, int, text, uuid), public.approve_ai_question(uuid, int), public.reject_ai_quiz(uuid),
  public.ask_class_ai(uuid, text)
  from public, anon;
grant execute on function
  public.set_class_ai_settings(uuid, boolean, boolean, boolean), public.my_ai_usage(uuid),
  public.request_ai_grade(uuid), public.accept_ai_grade(uuid, numeric, text), public.reject_ai_grade(uuid),
  public.request_ai_quiz(uuid, text, int, text, uuid), public.approve_ai_question(uuid, int), public.reject_ai_quiz(uuid),
  public.ask_class_ai(uuid, text)
  to authenticated;

-- worker-only: the AI service connects as the service role
revoke all on function
  public.ai_grade_input(uuid), public.start_ai_grade(uuid), public.complete_ai_grade(uuid, numeric, text, jsonb, text[], text),
  public.fail_ai_grade(uuid, text),
  public.ai_quiz_input(uuid), public.start_ai_quiz(uuid), public.complete_ai_quiz(uuid, jsonb, text), public.fail_ai_quiz(uuid, text),
  public.ai_study_input(uuid), public.start_ai_study(uuid), public.complete_ai_study(uuid, text, jsonb), public.fail_ai_study(uuid, text),
  public.is_class_member_of(uuid, uuid)
  from public, anon, authenticated;
grant execute on function
  public.ai_grade_input(uuid), public.start_ai_grade(uuid), public.complete_ai_grade(uuid, numeric, text, jsonb, text[], text),
  public.fail_ai_grade(uuid, text),
  public.ai_quiz_input(uuid), public.start_ai_quiz(uuid), public.complete_ai_quiz(uuid, jsonb, text), public.fail_ai_quiz(uuid, text),
  public.ai_study_input(uuid), public.start_ai_study(uuid), public.complete_ai_study(uuid, text, jsonb), public.fail_ai_study(uuid, text),
  public.is_class_member_of(uuid, uuid)
  to service_role;
