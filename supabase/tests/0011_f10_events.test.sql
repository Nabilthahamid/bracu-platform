begin;
select no_plan();
-- Seed users: a..01 student.one (s1), a..02 student.two (s2), a..03 alumna.one, a..04 staff.one.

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

-- a quick event: title, capacity
create function pg_temp.ev(t text, cap int default null) returns uuid language sql as $f$
  select public.staff_create_event(t, 'A fake description', now() + interval '2 days', now() + interval '2 days 2 hours',
    'Fake Hall', 'Dhaka', 'https://example.test/join', cap)
$f$;

-- ================================================================ signed out
select pg_temp.as_anon();
select throws_ok($$ select * from public.list_events() $$, '42501', null, 'anon cannot call list_events');
select throws_ok($$ select * from public.list_announcements() $$, '42501', null, 'anon cannot call list_announcements');
reset role;

-- ================================================================ creating events
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select pg_temp.ev('Career night') $$, '42501', 'not_allowed', 'a student cannot create an event');
select throws_ok($$ insert into public.events (organizer_id, title, starts_at, ends_at) values (auth.uid(), 'Direct insert', now(), now() + interval '1 hour') $$,
  '42501', null, 'the events table cannot be written directly');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select public.staff_create_event('abc', null, now() + interval '1 day', now() + interval '2 days', null, null, null, null) $$,
  '22023', 'invalid_title', 'a too-short title is refused');
select throws_ok($$ select public.staff_create_event('Career night', null, now() + interval '2 days', now() + interval '1 day', null, null, null, null) $$,
  '22023', 'invalid_time', 'an end before the start is refused');
select throws_ok($$ select public.staff_create_event('Career night', null, now() - interval '1 day', now() + interval '1 day', null, null, null, null) $$,
  '22023', 'invalid_time', 'a start in the past is refused');
select throws_ok($$ select public.staff_create_event('Career night', null, now() + interval '1 day', now() + interval '2 days', null, null, 'javascript:alert(1)', null) $$,
  '22023', 'invalid_link', 'an unsafe link is refused');
select throws_ok($$ select public.staff_create_event('Career night', null, now() + interval '1 day', now() + interval '2 days', null, null, null, 0) $$,
  '22023', 'invalid_capacity', 'capacity 0 is refused');
insert into ids select 'open', pg_temp.ev('Open career night');
insert into ids select 'small', pg_temp.ev('Small workshop', 1);
select ok(pg_temp.id('open') is not null, 'staff create an event');
select is((select count(*)::int from public.audit_logs where action = 'event_create'), 2, 'each creation is in the audit log');
reset role;

-- ================================================================ listing, link privacy, RSVP
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.list_events()), 2, 'a member lists upcoming events');
select is((select online_url from public.list_events() where id = pg_temp.id('open')), null, 'the online link is hidden before RSVP');
select lives_ok($$ select public.rsvp_event(pg_temp.id('open')) $$, 'a member can RSVP');
select is((select online_url from public.list_events() where id = pg_temp.id('open')), 'https://example.test/join', 'and then sees the online link');
select is((select am_going from public.list_events() where id = pg_temp.id('open')), true, 'am_going is true');
select throws_ok($$ select public.rsvp_event(pg_temp.id('open')) $$, '22023', 'duplicate', 'a second RSVP is refused');
select lives_ok($$ select public.rsvp_event(pg_temp.id('small')) $$, 'the last seat can be taken');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.rsvp_event(pg_temp.id('small')) $$, '22023', 'limit_reached', 'a full event refuses the next person');
select is((select going from public.list_events() where id = pg_temp.id('small')), 1, 'the going count is shown');
select throws_ok($$ select public.cancel_rsvp(pg_temp.id('small')) $$, 'P0002', 'not_found', 'cancelling a seat you do not hold is refused');
select is((select count(*)::int from public.event_registrations), 0, 'a student cannot read registrations directly');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.cancel_rsvp(pg_temp.id('small')) $$, 'cancel my own seat');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select lives_ok($$ select public.rsvp_event(pg_temp.id('small')) $$, 'the freed seat can be taken');
reset role;

-- ================================================================ updating and cancelling
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.staff_cancel_event(pg_temp.id('open')) $$, '42501', 'not_allowed', 'a student cannot cancel an event');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select public.staff_update_event(pg_temp.id('small'), 'Small workshop', null, now() + interval '2 days', now() + interval '3 days', null, null, null, 0) $$,
  '22023', 'invalid_capacity', 'capacity cannot go below the number going');
select lives_ok($$ select public.staff_update_event(pg_temp.id('open'), 'Open career night v2', 'New text', now() + interval '2 days', now() + interval '3 days', 'Hall B', 'Dhaka', null, 50) $$,
  'staff update an event');
select lives_ok($$ select public.staff_cancel_event(pg_temp.id('open')) $$, 'staff cancel an event');
select throws_ok($$ select public.staff_cancel_event(pg_temp.id('open')) $$, 'P0002', 'not_found', 'a cancelled event cannot be cancelled again');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'event_cancelled'), 1,
  'the person who was going is notified of the cancellation');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.rsvp_event(pg_temp.id('open')) $$, 'P0002', 'not_found', 'nobody can RSVP to a cancelled event');
reset role;

-- ================================================================ announcements
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.staff_post_announcement('Hello everyone', 'Body') $$, '42501', 'not_allowed', 'a student cannot post an announcement');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select public.staff_post_announcement('Hi', 'Body') $$, '22023', 'invalid_title', 'a too-short title is refused');
select throws_ok($$ select public.staff_post_announcement('Hello everyone', '   ') $$, '22023', 'invalid_body', 'an empty body is refused');
insert into ids select 'ann', public.staff_post_announcement('Orientation on Sunday', 'Please come to the main hall at ten.');
reset role;
select ok((select count(*) from public.notifications where type = 'announcement') >= 4, 'every active member is notified');
insert into public.announcements (author_id, title, body, expires_at)
  values ('a0000000-0000-0000-0000-000000000004', 'Old news', 'expired', now() - interval '1 day');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.list_announcements()), 1, 'a member sees only current announcements');
select throws_ok($$ select public.staff_delete_announcement(pg_temp.id('ann')) $$, '42501', 'not_allowed', 'a student cannot delete one');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.staff_delete_announcement(pg_temp.id('ann')) $$, 'staff delete an announcement');
reset role;

-- ================================================================ impact summary
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.impact_summary() $$, '42501', 'not_allowed', 'a student cannot read the impact summary');
reset role;
insert into public.placements (user_id, source, role_title, is_verified) values
  ('a0000000-0000-0000-0000-000000000001', 'referral', 'Verified role', true),
  ('a0000000-0000-0000-0000-000000000002', 'self_reported', 'Unverified role', false);
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((public.impact_summary() ->> 'verified_placements')::int, 1, 'only verified placements are counted');
select ok(public.impact_summary(7) ? 'referrals_by_status', 'the summary has the referral breakdown');
select ok(not (public.impact_summary()::text ~* 'email|full_name'), 'the summary holds no personal data');
reset role;

select * from finish();
rollback;
