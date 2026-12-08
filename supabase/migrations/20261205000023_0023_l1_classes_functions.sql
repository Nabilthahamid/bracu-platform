-- 0023 (L1 Classroom): every write goes through these functions (safety rule c).
-- All SECURITY DEFINER with a fixed (empty) search_path. Errors are plain keys through
-- public.forum_fail: not_allowed (42501), not_found (P0002), rate_limited (P0001), invalid_<x> (22023).

-- ------------------------------------------------------------------ internal helpers
-- Active class the caller may write to, as teacher (p_teacher_only) or teacher/ta. Returns the class.
create function public.class_writable(p_class uuid, p_teacher_only boolean default false)
returns public.classes
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype;
begin
  select * into c from public.classes where id = p_class;
  if not found then perform public.forum_fail('not_found'); end if;
  if not (case when p_teacher_only then public.is_class_teacher(p_class) else public.is_class_writer(p_class) end) then
    perform public.forum_fail('not_allowed');
  end if;
  if c.status <> 'active' then perform public.forum_fail('class_archived'); end if;
  return c;
end;
$$;

-- 8 random characters, no 0, O, 1 or I. Uses the database's secure uuid generator, not random().
create function public.class_new_join_code()
returns text
language plpgsql volatile security definer set search_path = ''
as $$
declare alphabet constant text := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; code text; b bytea; i int;
begin
  loop
    code := '';
    b := substring(uuid_send(gen_random_uuid()) from 1 for 6) || substring(uuid_send(gen_random_uuid()) from 1 for 2);
    for i in 0..7 loop
      code := code || substr(alphabet, (get_byte(b, i) & 31) + 1, 1);
    end loop;
    exit when not exists (select 1 from public.classes where join_code = code);
  end loop;
  return code;
end;
$$;

