begin;
select no_plan();
-- Seed users: s1 = a..01 student.one, s2 = a..02 student.two, alumna = a..03, staff = a..04.

create or replace function pg_temp.as_user(uid text) returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  set local role authenticated;
end $f$;
create or replace function pg_temp.as_anon() returns void language plpgsql as $f$
begin
  perform set_config('request.jwt.claims', '{"role":"anon"}', true);
  set local role anon;
end $f$;
create temp table ids (k text primary key, v uuid);
grant all on ids to public;
create function pg_temp.id(k text) returns uuid language sql stable as $f$ select v from ids where k = $1 $f$;

-- fixtures: the alumna offers meetings
insert into public.alumni_open_to (user_id, office_hours, topics) values ('a0000000-0000-0000-0000-000000000003', false, array['careers'])
  on conflict (user_id) do update set office_hours = false;

-- ================================================================ signed out and candidates
select pg_temp.as_anon();
select throws_ok($$ select * from public.my_meetings() $$, '42501', null, 'anon cannot call my_meetings');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.meeting_candidates()), 0, 'nobody is a candidate until they switch meetings on');
reset role;
update public.alumni_open_to set office_hours = true where user_id = 'a0000000-0000-0000-0000-000000000003';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.meeting_candidates()), 1, 'the alumna who offers meetings is a candidate');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select * from public.meeting_candidates() $$, '42501', 'not_allowed', 'a non-student cannot ask for meetings');
reset role;

-- ================================================================ requesting
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.request_meeting('a0000000-0000-0000-0000-000000000003', 'party', 'Career advice please', null) $$,
  '22023', 'invalid_kind', 'an unknown kind is refused');
select throws_ok($$ select public.request_meeting('a0000000-0000-0000-0000-000000000003', 'office_hour', 'abc', null) $$,
  '22023', 'invalid_topic', 'a too-short topic is refused');
select throws_ok($$ select public.request_meeting('a0000000-0000-0000-0000-000000000004', 'office_hour', 'Career advice please', null) $$,
  '22023', 'invalid_candidate', 'someone who does not offer meetings cannot be asked');
select throws_ok($$ select public.request_meeting('a0000000-0000-0000-0000-000000000001', 'office_hour', 'Career advice please', null) $$,
  '22023', 'invalid_candidate', 'you cannot ask yourself');
select throws_ok(format($$ select public.request_meeting('a0000000-0000-0000-0000-000000000003', 'office_hour', 'Career advice please', null,
  '[{"starts_at":"%s","duration_min":30}]'::jsonb) $$, (now() - interval '1 day')::text), '22023', 'invalid_time', 'an offered time in the past is refused');
insert into ids select 'm1', public.request_meeting('a0000000-0000-0000-0000-000000000003', 'mock_interview', 'Mock interview for backend roles', 'Hello!',
  jsonb_build_array(jsonb_build_object('starts_at', now() + interval '2 days', 'duration_min', 45, 'note', 'Google Meet')));
select ok(pg_temp.id('m1') is not null, 'a student can request a meeting with a time offer');
select throws_ok($$ select public.request_meeting('a0000000-0000-0000-0000-000000000003', 'office_hour', 'Another question here', null) $$,
  '22023', 'duplicate', 'a second open request to the same person is refused');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000003' and type = 'meeting_request'), 1,
  'the alumna is notified of the request');

-- ================================================================ privacy and direct writes
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.my_meetings()), 0, 'another student sees none of it');
select is((select count(*)::int from public.meeting_requests), 0, 'and cannot read the table either');
select throws_ok($$ insert into public.meeting_requests (student_id, alumni_id, kind, topic) values (auth.uid(), 'a0000000-0000-0000-0000-000000000003', 'other', 'Direct insert') $$,
  '42501', null, 'the table cannot be written directly');
select throws_ok($$ select public.propose_time(pg_temp.id('m1'), now() + interval '3 days', 30) $$, 'P0002', 'not_found', 'an outsider cannot offer a time');
reset role;

