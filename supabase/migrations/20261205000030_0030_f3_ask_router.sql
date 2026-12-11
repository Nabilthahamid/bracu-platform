-- 0030 (F3 Ask Router): a student sends their own forum question to a few suitable alumni.
-- Planned feature, not yet approved by OCSAR (to confirm with OCSAR).
--
-- The AI service only RANKS candidates. Who may be a candidate, the limits and every status change are
-- decided here. Candidate = active alumni, mentoring switched on, ai_processing consent, not paused,
-- under their weekly limit. The model gets skills, headline, job titles and topics: no names, emails
-- or student ids. ASSUMPTION limits: 3 asks per student per 7 days, alumni_open_to.ask_weekly_limit
-- (default 3) per alumnus per 7 days, 3 alumni per round, 48 hours to reply, at most 3 rounds.

create type public.route_status as enum ('offered', 'accepted', 'declined', 'expired');

create table public.ask_requests (
  question_id uuid primary key references public.questions (id),
  asker_id uuid not null references public.users (id),
  status varchar(10) not null default 'queued' check (status in ('queued', 'matched', 'no_match', 'failed')),
  round_no smallint not null default 1,
  error_code varchar(60),
  created_at timestamptz not null default now()
);
create index ask_requests_asker_idx on public.ask_requests (asker_id, created_at desc);

create table public.question_routes (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.questions (id),
  alumni_id uuid not null references public.users (id),
  round_no smallint not null default 1,
  status public.route_status not null default 'offered',
  fit_score numeric(5,4),
  reason varchar(300),
  offered_at timestamptz not null default now(),
  expires_at timestamptz not null,
  responded_at timestamptz,
  unique (question_id, alumni_id)
);
create index question_routes_alumni_idx on public.question_routes (alumni_id, status);

alter table public.ask_requests enable row level security;
alter table public.question_routes enable row level security;
revoke all on public.ask_requests, public.question_routes from anon, authenticated;
grant select on public.ask_requests, public.question_routes to authenticated;
-- the asker sees their request; an alumnus sees the offers made to them. Neither table lets an
-- alumnus learn who asked (anonymous questions stay anonymous).
create policy ask_requests_own on public.ask_requests for select to authenticated
  using (asker_id = (select auth.uid()));
create policy question_routes_own on public.question_routes for select to authenticated
  using (alumni_id = (select auth.uid()));

-- ------------------------------------------------------------------ helpers (internal)
create function public.f3_eligible(p_alumni uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.users u join public.alumni_open_to o on o.user_id = u.id
     where u.id = p_alumni and u.status = 'active' and u.deleted_at is null and o.mentoring
       and public.user_has_role(u.id, 'alumni')
       and (o.ask_paused_until is null or o.ask_paused_until <= now())
       and public.l4_consent(u.id, 'ai_processing')
       and (select count(*) from public.question_routes r
             where r.alumni_id = u.id and r.offered_at > now() - interval '7 days')
           < coalesce(o.ask_weekly_limit, 3));
$$;