-- Notify every active student of a class (respects each person's notification preference).
create function public.class_notify_students(p_class uuid, p_type text, p_title text, p_body text, p_link text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare s uuid;
begin
  for s in select user_id from public.class_members
            where class_id = p_class and status = 'active' and role = 'student' loop
    perform public.notify_pref(s, p_type, p_title, p_body, p_link);
  end loop;
end;
$$;
revoke all on function public.class_writable(uuid, boolean), public.class_new_join_code(),
  public.class_notify_students(uuid, text, text, text, text) from public, anon, authenticated;

-- ------------------------------------------------------------------ teacher approval
create function public.request_teacher_role(p_department uuid, p_note text default null)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); rid uuid;
begin
  if public.has_role('teacher') then perform public.forum_fail('already_teacher'); end if;
  p_note := nullif(btrim(coalesce(p_note, '')), '');
  if p_note is not null and char_length(p_note) > 500 then perform public.forum_fail('invalid_note'); end if;
  if p_department is not null and not exists (select 1 from public.departments where id = p_department) then
    perform public.forum_fail('invalid_department');
  end if;
  begin
    insert into public.teacher_requests (user_id, department_id, note) values (me, p_department, p_note) returning id into rid;
  exception when unique_violation then
    perform public.forum_fail('already_requested');
  end;
  perform public.notify_staff('teacher_request', 'New teacher request', 'A user asked to become a teacher.', '/staff/teachers');
  return rid;
end;
$$;

-- The caller's latest request: status and reason only.
create function public.my_teacher_request()
returns table (id uuid, status text, reject_reason text, created_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query select r.id, r.status::text, r.reject_reason::text, r.created_at
    from public.teacher_requests r where r.user_id = me order by r.created_at desc limit 1;
end;
$$;

create function public.pending_teacher_requests()
returns table (id uuid, user_id uuid, full_name text, email text, department_name text, note text, created_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  return query select r.id, r.user_id, u.full_name::text, u.email::text, d.name::text, r.note::text, r.created_at
    from public.teacher_requests r
    join public.users u on u.id = r.user_id
    left join public.departments d on d.id = r.department_id
    where r.status = 'pending' order by r.created_at;
end;
$$;

create function public.staff_review_teacher_request(p_id uuid, p_action text, p_reason text default null)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); r public.teacher_requests%rowtype; rid smallint;
begin
  if not public.is_staff() then perform public.forum_fail('not_allowed'); end if;
  if p_action not in ('approve', 'reject') then perform public.forum_fail('invalid_action'); end if;
  select * into r from public.teacher_requests where id = p_id and status = 'pending' for update;
  if not found then perform public.forum_fail('not_found'); end if;
  p_reason := nullif(btrim(coalesce(p_reason, '')), '');
  if p_action = 'reject' and (p_reason is null or char_length(p_reason) not between 3 and 300) then
    perform public.forum_fail('invalid_reason');
  end if;
  if p_action = 'approve' then
    select id into rid from public.roles where code = 'teacher';
    insert into public.user_roles (user_id, role_id, granted_by) values (r.user_id, rid, me)
      on conflict do nothing;
    update public.teacher_requests set status = 'approved', reviewed_by = me, reviewed_at = now() where id = p_id;
    perform public.log_audit('teacher_approved', 'teacher_request', p_id, jsonb_build_object('user_id', r.user_id));
    perform public.notify_pref(r.user_id, 'teacher_reviewed', 'You are now a teacher', 'You can create classes.', '/classes');
  else
    update public.teacher_requests set status = 'rejected', reviewed_by = me, reviewed_at = now(), reject_reason = p_reason where id = p_id;
    perform public.log_audit('teacher_rejected', 'teacher_request', p_id, jsonb_build_object('user_id', r.user_id));
    perform public.notify_pref(r.user_id, 'teacher_reviewed', 'Teacher request not approved', p_reason, '/classes');
  end if;
end;
$$;

-- ------------------------------------------------------------------ classes
create function public.create_class(
  p_course_id uuid, p_course_code text, p_course_title text, p_department uuid, p_section text, p_term text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); cid uuid; course uuid := p_course_id; new_id uuid;
begin
  if not public.has_role('teacher') then perform public.forum_fail('not_allowed'); end if;
  p_section := btrim(coalesce(p_section, '')); p_term := btrim(coalesce(p_term, ''));
  if char_length(p_section) not between 1 and 10 then perform public.forum_fail('invalid_section'); end if;
  if char_length(p_term) not between 3 and 20 then perform public.forum_fail('invalid_term'); end if;
  if course is not null then
    if not exists (select 1 from public.courses where id = course and is_active) then perform public.forum_fail('invalid_course'); end if;
  else
    p_course_code := upper(btrim(coalesce(p_course_code, '')));
    p_course_title := btrim(coalesce(p_course_title, ''));
    if p_course_code !~ '^[A-Z0-9 -]{3,20}$' then perform public.forum_fail('invalid_course_code'); end if;
    select id into course from public.courses where code = p_course_code;
    if course is null then
      if char_length(p_course_title) not between 3 and 200 then perform public.forum_fail('invalid_course_title'); end if;
      insert into public.courses (code, title, department_id, created_by) values (p_course_code, p_course_title, p_department, me)
        returning id into course;
    end if;
  end if;
  insert into public.classes (course_id, teacher_id, section, term, join_code)
    values (course, me, p_section, p_term, public.class_new_join_code()) returning id into new_id;
  insert into public.class_members (class_id, user_id, role) values (new_id, me, 'teacher');
  return new_id;
end;
$$;

create function public.reset_join_code(p_class uuid)
returns text
language plpgsql security definer set search_path = ''
as $$
declare c public.classes%rowtype; code text;
begin
  c := public.class_writable(p_class, true);
  code := public.class_new_join_code();
  update public.classes set join_code = code where id = p_class;
  return code;
end;
$$;

create function public.set_join_enabled(p_class uuid, p_enabled boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare c public.classes%rowtype;
begin
  c := public.class_writable(p_class, true);
  update public.classes set join_enabled = coalesce(p_enabled, false) where id = p_class;
end;
$$;

-- Returns 'joined', 'already_member' or 'invalid_code'. A wrong code is RETURNED, not raised, so the
-- failed try is saved (a raised error would roll the insert back). Too many tries RAISES rate_limited.
create function public.join_class(p_code text)
returns table (result text, class_id uuid)
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; m public.class_members%rowtype; code text;
begin
  if public.has_role('teacher') then perform public.forum_fail('not_allowed'); end if;
  if (select count(*) from public.class_join_attempts a
       where a.user_id = me and a.attempted_at > now() - interval '1 hour') >= 10 then
    perform public.forum_fail('rate_limited');
  end if;
  code := upper(btrim(coalesce(p_code, '')));
  select * into c from public.classes x where x.join_code = code and x.join_enabled and x.status = 'active';
  if not found then
    insert into public.class_join_attempts (user_id) values (me);
    return query select 'invalid_code'::text, null::uuid; return;
  end if;
  select * into m from public.class_members x where x.class_id = c.id and x.user_id = me;
  if found and m.status = 'active' then
    return query select 'already_member'::text, c.id; return;
  end if;
  -- someone the teacher removed may not come back with the code; someone who left may
  if found and m.removed_by is distinct from me then
    insert into public.class_join_attempts (user_id) values (me);
    return query select 'invalid_code'::text, null::uuid; return;
  end if;
  if found then
    update public.class_members set status = 'active', removed_at = null, removed_by = null, joined_at = now(), last_seen_at = now()
      where class_members.class_id = c.id and user_id = me;
  else
    insert into public.class_members (class_id, user_id, role) values (c.id, me, 'student');
  end if;
  -- one unread "new students" notice per class, not one per student
  if not exists (select 1 from public.notifications n
                  where n.user_id = c.teacher_id and n.type = 'class_join' and n.deep_link = '/classes/' || c.id and n.read_at is null) then
    perform public.notify_pref(c.teacher_id, 'class_join', 'New students joined your class', null, '/classes/' || c.id);
  end if;
  return query select 'joined'::text, c.id;
end;
$$;

create function public.leave_class(p_class uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); m public.class_members%rowtype;
begin
  select * into m from public.class_members where class_id = p_class and user_id = me and status = 'active';
  if not found then perform public.forum_fail('not_found'); end if;
  if m.role = 'teacher' then perform public.forum_fail('not_allowed'); end if;
  update public.class_members set status = 'removed', removed_at = now(), removed_by = me where class_id = p_class and user_id = me;
end;
$$;

create function public.remove_member(p_class uuid, p_user uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype;
begin
  c := public.class_writable(p_class, true);
  if p_user = me then perform public.forum_fail('not_allowed'); end if;
  update public.class_members set status = 'removed', removed_at = now(), removed_by = me
    where class_id = p_class and user_id = p_user and status = 'active' and role <> 'teacher';
  if not found then perform public.forum_fail('not_found'); end if;
end;
$$;

-- Teacher makes an active student a ta, or a ta a student again.
create function public.set_member_role(p_class uuid, p_user uuid, p_role text)
returns void
language plpgsql security definer set search_path = ''
as $$
declare c public.classes%rowtype;
begin
  c := public.class_writable(p_class, true);
  if p_role not in ('ta', 'student') then perform public.forum_fail('invalid_role'); end if;
  update public.class_members set role = p_role
    where class_id = p_class and user_id = p_user and status = 'active' and role <> 'teacher';
  if not found then perform public.forum_fail('not_found'); end if;
end;
$$;

create function public.archive_class(p_class uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype;
begin
  select * into c from public.classes where id = p_class;
  if not found then perform public.forum_fail('not_found'); end if;
  if not (public.is_class_teacher(p_class) or public.is_staff()) then perform public.forum_fail('not_allowed'); end if;
  if c.status = 'archived' then return; end if;
  update public.classes set status = 'archived', archived_at = now(), join_enabled = false where id = p_class;
  perform public.log_audit('class_archived', 'class', p_class, null);
end;
$$;

-- ------------------------------------------------------------------ announcements
create function public.post_announcement(p_class uuid, p_title text, p_body text, p_pinned boolean default false)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; aid uuid;
begin
  c := public.class_writable(p_class);
  p_title := btrim(coalesce(p_title, '')); p_body := btrim(coalesce(p_body, ''));
  if char_length(p_title) not between 1 and 200 then perform public.forum_fail('invalid_title'); end if;
  if char_length(p_body) not between 1 and 4000 then perform public.forum_fail('invalid_body'); end if;
  insert into public.class_announcements (class_id, author_id, title, body, is_pinned)
    values (p_class, me, p_title, p_body, coalesce(p_pinned, false)) returning id into aid;
  perform public.class_notify_students(p_class, 'announcement', left(p_title, 200), null, '/classes/' || p_class);
  return aid;
end;
$$;

create function public.edit_announcement(p_id uuid, p_title text, p_body text, p_pinned boolean default false)
returns void
language plpgsql security definer set search_path = ''
as $$
declare a public.class_announcements%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into a from public.class_announcements where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(a.class_id);
  p_title := btrim(coalesce(p_title, '')); p_body := btrim(coalesce(p_body, ''));
  if char_length(p_title) not between 1 and 200 then perform public.forum_fail('invalid_title'); end if;
  if char_length(p_body) not between 1 and 4000 then perform public.forum_fail('invalid_body'); end if;
  update public.class_announcements set title = p_title, body = p_body, is_pinned = coalesce(p_pinned, false), edited_at = now() where id = p_id;
end;
$$;

create function public.delete_announcement(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare a public.class_announcements%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into a from public.class_announcements where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(a.class_id);
  update public.class_announcements set deleted_at = now() where id = p_id;
end;
$$;

-- ------------------------------------------------------------------ materials
create function public.class_check_material(p_kind text, p_file uuid, p_url text, p_body text, p_me uuid)
returns text
language plpgsql stable security definer set search_path = ''
as $$
begin
  if p_kind = 'link' then
    p_url := btrim(coalesce(p_url, ''));
    if not public.opp_valid_url(p_url) then perform public.forum_fail('invalid_link'); end if;
    return p_url;
  elsif p_kind = 'file' then
    -- the file must be the caller's own, in the class bucket, and scanned clean
    if p_file is null or not exists (select 1 from public.files f
         where f.id = p_file and f.owner_id = p_me and f.bucket = 'class-files' and f.scan_status = 'clean') then
      perform public.forum_fail('invalid_file');
    end if;
  elsif p_kind = 'text' then
    if p_body is null or char_length(btrim(p_body)) not between 1 and 10000 then perform public.forum_fail('invalid_body'); end if;
  else
    perform public.forum_fail('invalid_kind');
  end if;
  return null;
end;
$$;
revoke all on function public.class_check_material(text, uuid, text, text, uuid) from public, anon, authenticated;

create function public.add_material(
  p_class uuid, p_title text, p_kind text, p_file uuid default null, p_url text default null,
  p_body text default null, p_topic text default null, p_publish boolean default false)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); c public.classes%rowtype; mid uuid; u text;
begin
  c := public.class_writable(p_class);
  p_title := btrim(coalesce(p_title, ''));
  if char_length(p_title) not between 1 and 200 then perform public.forum_fail('invalid_title'); end if;
  p_topic := nullif(btrim(coalesce(p_topic, '')), '');
  if p_topic is not null and char_length(p_topic) > 80 then perform public.forum_fail('invalid_topic'); end if;
  u := public.class_check_material(p_kind, p_file, p_url, p_body, me);
  insert into public.class_materials (class_id, author_id, title, kind, file_id, url, body, topic, is_published)
    values (p_class, me, p_title, p_kind,
            case when p_kind = 'file' then p_file end, case when p_kind = 'link' then u end,
            case when p_kind = 'text' then p_body end, p_topic, false)
    returning id into mid;
  if coalesce(p_publish, false) then perform public.publish_material(mid, true); end if;
  return mid;
end;
$$;

create function public.publish_material(p_id uuid, p_publish boolean default true)
returns void
language plpgsql security definer set search_path = ''
as $$
declare m public.class_materials%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into m from public.class_materials where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(m.class_id);
  -- a file may have been scanned after it was added: re-check before it goes to students
  if p_publish and m.kind = 'file' and not exists (select 1 from public.files f where f.id = m.file_id and f.scan_status = 'clean') then
    perform public.forum_fail('invalid_file');
  end if;
  update public.class_materials set is_published = coalesce(p_publish, true) where id = p_id;
  if coalesce(p_publish, true) and not m.is_published then
    perform public.class_notify_students(m.class_id, 'class_material', left(m.title, 200), null, '/classes/' || m.class_id);
  end if;
end;
$$;

create function public.delete_material(p_id uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare m public.class_materials%rowtype; c public.classes%rowtype;
begin
  perform public.forum_member();
  select * into m from public.class_materials where id = p_id and deleted_at is null;
  if not found then perform public.forum_fail('not_found'); end if;
  c := public.class_writable(m.class_id);
  update public.class_materials set deleted_at = now(), is_published = false where id = p_id;
end;
$$;

-- ------------------------------------------------------------------ reading
-- The caller's classes. join_code and join_enabled are returned to the class teacher only.
create function public.my_classes()
returns table (
  class_id uuid, course_code text, course_title text, section text, term text, status text,
  my_role text, teacher_name text, join_code text, join_enabled boolean, unread_count int)
language plpgsql stable security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  return query
  select c.id, co.code::text, co.title::text, c.section::text, c.term::text, c.status::text,
         m.role::text, t.full_name::text,
         case when m.role = 'teacher' then c.join_code::text end,
         case when m.role = 'teacher' then c.join_enabled end,
         (select count(*)::int from public.class_announcements a
           where a.class_id = c.id and a.deleted_at is null and a.author_id <> me and a.created_at > m.last_seen_at)
  from public.class_members m
  join public.classes c on c.id = m.class_id
  join public.courses co on co.id = c.course_id
  join public.users t on t.id = c.teacher_id
  where m.user_id = me and m.status = 'active'
  order by c.status, c.created_at desc;
end;
$$;

create function public.mark_class_seen(p_class uuid)
returns void
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member();
begin
  update public.class_members set last_seen_at = now() where class_id = p_class and user_id = me and status = 'active';
end;
$$;

-- Names of active members only: no email, no student id.
create function public.class_people(p_class uuid)
returns table (user_id uuid, full_name text, role text, joined_at timestamptz)
language plpgsql stable security definer set search_path = ''
as $$
begin
  perform public.forum_member();
  if not public.is_class_member(p_class) then perform public.forum_fail('not_allowed'); end if;
  return query select m.user_id, u.full_name::text, m.role::text, m.joined_at
    from public.class_members m join public.users u on u.id = m.user_id
    where m.class_id = p_class and m.status = 'active'
    order by (m.role = 'teacher') desc, (m.role = 'ta') desc, u.full_name;
end;
$$;

revoke all on function
  public.request_teacher_role(uuid, text), public.my_teacher_request(), public.pending_teacher_requests(),
  public.staff_review_teacher_request(uuid, text, text),
  public.create_class(uuid, text, text, uuid, text, text), public.reset_join_code(uuid),
  public.set_join_enabled(uuid, boolean), public.join_class(text), public.leave_class(uuid),
  public.remove_member(uuid, uuid), public.set_member_role(uuid, uuid, text), public.archive_class(uuid),
  public.post_announcement(uuid, text, text, boolean), public.edit_announcement(uuid, text, text, boolean),
  public.delete_announcement(uuid),
  public.add_material(uuid, text, text, uuid, text, text, text, boolean), public.publish_material(uuid, boolean),
  public.delete_material(uuid), public.my_classes(), public.mark_class_seen(uuid), public.class_people(uuid)
  from public, anon;
grant execute on function
  public.request_teacher_role(uuid, text), public.my_teacher_request(), public.pending_teacher_requests(),
  public.staff_review_teacher_request(uuid, text, text),
  public.create_class(uuid, text, text, uuid, text, text), public.reset_join_code(uuid),
  public.set_join_enabled(uuid, boolean), public.join_class(text), public.leave_class(uuid),
  public.remove_member(uuid, uuid), public.set_member_role(uuid, uuid, text), public.archive_class(uuid),
  public.post_announcement(uuid, text, text, boolean), public.edit_announcement(uuid, text, text, boolean),
  public.delete_announcement(uuid),
  public.add_material(uuid, text, text, uuid, text, text, text, boolean), public.publish_material(uuid, boolean),
  public.delete_material(uuid), public.my_classes(), public.mark_class_seen(uuid), public.class_people(uuid)
  to authenticated;

-- ------------------------------------------------------------------ files
-- After the app uploads to class-files/<own id>/..., it registers the object here. scan_status
-- starts as 'pending'; a material can only use the file once something sets it to 'clean'.
create function public.register_class_file(p_key text)
returns uuid
language plpgsql security definer set search_path = ''
as $$
declare me uuid := public.forum_member(); meta jsonb; mime text; size bigint; fid uuid;
begin
  if not public.has_role('teacher') and not exists (
       select 1 from public.class_members m where m.user_id = me and m.status = 'active' and m.role = 'ta') then
    perform public.forum_fail('not_allowed');
  end if;
  if p_key is null or split_part(p_key, '/', 1) <> me::text then perform public.forum_fail('invalid_file'); end if;
  select o.metadata into meta from storage.objects o where o.bucket_id = 'class-files' and o.name = p_key;
  if not found then perform public.forum_fail('invalid_file'); end if;
  mime := meta ->> 'mimetype'; size := (meta ->> 'size')::bigint;
  if size is null or size > 20971520 then perform public.forum_fail('invalid_file'); end if;
  insert into public.files (owner_id, bucket, storage_key, mime_type, size_bytes, scan_status)
    values (me, 'class-files', p_key, mime, size, 'pending') returning id into fid;
  return fid;
end;
$$;

-- The storage path of a material's file, only for someone who may see that material and only
-- when the file is clean. The app turns it into a short-lived signed link.
create function public.class_material_file_key(p_material uuid)
returns text
language plpgsql stable security definer set search_path = ''
as $$
declare k text;
begin
  perform public.forum_member();
  select f.storage_key into k
    from public.class_materials m join public.files f on f.id = m.file_id
   where m.id = p_material and m.deleted_at is null and f.scan_status = 'clean' and f.bucket = 'class-files'
     and (public.is_class_writer(m.class_id) or (m.is_published and public.is_class_member(m.class_id)));
  if k is null then perform public.forum_fail('not_found'); end if;
  return k;
end;
$$;
revoke all on function public.register_class_file(text), public.class_material_file_key(uuid) from public, anon;
grant execute on function public.register_class_file(text), public.class_material_file_key(uuid) to authenticated;