-- ================================================================ offers and accepting
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.my_meetings()), 1, 'the alumna sees the request');
select is((select jsonb_array_length(offers) from public.my_meetings()), 1, 'with the student''s offered time');
select throws_ok($$ select public.propose_time(pg_temp.id('m1'), now() + interval '5 minutes', 30) $$, '22023', 'invalid_time', 'a time less than 15 minutes away is refused');
select throws_ok($$ select public.propose_time(pg_temp.id('m1'), now() + interval '61 days', 30) $$, '22023', 'invalid_time', 'a time more than 60 days away is refused');
select throws_ok($$ select public.propose_time(pg_temp.id('m1'), now() + interval '3 days', 10) $$, '22023', 'invalid_duration', 'a 10-minute meeting is refused');
select throws_ok(format($$ select public.propose_time(%L, now() + interval '3 days', 30, %L) $$, pg_temp.id('m1'), repeat('x', 301)), '22023', 'invalid_note', 'a long note is refused');
insert into ids select 'o_alumna', public.propose_time(pg_temp.id('m1'), now() + interval '3 days', 30, 'Zoom link will follow');
select ok(true, 'the alumna offers another time');
select throws_ok($$ select public.accept_offer(pg_temp.id('o_alumna')) $$, 'P0002', 'not_found', 'you cannot accept your own offer');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'meeting_offer'), 1,
  'the student is notified of the new offer');

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.accept_offer(pg_temp.id('o_alumna')) $$, 'the student accepts the alumna''s offer');
select is((select status from public.my_meetings()), 'scheduled', 'the meeting is scheduled');
select is((select duration_min::int from public.my_meetings()), 30, 'with the accepted duration');
select is((select count(*)::int from public.my_meetings() m, jsonb_array_elements(m.offers) o where o ->> 'status' = 'declined'), 1,
  'the other pending offer was closed');
select throws_ok($$ select public.accept_offer(pg_temp.id('o_alumna')) $$, '22023', 'invalid_transition', 'an accepted offer cannot be accepted again');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000003' and type = 'meeting_scheduled'), 1,
  'the alumna is told it is scheduled');

-- overlap: another student asks for the same hour
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
insert into ids select 'm2', public.request_meeting('a0000000-0000-0000-0000-000000000003', 'office_hour', 'Question about internships', null);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'o_overlap', public.propose_time(pg_temp.id('m2'), (select scheduled_at + interval '10 minutes' from public.meeting_requests where id = pg_temp.id('m1')), 30);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.accept_offer(pg_temp.id('o_overlap')) $$, '22023', 'invalid_overlap', 'a time that overlaps a scheduled meeting is refused');
select lives_ok($$ select public.decline_offer(pg_temp.id('o_overlap')) $$, 'an offer can be declined by the other person');
select throws_ok($$ select public.withdraw_offer(pg_temp.id('o_overlap')) $$, 'P0002', 'not_found', 'only the proposer can withdraw');
reset role;

-- limits: three pending offers per person per meeting
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.propose_time(pg_temp.id('m2'), now() + interval '4 days', 30) $$, 'offer 1 of 3');
select lives_ok($$ select public.propose_time(pg_temp.id('m2'), now() + interval '5 days', 30) $$, 'offer 2 of 3');
select lives_ok($$ select public.propose_time(pg_temp.id('m2'), now() + interval '6 days', 30) $$, 'offer 3 of 3');
select throws_ok($$ select public.propose_time(pg_temp.id('m2'), now() + interval '7 days', 30) $$, '22023', 'limit_reached', 'a fourth pending offer is refused');
reset role;

-- ================================================================ declining, cancelling, completing
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.decline_meeting(pg_temp.id('m2')) $$, 'P0002', 'not_found', 'the student cannot decline their own request');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.decline_meeting(pg_temp.id('m1')) $$, '22023', 'invalid_transition', 'a scheduled meeting cannot be declined, only cancelled');
select lives_ok($$ select public.decline_meeting(pg_temp.id('m2')) $$, 'the alumna declines a request');
select throws_ok($$ select public.cancel_meeting(pg_temp.id('m2')) $$, '22023', 'invalid_transition', 'a declined request cannot be cancelled');
select throws_ok($$ select public.complete_meeting(pg_temp.id('m1')) $$, '22023', 'invalid_transition', 'a meeting that has not happened cannot be completed');
reset role;
select is((select count(*)::int from public.meeting_offers where meeting_id = pg_temp.id('m2') and status = 'pending'), 0, 'declining closes the open offers');