-- When nobody is left holding or accepting the question, look for the next people.
create function public.f3_next_round(p_question uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare a public.ask_requests%rowtype;
begin
  select * into a from public.ask_requests where question_id = p_question for update;
  if not found or a.status <> 'matched' then return; end if;
  if exists (select 1 from public.question_routes r
              where r.question_id = p_question and r.status in ('offered', 'accepted')) then
    return;
  end if;
  if a.round_no >= 3 then
    update public.ask_requests set status = 'no_match' where question_id = p_question;
    return;
  end if;
  update public.ask_requests set status = 'queued', round_no = round_no + 1 where question_id = p_question;
  perform public.enqueue_job('ask_route', jsonb_build_object('question_id', p_question, 'user_id', a.asker_id));
end;
$$;

-- ------------------------------------------------------------------ student
create function public.ask_alumni(p_question uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not exists (select 1 from public.questions q where q.id = p_question and q.author_id = me
                   and q.deleted_at is null and q.moderation = 'approved') then
    perform public.forum_fail('not_found');
  end if;
  if not public.l4_consent(me, 'ai_processing') then perform public.forum_fail('consent_required'); end if;
  if exists (select 1 from public.ask_requests where question_id = p_question) then
    perform public.forum_fail('already_requested');
  end if;
  -- one at a time per person, so two quick taps cannot pass the weekly limit
  perform pg_advisory_xact_lock(hashtext('ask_alumni:' || me::text));
  if (select count(*) from public.ask_requests where asker_id = me and created_at > now() - interval '7 days') >= 3 then
    perform public.forum_fail('rate_limited');
  end if;
  insert into public.ask_requests (question_id, asker_id) values (p_question, me);
  perform public.enqueue_job('ask_route', jsonb_build_object('question_id', p_question, 'user_id', me));
end;
$$;

-- What the asker may know: the state and how many, never a score.
create function public.ask_status(p_question uuid)
returns table (status text, offered int, accepted int, left_this_week int)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not exists (select 1 from public.questions q where q.id = p_question and q.author_id = me) then
    perform public.forum_fail('not_allowed');
  end if;
  return query select
    (select a.status::text from public.ask_requests a where a.question_id = p_question),
    (select count(*)::int from public.question_routes r where r.question_id = p_question and r.status = 'offered'),
    (select count(*)::int from public.question_routes r where r.question_id = p_question and r.status = 'accepted'),
    greatest(0, 3 - (select count(*)::int from public.ask_requests a
                      where a.asker_id = me and a.created_at > now() - interval '7 days'));
end;
$$;

-- ------------------------------------------------------------------ alumni
create function public.my_ask_inbox()
returns table (route_id uuid, question_id uuid, title text, reason text, status text,
  offered_at timestamptz, expires_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
  select r.id, r.question_id, q.title::text, r.reason::text,
         case when r.status = 'offered' and r.expires_at <= now() then 'expired' else r.status::text end,
         r.offered_at, r.expires_at
    from public.question_routes r join public.questions q on q.id = r.question_id
   where r.alumni_id = me and q.deleted_at is null and q.moderation = 'approved'
   order by r.offered_at desc limit 50;
end;
$$;

create function public.respond_ask(p_route uuid, p_accept boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); r public.question_routes%rowtype; asker uuid;
begin
  select * into r from public.question_routes where id = p_route and alumni_id = me for update;
  if not found then perform public.forum_fail('not_found'); end if;
  if r.status <> 'offered' or r.expires_at <= now() then perform public.forum_fail('not_open'); end if;
  update public.question_routes
     set status = case when p_accept then 'accepted' else 'declined' end::public.route_status, responded_at = now()
   where id = p_route;
  if p_accept then
    select a.asker_id into asker from public.ask_requests a where a.question_id = r.question_id;
    perform public.notify_pref(asker, 'ask_accepted', 'An alumni member will answer your question', null,
      '/forum/' || r.question_id);
  else
    perform public.f3_next_round(r.question_id);
  end if;
end;
$$;

create function public.my_ask_settings()
returns table (mentoring boolean, paused boolean, weekly_limit int, has_consent boolean)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.has_role('alumni') then perform public.forum_fail('not_allowed'); end if;
  return query select coalesce(o.mentoring, false), coalesce(o.ask_paused_until > now(), false),
                      coalesce(o.ask_weekly_limit, 3)::int, public.l4_consent(me, 'ai_processing')
                 from (select 1) x left join public.alumni_open_to o on o.user_id = me;
end;
$$;

create function public.set_ask_settings(p_mentoring boolean, p_paused boolean, p_weekly_limit int)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if not public.has_role('alumni') then perform public.forum_fail('not_allowed'); end if;
  if p_weekly_limit is null or p_weekly_limit not between 1 and 10 then perform public.forum_fail('invalid_limit'); end if;
  insert into public.alumni_open_to (user_id, mentoring, ask_weekly_limit, ask_paused_until)
    values (me, coalesce(p_mentoring, false), p_weekly_limit, case when p_paused then timestamptz '2999-01-01' end)
    on conflict (user_id) do update set mentoring = excluded.mentoring,
      ask_weekly_limit = excluded.ask_weekly_limit, ask_paused_until = excluded.ask_paused_until;
end;
$$;

-- ------------------------------------------------------------------ AI service only (service_role)
-- The question and the people who may be offered it. Null when there is nothing to do.
create function public.ask_route_input(p_question uuid)
returns jsonb
language plpgsql stable security definer set search_path = ''
as $$
declare a public.ask_requests%rowtype; q public.questions%rowtype;
begin
  select * into a from public.ask_requests where question_id = p_question and status = 'queued';
  if not found then return null; end if;
  select * into q from public.questions where id = p_question and deleted_at is null and moderation = 'approved';
  if not found then return null; end if;
  return jsonb_build_object(
    'title', q.title,
    'body', left(coalesce(q.body, ''), 2000),
    'tags', coalesce((select jsonb_agg(t.name) from public.question_tags qt join public.tags t on t.id = qt.tag_id
                       where qt.question_id = p_question), '[]'),
    'candidates', coalesce((
      select jsonb_agg(jsonb_build_object(
        'alumni_id', u.id,
        'headline', coalesce(p.headline, ''),
        'skills', coalesce((select jsonb_agg(s.name order by s.name) from public.user_skills us
                             join public.skills s on s.id = us.skill_id where us.user_id = u.id), '[]'),
        'jobs', coalesce((select jsonb_agg(concat_ws(' at ', w.title, c.name)) from public.work_entries w
                           left join public.companies c on c.id = w.company_id where w.user_id = u.id), '[]'),
        'topics', coalesce(to_jsonb(o.topics), '[]')))
        from public.users u
        join public.alumni_open_to o on o.user_id = u.id
        left join public.profiles p on p.user_id = u.id
       where u.id <> a.asker_id and public.f3_eligible(u.id)
         and not exists (select 1 from public.question_routes r where r.question_id = p_question and r.alumni_id = u.id)
    ), '[]'));
end;
$$;

-- p_routes: [{"alumni_id", "score", "reason"}], best first. Eligibility is checked again here.
create function public.complete_ask_route(p_question uuid, p_routes jsonb)
returns int
language plpgsql security definer set search_path = ''
as $$
declare a public.ask_requests%rowtype; x record; n int := 0; t text;
begin
  select * into a from public.ask_requests where question_id = p_question and status = 'queued' for update;
  if not found then return 0; end if;
  select title into t from public.questions where id = p_question and deleted_at is null and moderation = 'approved';
  if t is not null then
    for x in select (e ->> 'alumni_id')::uuid as id, (e ->> 'score')::numeric as score, e ->> 'reason' as reason
               from jsonb_array_elements(coalesce(p_routes, '[]')) with ordinality as j(e, i) order by i loop
      exit when n >= 3;
      continue when x.id = a.asker_id or not public.f3_eligible(x.id);
      insert into public.question_routes (question_id, alumni_id, round_no, fit_score, reason, expires_at)
        values (p_question, x.id, a.round_no, least(greatest(x.score, 0), 1), left(x.reason, 300), now() + interval '48 hours')
        on conflict (question_id, alumni_id) do nothing;
      if found then
        n := n + 1;
        perform public.notify_pref(x.id, 'ask_offer', 'A student has a question for you', left(t, 200), '/ask/inbox');
      end if;
    end loop;
  end if;
  update public.ask_requests set status = case when n > 0 then 'matched' else 'no_match' end where question_id = p_question;
  if n = 0 then
    perform public.notify_pref(a.asker_id, 'ask_no_match', 'No one is free to take your question right now',
      'It stays in the forum for everyone.', '/forum/' || p_question);
  end if;
  return n;
end;
$$;

create function public.fail_ask_route(p_question uuid, p_code text)
returns void
language sql security definer set search_path = ''
as $$
  update public.ask_requests set status = 'failed', error_code = left(p_code, 60)
   where question_id = p_question and status = 'queued';
$$;

-- ------------------------------------------------------------------ expiry (pg_cron)
create function public.expire_ask_routes()
returns int
language plpgsql security definer set search_path = ''
as $$
declare q uuid; n int := 0;
begin
  for q in with gone as (
             update public.question_routes set status = 'expired'
              where status = 'offered' and expires_at <= now() returning question_id)
           select distinct question_id from gone loop
    perform public.f3_next_round(q);
    n := n + 1;
  end loop;
  return n;
end;
$$;
select cron.schedule('ask-expire', '*/5 * * * *', 'select public.expire_ask_routes()');

-- ------------------------------------------------------------------ grants
revoke all on function public.f3_eligible(uuid), public.f3_next_round(uuid), public.ask_route_input(uuid),
  public.complete_ask_route(uuid, jsonb), public.fail_ask_route(uuid, text), public.expire_ask_routes()
  from public, anon, authenticated;
grant execute on function public.ask_route_input(uuid), public.complete_ask_route(uuid, jsonb),
  public.fail_ask_route(uuid, text) to service_role;
revoke all on function public.ask_alumni(uuid), public.ask_status(uuid), public.my_ask_inbox(),
  public.respond_ask(uuid, boolean), public.my_ask_settings(), public.set_ask_settings(boolean, boolean, int)
  from public, anon;
grant execute on function public.ask_alumni(uuid), public.ask_status(uuid), public.my_ask_inbox(),
  public.respond_ask(uuid, boolean), public.my_ask_settings(), public.set_ask_settings(boolean, boolean, int)
  to authenticated;
