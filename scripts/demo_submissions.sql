-- LOCAL DEMO ONLY (fake data). For every class that has a teacher, adds 3 published text assignments and
-- fake student submissions, so a teacher can try grading and publishing grades (and then see the Gradebook).
--   Demo assignment 1: due 2 days ago, 7 of the students handed in (one of them late)
--   Demo assignment 2: due in 5 days, 4 students handed in
--   Demo assignment 3: due in 10 days, nobody has handed in yet
-- Nothing is graded: grading and publishing is the teacher's part. Run after scripts/demo_students.sql:
--   docker exec -i supabase_db_bracu-platform psql -U postgres -d postgres < scripts/demo_submissions.sql
-- Safe to repeat: a class that already has "Demo assignment" rows is skipped.
do $$
declare
  c record; n int; aid uuid; s record; k int; due timestamptz; handed int;
begin
  for c in
    select cl.id as class_id, m.user_id as teacher_id
    from public.classes cl
    join public.class_members m on m.class_id = cl.id and m.role = 'teacher' and m.status = 'active'
    where not exists (select 1 from public.assignments a where a.class_id = cl.id and a.title like 'Demo assignment %')
  loop
    for n in 1..3 loop
      due := case n when 1 then now() - interval '2 days' when 2 then now() + interval '5 days' else now() + interval '10 days' end;
      handed := case n when 1 then 7 when 2 then 4 else 0 end;
      insert into public.assignments (class_id, author_id, title, instructions, due_at, max_points, allow_late,
                                      late_penalty_percent, allow_resubmit, kind, status, published_at)
      values (c.class_id, c.teacher_id, 'Demo assignment ' || n,
              'Write a short answer (a few sentences). This is fake demo data.',
              due, 10, true, 10, false, 'text', 'published', now() - interval '7 days')
      returning id into aid;
      k := 0;
      for s in
        select user_id from public.class_members
        where class_id = c.class_id and role = 'student' and status = 'active' order by user_id
      loop
        k := k + 1;
        exit when k > handed;
        insert into public.submissions (assignment_id, student_id, body, status, submitted_at)
        values (aid, s.user_id,
                'Fake answer ' || k || ' for demo assignment ' || n || ': I read the chapter and my main point is that data should be validated at the boundary.',
                case when n = 1 and k = 7 then 'late' else 'submitted' end,
                case when n = 1 and k = 7 then due + interval '3 hours' else least(due - interval '1 hour', now() - interval '1 hour') end);
      end loop;
    end loop;
  end loop;
end $$;
