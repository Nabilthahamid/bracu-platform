-- 0008: Q&A forum (F6) functions. Every write to the forum goes through one of these
-- (safety rule c). All are SECURITY DEFINER with a fixed search_path.
--
-- Errors are plain keys in the message so the app can map them without parsing prose:
--   not_allowed, not_found, rate_limited, invalid_<reason>
-- Daily limits are a rolling 24 hours. Deleted rows still count, so delete-and-repost does
-- not get around a limit.

-- ------------------------------------------------------------------ helpers (not callable by clients)
create function public.forum_fail(p_key text)
returns void
language plpgsql stable set search_path = ''
as $$
begin
  case
    when p_key = 'not_allowed' then raise exception 'not_allowed' using errcode = '42501';
    when p_key = 'not_found' then raise exception 'not_found' using errcode = 'P0002';
    when p_key = 'rate_limited' then raise exception 'rate_limited' using errcode = 'P0001';
    else raise exception '%', p_key using errcode = '22023';
  end case;
end;
$$;

-- The caller must be a signed-in, active member. Returns their id.
create function public.forum_member()
returns uuid
language plpgsql stable security definer set search_path = ''
as $$
begin
  if (select auth.uid()) is null or not public.is_active_user() then
    perform public.forum_fail('not_allowed');
  end if;
  return (select auth.uid());
end;
$$;

-- The question a target belongs to, but only when a member may see it. Null otherwise.
create function public.forum_visible_question(p_kind public.entity_kind, p_id uuid)
returns uuid
language sql stable security definer set search_path = ''
as $$
  select q.id
  from public.questions q
  where q.moderation = 'approved' and q.deleted_at is null and q.visibility = 'public'
    and (
      (p_kind = 'question' and q.id = p_id)
      or (p_kind = 'answer' and exists (
            select 1 from public.answers a
            where a.id = p_id and a.question_id = q.id
              and a.moderation = 'approved' and a.deleted_at is null))
    );
$$;

create function public.forum_recompute_score(p_kind public.entity_kind, p_id uuid)
returns int
language plpgsql security definer set search_path = ''
as $$
declare s int;
begin
  select coalesce(sum(value), 0)::int into s
    from public.votes where target_kind = p_kind and target_id = p_id;
  if p_kind = 'question' then
    update public.questions set score = s where id = p_id;
  else
    update public.answers set score = s where id = p_id;
  end if;
  return s;
end;
$$;

revoke all on function public.forum_fail(text), public.forum_member(),
  public.forum_visible_question(public.entity_kind, uuid),
  public.forum_recompute_score(public.entity_kind, uuid) from public, anon, authenticated;

-- ------------------------------------------------------------------ post_question
create function public.post_question(
  p_title text, p_body text, p_tag_ids uuid[], p_is_anonymous boolean default false)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  tags uuid[] := coalesce(array(select distinct t from unnest(p_tag_ids) t), '{}');
  qid uuid;
begin
  p_title := btrim(coalesce(p_title, ''));
  p_body := nullif(btrim(coalesce(p_body, '')), '');
  if char_length(p_title) < 10 or char_length(p_title) > 250 then
    perform public.forum_fail('invalid_title');
  end if;
  if p_body is not null and char_length(p_body) > 10000 then
    perform public.forum_fail('invalid_body');
  end if;
  if cardinality(tags) > 5 then perform public.forum_fail('invalid_tags'); end if;
  if cardinality(tags) > 0 and (
       select count(*) from public.tags t where t.id = any (tags) and t.is_active) <> cardinality(tags) then
    perform public.forum_fail('invalid_tags');
  end if;
  if (select count(*) from public.questions
       where author_id = me and created_at > now() - interval '1 day') >= 10 then
    perform public.forum_fail('rate_limited');
  end if;

  insert into public.questions (author_id, title, body, is_anonymous)
  values (me, p_title, p_body, coalesce(p_is_anonymous, false))
  returning id into qid;
  insert into public.question_tags (question_id, tag_id) select qid, t from unnest(tags) t;
  return qid;
end;
$$;

