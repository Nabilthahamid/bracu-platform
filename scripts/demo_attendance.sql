-- LOCAL DEMO ONLY (fake data). Gives every class that has a teacher 5 finished attendance sessions
-- ("Demo week 1" to "Demo week 5", one per week in the past) with a mix of present, late, excused and
-- absent marks for its students, so the Attendance and Progress screens have something to show.
-- Run after scripts/demo_students.sql:
--   docker exec -i supabase_db_bracu-platform psql -U postgres -d postgres < scripts/demo_attendance.sql
-- Safe to repeat: a class that already has "Demo week" sessions is skipped.
do $$
declare
  c record; w int; sid uuid; s record; k int; st text;
begin
  for c in
    select cl.id as class_id, m.user_id as teacher_id
    from public.classes cl
    join public.class_members m on m.class_id = cl.id and m.role = 'teacher' and m.status = 'active'
    where not exists (select 1 from public.attendance_sessions a where a.class_id = cl.id and a.title like 'Demo week %')
  loop
    for w in 1..5 loop
      insert into public.attendance_sessions (class_id, opened_by, title, code, opened_at, closes_at, closed_at)
      values (c.class_id, c.teacher_id, 'Demo week ' || w,
              upper(substr(md5(random()::text), 1, 5)),
              now() - ((6 - w) * interval '7 days'),
              now() - ((6 - w) * interval '7 days') + interval '15 minutes',
              now() - ((6 - w) * interval '7 days') + interval '15 minutes')
      returning id into sid;
      k := 0;
      for s in
        select user_id from public.class_members
        where class_id = c.class_id and role = 'student' and status = 'active' order by user_id
      loop
        k := k + 1;
        st := case (k + w * 3) % 8
                when 0 then 'absent' when 1 then 'late' when 2 then 'excused'
                when 3 then 'absent' else 'present' end;
        insert into public.attendance_marks (session_id, student_id, status, marked_by, marked_at)
        values (sid, s.user_id, st, case when st in ('excused', 'absent') then c.teacher_id end,
                (select opened_at from public.attendance_sessions where id = sid) + interval '3 minutes');
      end loop;
    end loop;
  end loop;
end $$;