-- ================================================================ the one-hour reminder
-- move the scheduled meeting to 30 minutes from now (as the superuser: a test shortcut)
update public.meeting_requests set scheduled_at = now() + interval '30 minutes' where id = pg_temp.id('m1');
select is(public.send_meeting_reminders(), 1, 'the job reminds a meeting that starts within the hour');
select is((select count(*)::int from public.notifications where type = 'meeting_reminder'), 2, 'both people get an in-app reminder');
select is((select count(*)::int from public.outbound_messages where template_key = 'meeting_reminder' and channel = 'email'), 2, 'and both get a queued email');
select is(public.send_meeting_reminders(), 0, 'running it again sends nothing: nobody is reminded twice');

-- a meeting 3 hours away is not reminded yet
update public.meeting_requests set scheduled_at = now() + interval '3 hours', reminder_sent_at = null where id = pg_temp.id('m1');
select is(public.send_meeting_reminders(), 0, 'a meeting more than an hour away is left alone');

-- rescheduling clears the mark: counter-offer, accept, and it can be reminded again
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
insert into ids select 'o_move', public.propose_time(pg_temp.id('m1'), now() + interval '2 days', 30);
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.accept_offer(pg_temp.id('o_move')) $$, 'a scheduled meeting can be moved by offer and accept');
reset role;
select is((select reminder_sent_at is null from public.meeting_requests where id = pg_temp.id('m1')), true, 'the reminder mark is cleared');

-- opt out of email: the in-app reminder still goes
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is(public.get_reminder_email(), true, 'email reminders are on by default');
select lives_ok($$ select public.set_reminder_email(false) $$, 'a person can switch email reminders off');
select is(public.get_reminder_email(), false, 'and it sticks');
reset role;
update public.meeting_requests set scheduled_at = now() + interval '20 minutes' where id = pg_temp.id('m1');
delete from public.outbound_messages;
delete from public.notifications where type = 'meeting_reminder';
select is(public.send_meeting_reminders(), 1, 'reminded again after the move');
select is((select count(*)::int from public.outbound_messages where user_id = 'a0000000-0000-0000-0000-000000000001'), 0, 'no email for the person who opted out');
select is((select count(*)::int from public.outbound_messages where user_id = 'a0000000-0000-0000-0000-000000000003'), 1, 'the other person still gets one');
select is((select count(*)::int from public.notifications where type = 'meeting_reminder'), 2, 'both still get the in-app reminder');

-- ================================================================ the mail worker's queue
select is((select count(*)::int from public.claim_outbound_emails(10)), 1, 'the worker claims the queued email');
select is((select count(*)::int from public.claim_outbound_emails(10)), 0, 'and nobody else can claim it');
select lives_ok($$ select public.mark_outbound((select id from public.outbound_messages limit 1), false, 'smtp down') $$, 'a failed send is recorded');
select is((select status from public.outbound_messages limit 1), 'queued', 'and goes back in the queue for a retry');
select lives_ok($$ select public.claim_outbound_emails(10) $$, 'claimed again');
select lives_ok($$ select public.mark_outbound((select id from public.outbound_messages limit 1), true) $$, 'a good send is recorded');
select is((select status from public.outbound_messages limit 1), 'sent', 'as sent');
select ok(not has_function_privilege('authenticated', 'public.claim_outbound_emails(int)', 'execute'), 'members cannot call the mail queue functions');
select ok(not has_function_privilege('authenticated', 'public.send_meeting_reminders()', 'execute'), 'members cannot run the reminder job');
select ok(exists (select 1 from cron.job where jobname = 'meeting-reminders' and schedule = '* * * * *' and active), 'the reminder job is scheduled every minute');

select * from finish();
rollback;