-- ------------------------------------------------------------------ post_answer
create function public.post_answer(p_question_id uuid, p_body text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  asker uuid;
  aid uuid;
begin
  p_body := btrim(coalesce(p_body, ''));
  if char_length(p_body) < 1 or char_length(p_body) > 10000 then
    perform public.forum_fail('invalid_body');
  end if;
  if public.forum_visible_question('question', p_question_id) is null then
    perform public.forum_fail('not_found');
  end if;
  if (select count(*) from public.answers
       where author_id = me and created_at > now() - interval '1 day') >= 30 then
    perform public.forum_fail('rate_limited');
  end if;

  insert into public.answers (question_id, author_id, body)
  values (p_question_id, me, p_body) returning id into aid;

  select author_id into asker from public.questions where id = p_question_id;
  if asker <> me then
    -- no name in the notification: the asker may be anonymous, and so may be the answerer
    perform public.notify_user(asker, 'forum_answer', 'Your question has a new answer',
      null, '/forum/' || p_question_id::text);
  end if;
  return aid;
end;
$$;

-- ------------------------------------------------------------------ post_comment
create function public.post_comment(p_target_kind public.entity_kind, p_target_id uuid, p_body text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  cid uuid;
begin
  if p_target_kind not in ('question', 'answer') then perform public.forum_fail('invalid_target'); end if;
  p_body := btrim(coalesce(p_body, ''));
  if char_length(p_body) < 1 or char_length(p_body) > 1000 then
    perform public.forum_fail('invalid_body');
  end if;
  if public.forum_visible_question(p_target_kind, p_target_id) is null then
    perform public.forum_fail('not_found');
  end if;
  if (select count(*) from public.comments
       where author_id = me and created_at > now() - interval '1 day') >= 60 then
    perform public.forum_fail('rate_limited');
  end if;
  insert into public.comments (target_kind, target_id, author_id, body)
  values (p_target_kind, p_target_id, me, p_body) returning id into cid;
  return cid;
end;
$$;

-- ------------------------------------------------------------------ cast_vote
-- p_value: 1 up, -1 down, 0 take the vote back. Returns the new score.
create function public.cast_vote(p_target_kind public.entity_kind, p_target_id uuid, p_value int)
returns int
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  owner uuid;
begin
  if p_target_kind not in ('question', 'answer') then perform public.forum_fail('invalid_target'); end if;
  if p_value not in (-1, 0, 1) then perform public.forum_fail('invalid_value'); end if;
  if public.forum_visible_question(p_target_kind, p_target_id) is null then
    perform public.forum_fail('not_found');
  end if;
  if p_target_kind = 'question' then
    select author_id into owner from public.questions where id = p_target_id;
  else
    select author_id into owner from public.answers where id = p_target_id;
  end if;
  if owner = me then perform public.forum_fail('not_allowed'); end if;

  if p_value = 0 then
    delete from public.votes where user_id = me and target_kind = p_target_kind and target_id = p_target_id;
  else
    insert into public.votes (user_id, target_kind, target_id, value)
    values (me, p_target_kind, p_target_id, p_value)
    on conflict (user_id, target_kind, target_id) do update set value = excluded.value;
  end if;
  return public.forum_recompute_score(p_target_kind, p_target_id);
end;
$$;

-- ------------------------------------------------------------------ accept_answer
create function public.accept_answer(p_question_id uuid, p_answer_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  if public.forum_visible_question('question', p_question_id) is null then
    perform public.forum_fail('not_found');
  end if;
  if (select author_id from public.questions where id = p_question_id) <> me then
    perform public.forum_fail('not_allowed');
  end if;
  if not exists (select 1 from public.answers a
                  where a.id = p_answer_id and a.question_id = p_question_id
                    and a.moderation = 'approved' and a.deleted_at is null) then
    perform public.forum_fail('not_found');
  end if;
  update public.answers set is_accepted = false
   where question_id = p_question_id and is_accepted and id <> p_answer_id;
  update public.answers set is_accepted = true where id = p_answer_id;
  update public.questions set accepted_answer_id = p_answer_id, status = 'answered'
   where id = p_question_id;
end;
$$;

-- ------------------------------------------------------------------ edit_content / delete_content
create function public.edit_content(p_kind public.entity_kind, p_id uuid, p_new_body text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  owner uuid;
  max_len int;
begin
  p_new_body := btrim(coalesce(p_new_body, ''));
  max_len := case p_kind when 'comment' then 1000 else 10000 end;
  if p_kind not in ('question', 'answer', 'comment') then perform public.forum_fail('invalid_target'); end if;
  if char_length(p_new_body) > max_len or (p_kind <> 'question' and p_new_body = '') then
    perform public.forum_fail('invalid_body');
  end if;

  if p_kind = 'question' then
    select author_id into owner from public.questions where id = p_id and deleted_at is null and moderation = 'approved';
  elsif p_kind = 'answer' then
    select author_id into owner from public.answers where id = p_id and deleted_at is null and moderation = 'approved';
  else
    select author_id into owner from public.comments where id = p_id and deleted_at is null and moderation = 'approved';
  end if;
  if owner is null then perform public.forum_fail('not_found'); end if;
  if owner <> me then perform public.forum_fail('not_allowed'); end if;

  if p_kind = 'question' then
    update public.questions set body = nullif(p_new_body, ''), edited_at = now() where id = p_id;
  elsif p_kind = 'answer' then
    update public.answers set body = p_new_body, edited_at = now() where id = p_id;
  else
    update public.comments set body = p_new_body, edited_at = now() where id = p_id;
  end if;
end;
$$;

create function public.delete_content(p_kind public.entity_kind, p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  owner uuid;
  qid uuid;
begin
  if p_kind not in ('question', 'answer', 'comment') then perform public.forum_fail('invalid_target'); end if;
  if p_kind = 'question' then
    select author_id into owner from public.questions where id = p_id and deleted_at is null;
  elsif p_kind = 'answer' then
    select author_id, question_id into owner, qid from public.answers where id = p_id and deleted_at is null;
  else
    select author_id into owner from public.comments where id = p_id and deleted_at is null;
  end if;
  if owner is null then perform public.forum_fail('not_found'); end if;
  if owner <> me then perform public.forum_fail('not_allowed'); end if;

  if p_kind = 'question' then
    update public.questions set deleted_at = now() where id = p_id;
  elsif p_kind = 'answer' then
    update public.answers set deleted_at = now(), is_accepted = false where id = p_id;
    -- losing the accepted answer reopens the question
    update public.questions set accepted_answer_id = null, status = 'open'
     where id = qid and accepted_answer_id = p_id;
  else
    update public.comments set deleted_at = now() where id = p_id;
  end if;
end;
$$;

-- ------------------------------------------------------------------ report_content
create function public.report_content(
  p_target_kind public.entity_kind, p_target_id uuid, p_reason text, p_detail text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := public.forum_member();
  owner uuid;
  n int;
begin
  if p_target_kind not in ('question', 'answer', 'comment') then perform public.forum_fail('invalid_target'); end if;
  if p_reason not in ('scam', 'spam', 'harassment', 'wrong_info', 'other') then
    perform public.forum_fail('invalid_reason');
  end if;
  p_detail := nullif(btrim(coalesce(p_detail, '')), '');
  if p_detail is not null and char_length(p_detail) > 1000 then perform public.forum_fail('invalid_detail'); end if;

  -- the target must be something this person can see
  if p_target_kind = 'comment' then
    select c.author_id into owner from public.comments c
     where c.id = p_target_id and c.moderation = 'approved' and c.deleted_at is null
       and public.forum_visible_question(c.target_kind, c.target_id) is not null;
  elsif public.forum_visible_question(p_target_kind, p_target_id) is not null then
    if p_target_kind = 'question' then
      select author_id into owner from public.questions where id = p_target_id;
    else
      select author_id into owner from public.answers where id = p_target_id;
    end if;
  end if;
  if owner is null then perform public.forum_fail('not_found'); end if;
  if owner = me then perform public.forum_fail('not_allowed'); end if;
  if exists (select 1 from public.content_reports
              where reporter_id = me and target_kind = p_target_kind and target_id = p_target_id) then
    perform public.forum_fail('invalid_already_reported');
  end if;

  insert into public.content_reports (reporter_id, target_kind, target_id, reason, detail)
  values (me, p_target_kind, p_target_id, p_reason, p_detail);

  -- three different people: hide it until staff look
  select count(distinct reporter_id) into n from public.content_reports
   where target_kind = p_target_kind and target_id = p_target_id and status = 'pending';
  if n >= 3 then
    if p_target_kind = 'question' then
      update public.questions set moderation = 'flagged' where id = p_target_id and moderation = 'approved';
    elsif p_target_kind = 'answer' then
      update public.answers set moderation = 'flagged' where id = p_target_id and moderation = 'approved';
    else
      update public.comments set moderation = 'flagged' where id = p_target_id and moderation = 'approved';
    end if;
  end if;
end;
$$;

-- ------------------------------------------------------------------ staff: queue, resolve, reveal, tags
-- The queue shows the reported text but never the author.
create function public.staff_report_queue(p_status public.moderation_status default 'pending')
returns table (
  report_id uuid, target_kind public.entity_kind, target_id uuid, question_id uuid,
  snippet text, is_anonymous boolean, target_moderation public.moderation_status,
  report_count int, reasons text[], first_reported_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  return query
  select r.id, r.target_kind, r.target_id,
         case r.target_kind
           when 'question' then r.target_id
           when 'answer' then (select a.question_id from public.answers a where a.id = r.target_id)
           else (select case c.target_kind when 'question' then c.target_id
                   else (select a.question_id from public.answers a where a.id = c.target_id) end
                   from public.comments c where c.id = r.target_id)
         end,
         left(case r.target_kind
           when 'question' then (select q.title from public.questions q where q.id = r.target_id)
           when 'answer' then (select a.body from public.answers a where a.id = r.target_id)
           else (select c.body from public.comments c where c.id = r.target_id) end, 300),
         case r.target_kind
           when 'question' then coalesce((select q.is_anonymous from public.questions q where q.id = r.target_id), false)
           else false end,
         case r.target_kind
           when 'question' then (select q.moderation from public.questions q where q.id = r.target_id)
           when 'answer' then (select a.moderation from public.answers a where a.id = r.target_id)
           else (select c.moderation from public.comments c where c.id = r.target_id) end,
         (select count(*)::int from public.content_reports x
           where x.target_kind = r.target_kind and x.target_id = r.target_id and x.status = r.status),
         array(select distinct x.reason::text from public.content_reports x
                where x.target_kind = r.target_kind and x.target_id = r.target_id and x.status = r.status),
         (select min(x.created_at) from public.content_reports x
           where x.target_kind = r.target_kind and x.target_id = r.target_id and x.status = r.status)
  from public.content_reports r
  where r.status = p_status
    -- one row per reported item: the oldest report stands for the group
    and r.id = (select x.id from public.content_reports x
                 where x.target_kind = r.target_kind and x.target_id = r.target_id and x.status = r.status
                 order by x.created_at, x.id limit 1)
  order by 10, 1;
end;
$$;

create function public.staff_resolve_report(p_report_id uuid, p_action text, p_note text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  me uuid := (select auth.uid());
  r public.content_reports%rowtype;
  new_mod public.moderation_status;
  new_report public.moderation_status;
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  if p_action not in ('dismiss', 'remove', 'restore') then perform public.forum_fail('invalid_action'); end if;
  select * into r from public.content_reports where id = p_report_id;
  if not found then perform public.forum_fail('not_found'); end if;

  if p_action = 'remove' then new_mod := 'removed'; new_report := 'removed';
  elsif p_action = 'restore' then new_mod := 'approved'; new_report := 'rejected';
  else new_mod := 'approved'; new_report := 'rejected';
  end if;

  -- the decision covers every open report on the same item
  update public.content_reports
     set status = new_report, handled_by = me, handled_at = now()
   where target_kind = r.target_kind and target_id = r.target_id and status = 'pending';
  update public.content_reports
     set status = new_report, handled_by = me, handled_at = now()
   where id = p_report_id and handled_at is null;

  if r.target_kind = 'question' then
    update public.questions set moderation = new_mod
     where id = r.target_id and (p_action <> 'dismiss' or moderation = 'flagged');
  elsif r.target_kind = 'answer' then
    update public.answers set moderation = new_mod
     where id = r.target_id and (p_action <> 'dismiss' or moderation = 'flagged');
  elsif r.target_kind = 'comment' then
    update public.comments set moderation = new_mod
     where id = r.target_id and (p_action <> 'dismiss' or moderation = 'flagged');
  end if;
  if p_action = 'remove' and r.target_kind = 'answer' then
    update public.questions set accepted_answer_id = null, status = 'open'
     where accepted_answer_id = r.target_id;
  end if;

  perform public.log_audit('forum.' || p_action, r.target_kind::text, r.target_id,
    jsonb_build_object('report_id', p_report_id, 'note', left(p_note, 500)));
end;
$$;

-- Staff only. Writes an audit row every time, so a reveal can always be reviewed later.
create function public.staff_reveal_author(p_question_id uuid)
returns table (author_id uuid, author_name text)
language plpgsql security definer set search_path = ''
as $$
declare owner uuid;
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  select q.author_id into owner from public.questions q where q.id = p_question_id;
  if owner is null then perform public.forum_fail('not_found'); end if;
  perform public.log_audit('forum.reveal_author', 'question', p_question_id, null);
  return query select u.id, u.full_name::text from public.users u where u.id = owner;
end;
$$;

create function public.staff_manage_tag(p_name text, p_is_active boolean default true)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare tid uuid;
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  p_name := btrim(coalesce(p_name, ''));
  if char_length(p_name) < 2 or char_length(p_name) > 60 then perform public.forum_fail('invalid_name'); end if;
  insert into public.tags (name, is_active) values (p_name, coalesce(p_is_active, true))
  on conflict (name) do update set is_active = excluded.is_active
  returning id into tid;
  perform public.log_audit('forum.tag', 'tag', tid,
    jsonb_build_object('name', p_name, 'is_active', coalesce(p_is_active, true)));
  return tid;
end;
$$;

-- ------------------------------------------------------------------ search_questions
-- Reads through questions_public, so it can never return more than the view allows. The
-- search column itself is not exposed; this function (definer) joins it by id.
create function public.search_questions(
  p_query text default null, p_tag_id uuid default null,
  p_sort text default 'newest', p_limit int default 20, p_offset int default 0)
returns setof public.questions_public
language plpgsql stable security definer set search_path = ''
as $$
declare tsq tsquery;
begin
  perform public.forum_member();
  if p_sort not in ('newest', 'top', 'unanswered') then perform public.forum_fail('invalid_sort'); end if;
  p_limit := least(greatest(coalesce(p_limit, 20), 1), 20);
  p_offset := greatest(coalesce(p_offset, 0), 0);
  if nullif(btrim(coalesce(p_query, '')), '') is not null then
    -- Every word is a prefix match ("scholar" finds "scholarship"). The 'simple' config has no
    -- stemmer, and Bangla words carry suffixes (ইন্টার্নশিপ / ইন্টার্নশিপের), so an exact match
    -- would miss them. Operator characters are stripped so user input cannot break the query.
    select to_tsquery('simple', string_agg(quote_literal(w) || ':*', ' & '))
      into tsq
      from regexp_split_to_table(
             regexp_replace(left(p_query, 200), '[''\\&|!():*<>"]', ' ', 'g'), '\s+') w
     where w <> '';
  end if;

  return query
  select v.*
  from public.questions_public v
  join public.questions q on q.id = v.id
  where (tsq is null or q.search @@ tsq)
    and (p_tag_id is null or exists (
          select 1 from public.question_tags qt where qt.question_id = v.id and qt.tag_id = p_tag_id))
    and (p_sort <> 'unanswered' or (v.answer_count = 0 and v.accepted_answer_id is null))
  order by
    case when tsq is not null then ts_rank(q.search, tsq) end desc nulls last,
    case when p_sort = 'top' then v.score end desc nulls last,
    v.created_at desc, v.id
  limit p_limit offset p_offset;
end;
$$;

-- ------------------------------------------------------------------ my_questions
-- The author's own items that the public views no longer show (waiting, flagged, removed,
-- or deleted by them), so a person can see what happened to their post.
create function public.my_questions()
returns table (kind text, id uuid, question_id uuid, text_preview text,
               moderation public.moderation_status, deleted boolean, created_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
  select 'question', q.id, q.id, left(q.title, 200), q.moderation, q.deleted_at is not null, q.created_at
    from public.questions q
   where q.author_id = me and (q.moderation <> 'approved' or q.deleted_at is not null)
  union all
  select 'answer', a.id, a.question_id, left(a.body, 200), a.moderation, a.deleted_at is not null, a.created_at
    from public.answers a
   where a.author_id = me and (a.moderation <> 'approved' or a.deleted_at is not null)
  order by 7 desc;
end;
$$;

-- ------------------------------------------------------------------ who may call what
revoke all on function
  public.post_question(text, text, uuid[], boolean), public.post_answer(uuid, text),
  public.post_comment(public.entity_kind, uuid, text), public.cast_vote(public.entity_kind, uuid, int),
  public.accept_answer(uuid, uuid), public.edit_content(public.entity_kind, uuid, text),
  public.delete_content(public.entity_kind, uuid),
  public.report_content(public.entity_kind, uuid, text, text),
  public.staff_report_queue(public.moderation_status), public.staff_resolve_report(uuid, text, text),
  public.staff_reveal_author(uuid), public.staff_manage_tag(text, boolean),
  public.search_questions(text, uuid, text, int, int), public.my_questions()
  from public, anon;
grant execute on function
  public.post_question(text, text, uuid[], boolean), public.post_answer(uuid, text),
  public.post_comment(public.entity_kind, uuid, text), public.cast_vote(public.entity_kind, uuid, int),
  public.accept_answer(uuid, uuid), public.edit_content(public.entity_kind, uuid, text),
  public.delete_content(public.entity_kind, uuid),
  public.report_content(public.entity_kind, uuid, text, text),
  public.staff_report_queue(public.moderation_status), public.staff_resolve_report(uuid, text, text),
  public.staff_reveal_author(uuid), public.staff_manage_tag(text, boolean),
  public.search_questions(text, uuid, text, int, int), public.my_questions()
  to authenticated;
