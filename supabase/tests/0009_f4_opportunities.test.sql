begin;
select no_plan();
-- Seed users: a..01 student.one (s1), a..02 student.two (s2), a..03 alumna.one (alumna), a..04 staff.one (staff).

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

-- a quick post: title, organization, description, link, email, has_referral
create or replace function pg_temp.mk(t text, org text, d text, url text default 'https://example.test/apply',
                                      mail text default null, ref boolean default false) returns uuid
language sql as $f$
  select public.create_opportunity('job', t, org, d, array['Python']::text[], null, null, 'Dhaka', false,
                                   now() + interval '30 days', url, mail, ref)
$f$;

create temp table ids (k text primary key, v uuid);
grant all on ids to public;
create function pg_temp.id(k text) returns uuid language sql stable as $f$ select v from ids where k = $1 $f$;

-- ---------------------------------------------------------------- fixtures (as the superuser)
insert into public.companies (id, name) values ('c1000000-0000-0000-0000-000000000001', 'Fake Tech Ltd');
insert into public.work_entries (user_id, company_id, title, is_current)
  values ('a0000000-0000-0000-0000-000000000003', 'c1000000-0000-0000-0000-000000000001', 'Engineer', true);
insert into public.alumni_open_to (user_id, referrals) values ('a0000000-0000-0000-0000-000000000003', true)
  on conflict (user_id) do update set referrals = true;

-- ================================================================ posting setting
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is(public.get_opportunity_posting(), 'verified_users', 'default: any active member may post');
select is(public.opp_can_post(), true, 'a student can post by default');
select throws_ok($$ select public.staff_set_opportunity_posting('staff_only') $$, '42501', 'not_allowed',
  'a student cannot change the posting setting');
select throws_ok($$ update public.app_settings set value = '"staff_only"' $$, '42501', null,
  'the settings table cannot be written directly');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select public.staff_set_opportunity_posting('everyone') $$, '22023', 'invalid_value',
  'an unknown setting value is refused');
select lives_ok($$ select public.staff_set_opportunity_posting('alumni_and_staff') $$, 'staff change the setting');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select pg_temp.mk('Junior developer role', 'Fake Tech Ltd', 'We are hiring a junior developer for internal tools.') $$,
  '42501', 'not_allowed', 'alumni_and_staff: a student cannot post');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select pg_temp.mk('Backend developer', 'Fake Tech Ltd', 'We are hiring a backend developer to work on internal tools.') $$,
  'alumni_and_staff: an alumna can post');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.staff_set_opportunity_posting('staff_only') $$, 'staff_only is accepted');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select pg_temp.mk('Another developer post', 'Fake Tech Ltd', 'We are hiring another developer for internal tools.') $$,
  '42501', 'not_allowed', 'staff_only: an alumna cannot post');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select pg_temp.mk('Office assistant', 'OCSAR Fake Office', 'A part time office assistant for the placement office.') $$,
  'staff_only: staff can post');
select lives_ok($$ select public.staff_set_opportunity_posting('verified_users') $$, 'setting back to verified_users');
reset role;
-- the staff test post and the alumna post above are not used again
delete from public.opportunities;

-- ================================================================ link validation (pure function)
select is(public.opp_valid_url('https://example.test/jobs?id=1'), true, 'a normal https link passes');
select is(public.opp_valid_url('javascript:alert(1)'), false, 'javascript: is refused');
select is(public.opp_valid_url('data:text/html,hi'), false, 'data: is refused');
select is(public.opp_valid_url('http://example.test/jobs'), false, 'http:// is refused');
select is(public.opp_valid_url('https://192.168.0.1/apply'), false, 'an IP address host is refused');
select is(public.opp_valid_url('https://user@example.test/'), false, 'user info in the link is refused');
select is(public.opp_valid_url('https://bit.ly/abc'), false, 'bit.ly is refused');
select is(public.opp_valid_url('https://tinyurl.com/abc'), false, 'tinyurl.com is refused');
select is(public.opp_valid_url('https://t.co/abc'), false, 't.co is refused');
select is(public.opp_valid_url('https://goo.gl/abc'), false, 'goo.gl is refused');
select is(public.opp_valid_url('https://cutt.ly/abc'), false, 'cutt.ly is refused');
select is(public.opp_valid_url('https://is.gd/abc'), false, 'is.gd is refused');
select is(public.opp_valid_url('https://' || repeat('a', 500) || '.test/'), false, 'a link over 500 characters is refused');
select is(public.opp_valid_email('hr@example.test'), true, 'a normal email passes');
select is(public.opp_valid_email('not an email'), false, 'a bad email is refused');

-- ================================================================ create, review, visibility
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'o1', pg_temp.mk('Backend developer', 'Fake Tech Ltd',
  'We are hiring a backend developer to work with Python and SQL on internal tools.', 'https://example.test/apply',
  'hr@fake-tech.test', true);
insert into ids select 'o3', pg_temp.mk('Data analyst', 'Fake Tech Ltd',
  'We are hiring a data analyst for our reporting team in Dhaka.', 'https://example.test/analyst');
insert into ids select 'o7', pg_temp.mk('Cloud engineer', 'Fake Tech Ltd',
  'We are hiring a cloud engineer for our platform team in Dhaka.', 'https://example.test/cloud', null, true);
insert into ids select 'o8', pg_temp.mk('QA engineer', 'Fake Tech Ltd',
  'We are hiring a QA engineer for our product team in Dhaka.', 'https://example.test/qa', null, true);
select is((select count(*)::int from public.my_opportunities() where status = 'pending'), 4, 'new posts start as pending');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.opportunities_public), 0, 'pending posts are invisible to other members');
select is((select count(*)::int from public.opportunities), 0, 'a member reads no row of the base table');
select throws_ok($$ select scam_score from public.opportunities_public $$, '42703', null, 'the view has no scam_score column');
select throws_ok($$ select public.staff_review_opportunity(pg_temp.id('o1'), 'approve') $$, '42501', 'not_allowed',
  'a student cannot approve');
select throws_ok($$ select * from public.staff_opportunity_queue() $$, '42501', 'not_allowed', 'a student cannot open the queue');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.staff_opportunity_queue()), 4, 'staff see the four pending posts');
select throws_ok($$ select public.staff_review_opportunity(pg_temp.id('o1'), 'reject') $$, '22023', 'invalid_reason',
  'reject needs a reason');
select throws_ok($$ select public.staff_review_opportunity(pg_temp.id('o1'), 'delete') $$, '22023', 'invalid_action',
  'an unknown action is refused');
select lives_ok($$ select public.staff_review_opportunity(pg_temp.id('o1'), 'approve') $$, 'staff approve o1');
select lives_ok($$ select public.staff_review_opportunity(pg_temp.id('o3'), 'approve') $$, 'staff approve o3');
select lives_ok($$ select public.staff_review_opportunity(pg_temp.id('o7'), 'approve') $$, 'staff approve o7');
select lives_ok($$ select public.staff_review_opportunity(pg_temp.id('o8'), 'approve') $$, 'staff approve o8');
reset role;

select is((select count(*)::int from public.audit_logs where action = 'opportunity_approve'), 4, 'each decision is written to audit_logs');
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000003'
            and type = 'opportunity_approved'), 4, 'the poster is notified of each approval');
select is((select count(*)::int from public.notifications where body ~* 'https?://|user-files|\+?880'), 0,
  'no notification holds a link, a file path or a phone number');

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.opportunities_public), 4, 'approved posts are visible to a member');
select is((select apply_email from public.opportunities_public where id = pg_temp.id('o1')), 'hr@fake-tech.test',
  'an active member sees apply_email');
reset role;
update public.users set status = 'pending' where id = 'a0000000-0000-0000-0000-000000000002';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.opportunities_public), 0, 'an account that is not active sees nothing, no apply_email');
reset role;
update public.users set status = 'active' where id = 'a0000000-0000-0000-0000-000000000002';
select pg_temp.as_anon();
select throws_ok($$ select * from public.opportunities_public $$, '42501', null, 'signed out: the view is closed');
select throws_ok($$ select * from public.search_opportunities() $$, '42501', null, 'signed out: search is closed');
reset role;

-- search and filters
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.search_opportunities('develop')), 1, 'prefix search finds the backend developer post');
select is((select count(*)::int from public.search_opportunities(null, 'internship')), 0, 'type filter');
select is((select count(*)::int from public.search_opportunities(null, null, null, null, true)), 3, 'has_referral filter');
select is((select count(*)::int from public.search_opportunities(null, null, null, 'dhaka')), 4, 'location filter');
reset role;

-- rejection and the poster's own view
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
insert into ids select 'o2', pg_temp.mk('Marketing intern', 'Fake Media', 'A marketing internship for students in their final year.');
select is((select status from public.my_opportunities() where id = pg_temp.id('o2')), 'pending', 'a student can post and sees it as pending');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.staff_review_opportunity(pg_temp.id('o2'), 'reject', 'Please add a real company name') $$, 'staff reject with a reason');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select reject_reason from public.my_opportunities() where id = pg_temp.id('o2')), 'Please add a real company name',
  'the poster sees the reason');
reset role;
select is((select body from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'opportunity_rejected'),
  'Marketing intern: Please add a real company name', 'the rejection notice carries the reason');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.my_opportunities()), 0, 'another member does not see it in their own list');
reset role;

-- editing an approved post sends it back to review; a small change does not
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.update_opportunity(pg_temp.id('o3'), 'job', 'Data analyst', 'Fake Tech Ltd',
  'We are hiring a data analyst for our reporting team in Dhaka.', array['SQL'], null, null, 'Chittagong', false,
  now() + interval '30 days', 'https://example.test/analyst', null, false) $$, 'a location-only edit is accepted');
select is((select status from public.my_opportunities() where id = pg_temp.id('o3')), 'approved', 'a location-only edit keeps the post approved');
select lives_ok($$ select public.update_opportunity(pg_temp.id('o3'), 'job', 'Senior data analyst', 'Fake Tech Ltd',
  'We are hiring a data analyst for our reporting team in Dhaka.', array['SQL'], null, null, 'Chittagong', false,
  now() + interval '30 days', 'https://example.test/analyst', null, false) $$, 'a title edit is accepted');
select is((select status from public.my_opportunities() where id = pg_temp.id('o3')), 'pending', 'a title edit sends it back to pending');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.opportunities_public where id = pg_temp.id('o3')), 0, 'the edited post leaves the view');
select throws_ok($$ select public.update_opportunity(pg_temp.id('o1'), 'job', 'Hijacked title here', 'Fake Tech Ltd',
  'We are hiring a data analyst for our reporting team in Dhaka.', null, null, null, null, null,
  now() + interval '30 days', 'https://example.test/x', null, false) $$, 'P0002', 'not_found', 'only the poster can edit');
reset role;

-- closing, expiring
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.close_opportunity(pg_temp.id('o8')) $$, '42501', 'not_allowed', 'a stranger cannot close a post');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.close_opportunity(pg_temp.id('o8')) $$, 'the poster closes their post');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.opportunities_public where id = pg_temp.id('o8')), 0, 'a closed post leaves the view');
reset role;
insert into public.opportunities (id, type, title, organization, posted_by, description, deadline_at, apply_url, moderation)
  values ('0e000000-0000-0000-0000-000000000009', 'job', 'Expired post', 'Fake Tech Ltd', 'a0000000-0000-0000-0000-000000000003',
          'A post whose deadline has passed already.', now() - interval '1 day', 'https://example.test/old', 'approved');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.opportunities_public where id = '0e000000-0000-0000-0000-000000000009'), 0,
  'a post past its deadline is invisible');
reset role;

-- reports: three different people flag an approved post
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.report_content('opportunity', pg_temp.id('o1'), 'scam') $$, '42501', 'not_allowed',
  'a poster cannot report their own post');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.report_content('opportunity', pg_temp.id('o1'), 'scam', 'asks for money') $$, 'first report');
select throws_ok($$ select public.report_content('opportunity', pg_temp.id('o1'), 'spam') $$, '22023', 'invalid_already_reported',
  'the same person cannot report twice');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select lives_ok($$ select public.report_content('opportunity', pg_temp.id('o1'), 'scam') $$, 'second report');
select is((select count(*)::int from public.opportunities_public where id = pg_temp.id('o1')), 1, 'two reports do not hide the post');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.report_content('opportunity', pg_temp.id('o1'), 'wrong_info') $$, 'third report');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.opportunities_public where id = pg_temp.id('o1')), 0, 'three different reporters flag the post and it leaves the view');
reset role;
select is((select moderation::text from public.opportunities where id = pg_temp.id('o1')), 'flagged', 'its status is flagged');

-- ================================================================ no direct client writes
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ insert into public.opportunities (type, title, posted_by, apply_url) values ('job', 'x', 'a0000000-0000-0000-0000-000000000001', 'https://example.test') $$,
  '42501', null, 'a client cannot insert into opportunities');
select throws_ok($$ update public.opportunities set moderation = 'approved' $$, '42501', null, 'a client cannot set moderation');
select throws_ok($$ update public.opportunities set scam_score = 0 $$, '42501', null, 'a client cannot set scam_score');
select throws_ok($$ insert into public.referral_requests (opportunity_id, student_id, alumni_id) values (gen_random_uuid(), 'a0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000003') $$,
  '42501', null, 'a client cannot insert a referral request');
select throws_ok($$ update public.referral_requests set status = 'outcome_offer' $$, '42501', null, 'a client cannot set a referral status');
select throws_ok($$ insert into public.placements (user_id, is_verified) values ('a0000000-0000-0000-0000-000000000001', true) $$,
  '42501', null, 'a client cannot insert a placement');
select is((select count(*)::int from public.scam_checks), 0, 'a member reads no scam check');
select throws_ok($$ insert into public.scam_patterns (signal, pattern) values ('pressure', 'now') $$, '42501', null,
  'a student cannot add scam keywords');
reset role;

-- ================================================================ scam rules: six fake posts
insert into public.opportunities (id, type, title, organization, posted_by, description, apply_url, apply_email, moderation) values
  ('0e000000-0000-0000-0000-000000000011', 'job', 'Junior backend developer', 'Fake Tech Ltd', 'a0000000-0000-0000-0000-000000000001',
   'We are hiring a junior backend developer to work with Python and SQL on internal tools. Email your CV to the address below.',
   null, 'hr@fake-tech.test', 'pending'),
  ('0e000000-0000-0000-0000-000000000012', 'internship', 'Research assistant internship', 'Fake Startup', 'a0000000-0000-0000-0000-000000000001',
   'A three month internship supporting a small research team. Apply through our careers page by the end of the month.',
   'https://example.test/careers', null, 'pending'),
  ('0e000000-0000-0000-0000-000000000013', 'scholarship', 'স্নাতক বৃত্তি ২০২৭', 'ফেক ফাউন্ডেশন', 'a0000000-0000-0000-0000-000000000001',
   'স্নাতক শিক্ষার্থীদের জন্য বৃত্তির আবেদন খোলা আছে। আবেদন করতে আমাদের ওয়েবসাইট দেখুন।',
   'https://example.test/bn', null, 'pending'),
  ('0e000000-0000-0000-0000-000000000014', 'job', 'Earn 5000 taka per day - guaranteed job', 'Easy Money Co', 'a0000000-0000-0000-0000-000000000001',
   'Pay registration fee 2000 taka first. Send your NID and bkash number. Contact on WhatsApp only. Apply today, urgent!',
   'https://wa.me/8801700000000', null, 'pending'),
  ('0e000000-0000-0000-0000-000000000015', 'job', 'Data entry job, daily income guaranteed', 'Quick Cash Ltd', 'a0000000-0000-0000-0000-000000000001',
   'Limited seats, apply today. A security deposit is required before joining. Send passport copy and OTP to confirm.',
   'https://example.test/apply', null, 'pending'),
  ('0e000000-0000-0000-0000-000000000016', 'job', 'ঘরে বসে প্রতিদিন আয় ৫০০০ টাকা', 'দ্রুত আয় লিমিটেড', 'a0000000-0000-0000-0000-000000000001',
   'নিবন্ধন ফি আগে জমা দিতে হবে। এনআইডি পাঠান। হোয়াটসঅ্যাপে যোগাযোগ করুন। জরুরি!',
   'https://wa.me/8801700000001', null, 'pending');
select public.score_opportunity(id) from public.opportunities where id::text like '0e000000-0000-0000-0000-00000000001_';

select cmp_ok((select scam_score from public.opportunities where id = '0e000000-0000-0000-0000-000000000011'), '<', 0.6, 'clean post 1 (English, known company) scores under 0.6');
select cmp_ok((select scam_score from public.opportunities where id = '0e000000-0000-0000-0000-000000000012'), '<', 0.6, 'clean post 2 (English, unknown company) scores under 0.6');
select cmp_ok((select scam_score from public.opportunities where id = '0e000000-0000-0000-0000-000000000013'), '<', 0.6, 'clean post 3 (Bangla) scores under 0.6');
select cmp_ok((select scam_score from public.opportunities where id = '0e000000-0000-0000-0000-000000000014'), '>=', 0.6, 'scam-like post 1 (English, fee, NID, chat app) scores 0.6 or more');
select cmp_ok((select scam_score from public.opportunities where id = '0e000000-0000-0000-0000-000000000015'), '>=', 0.6, 'scam-like post 2 (English, deposit, passport, pressure) scores 0.6 or more');
select cmp_ok((select scam_score from public.opportunities where id = '0e000000-0000-0000-0000-000000000016'), '>=', 0.6, 'scam-like post 3 (Bangla) scores 0.6 or more');
select is((select count(*)::int from public.opportunities where moderation = 'flagged' and id::text like '0e000000-0000-0000-0000-00000000001%'), 3,
  'the three scam-like posts are flagged and the clean ones are not');
select is((select score from public.scam_checks where target_id = '0e000000-0000-0000-0000-000000000011' order by checked_at desc limit 1), 0.000::numeric,
  'a clean post with a known company scores 0');
select is((select signals from public.scam_checks where target_id = '0e000000-0000-0000-0000-000000000014' order by checked_at desc limit 1),
  '{"chat_app_only": 0.20, "pressure": 0.10, "too_good": 0.15, "upfront_fee": 0.40, "sensitive_data": 0.30, "unverified_company": 0.15}'::jsonb,
  'scam-like post 1 stores every signal it hit');
select is((select scam_score from public.opportunities where id = '0e000000-0000-0000-0000-000000000014'), 1.000::numeric, 'the score is capped at 1');

-- the queue shows flagged posts first, by score
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select status from public.staff_opportunity_queue() limit 1), 'flagged', 'the queue shows flagged posts first');
select is((select count(*)::int from public.staff_opportunity_queue() where signals is not null and status = 'flagged'), 4, 'the queue carries the signals');
-- staff can adjust the keyword list without a code change
select lives_ok($$ insert into public.scam_patterns (signal, pattern) values ('pressure', '\mfinal call\M') $$, 'staff add a keyword');
reset role;
-- a post created through the function with scam wording is flagged at once
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
insert into ids select 'scam', pg_temp.mk('Easy job, pay registration fee', 'Quick Cash Ltd',
  'Pay the registration fee first and send your NID. Contact on WhatsApp. Apply today, final call!', 'https://wa.me/8801700000009');
select is((select status from public.my_opportunities() where id = pg_temp.id('scam')), 'flagged', 'create_opportunity flags a scam-like post');
select throws_ok($$ select pg_temp.mk('Plain post title', 'Fake Tech Ltd', 'A normal description that is long enough.', 'https://bit.ly/x') $$,
  '22023', 'invalid_link', 'create_opportunity refuses a shortener link');
select throws_ok($$ select pg_temp.mk('Plain post title', 'Fake Tech Ltd', 'A normal description that is long enough.', null, 'bad-email') $$,
  '22023', 'invalid_email', 'create_opportunity refuses a bad email');
select throws_ok($$ select pg_temp.mk('Plain post title', 'Fake Tech Ltd', 'A normal description that is long enough.', null, null) $$,
  '22023', 'invalid_contact', 'a link or an email is required');
select throws_ok($$ select pg_temp.mk('Plain post title', 'Fake Tech Ltd', 'A normal description that is long enough.', 'https://example.test/x', null, true) $$,
  '22023', 'invalid_has_referral', 'a student cannot promise referrals');
reset role;

-- ================================================================ fit score
insert into public.skills (name) values ('Python'), ('SQL'), ('Docker') on conflict (name) do nothing;
delete from public.user_skills where user_id = 'a0000000-0000-0000-0000-000000000001';
delete from public.education_entries where user_id = 'a0000000-0000-0000-0000-000000000001';
insert into public.user_skills (user_id, skill_id, level)
  select 'a0000000-0000-0000-0000-000000000001', id, 3 from public.skills where name in ('Python', 'SQL');
insert into public.opportunities (id, type, title, organization, posted_by, description, requirements, apply_url, moderation) values
  ('0e000000-0000-0000-0000-000000000021', 'job', 'Platform engineer', 'Fake Tech Ltd', 'a0000000-0000-0000-0000-000000000003',
   'A platform engineer role working with containers and databases.',
   '{"skills": ["python", "SQL", "Docker", "Go"], "min_cgpa": 3.0, "degree": "BSc"}', 'https://example.test/p', 'approved');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select have_skills from public.my_opportunity_fit('0e000000-0000-0000-0000-000000000021')), array['python', 'SQL'],
  'fit: required skills the student has (case-insensitive)');
select is((select missing_skills from public.my_opportunity_fit('0e000000-0000-0000-0000-000000000021')), array['Docker', 'Go'], 'fit: missing skills');
select is((select score from public.my_opportunity_fit('0e000000-0000-0000-0000-000000000021')), 50, 'fit: 2 of 4 is 50');
select is((select reason from public.my_opportunity_fit('0e000000-0000-0000-0000-000000000021')),
  'You have 2 of 4 required skills. Missing: Docker, Go.', 'fit: plain reason');
select is((select eligibility_ok from public.my_opportunity_fit('0e000000-0000-0000-0000-000000000021')), null,
  'fit: eligibility is unknown when the profile has no education');
reset role;
insert into public.education_entries (user_id, institution, degree, result_kind, gpa, cgpa_scale)
  values ('a0000000-0000-0000-0000-000000000001', 'Fake University', 'BSc in CSE', 'cgpa', 3.50, 4.0);
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select eligibility_ok from public.my_opportunity_fit('0e000000-0000-0000-0000-000000000021')), true, 'fit: CGPA and degree meet the requirement');
reset role;
update public.opportunities set requirements = '{"skills": [], "min_cgpa": 3.9, "degree": null}' where id = '0e000000-0000-0000-0000-000000000021';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select eligibility_ok from public.my_opportunity_fit('0e000000-0000-0000-0000-000000000021')), false, 'fit: CGPA below the minimum');
select is((select score from public.my_opportunity_fit('0e000000-0000-0000-0000-000000000021')), 100, 'fit: no required skills scores 100');
select throws_ok($$ select * from public.my_opportunity_fit(pg_temp.id('scam')) $$, 'P0002', 'not_found', 'fit: another person''s pending post is not found');
reset role;

-- ================================================================ referrals
insert into public.opportunities (id, type, title, organization, company_id, posted_by, description, apply_url, moderation) values
  ('0e000000-0000-0000-0000-000000000031', 'job', 'Support engineer', 'Fake Tech Ltd', 'c1000000-0000-0000-0000-000000000001',
   'a0000000-0000-0000-0000-000000000002', 'A support engineer role at a company where an alumna works.', 'https://example.test/s', 'approved'),
  ('0e000000-0000-0000-0000-000000000032', 'job', 'Field officer', 'Nowhere Co', null,
   'a0000000-0000-0000-0000-000000000002', 'A field officer role at a company nobody here works at.', 'https://example.test/f', 'approved');
update public.opportunities set company_id = 'c1000000-0000-0000-0000-000000000001' where id in (pg_temp.id('o1'), pg_temp.id('o7'), pg_temp.id('o8'));
update public.opportunities set moderation = 'approved', closed_at = null where id in (pg_temp.id('o1'), pg_temp.id('o7'), pg_temp.id('o8'));
insert into public.files (id, owner_id, bucket, storage_key, mime_type, size_bytes, scan_status) values
  ('f1000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001', 'user-files', 'a0000000-0000-0000-0000-000000000001/cv-clean.pdf', 'application/pdf', 1000, 'clean'),
  ('f1000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000001', 'user-files', 'a0000000-0000-0000-0000-000000000001/cv-pending.pdf', 'application/pdf', 1000, 'pending'),
  ('f1000000-0000-0000-0000-000000000003', 'a0000000-0000-0000-0000-000000000001', 'user-files', 'a0000000-0000-0000-0000-000000000001/cv-bad.pdf', 'application/pdf', 1000, 'infected'),
  ('f1000000-0000-0000-0000-000000000004', 'a0000000-0000-0000-0000-000000000002', 'user-files', 'a0000000-0000-0000-0000-000000000002/cv.pdf', 'application/pdf', 1000, 'clean');
insert into storage.objects (bucket_id, name) values
  ('user-files', 'a0000000-0000-0000-0000-000000000001/cv-clean.pdf'),
  ('user-files', 'a0000000-0000-0000-0000-000000000001/cv-pending.pdf');

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.referral_candidates(pg_temp.id('o1'))), 1, 'candidates: the alumna who posted with has_referral');
select is((select reason from public.referral_candidates(pg_temp.id('o1'))), 'poster', 'candidate reason: poster');
select is((select count(*)::int from public.referral_candidates('0e000000-0000-0000-0000-000000000031')), 1, 'candidates: an alumna who works there and offers referrals');
select is((select reason from public.referral_candidates('0e000000-0000-0000-0000-000000000031')), 'colleague', 'candidate reason: colleague');
select is((select count(*)::int from public.referral_candidates('0e000000-0000-0000-0000-000000000032')), 0, 'no candidates when nobody works at the company');
reset role;
update public.alumni_open_to set referrals = false where user_id = 'a0000000-0000-0000-0000-000000000003';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.referral_candidates('0e000000-0000-0000-0000-000000000031')), 0, 'an alumna who does not offer referrals is not a candidate');
reset role;
update public.alumni_open_to set referrals = true where user_id = 'a0000000-0000-0000-0000-000000000003';

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.request_referral(pg_temp.id('o1'), 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000003') $$,
  '22023', 'invalid_resume', 'an infected resume is refused');
select throws_ok($$ select public.request_referral(pg_temp.id('o1'), 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000004') $$,
  '22023', 'invalid_resume', 'someone else''s file is refused');
select throws_ok($$ select public.request_referral(pg_temp.id('o1'), 'a0000000-0000-0000-0000-000000000003', null) $$,
  '22023', 'invalid_resume', 'a resume is required');
select throws_ok($$ select public.request_referral(pg_temp.id('o1'), 'a0000000-0000-0000-0000-000000000002', 'f1000000-0000-0000-0000-000000000001') $$,
  '22023', 'invalid_candidate', 'a person who is not a candidate cannot be asked');
select throws_ok($$ select public.request_referral(pg_temp.id('o1'), 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000001', repeat('x', 501)) $$,
  '22023', 'invalid_message', 'a message over 500 characters is refused');
insert into ids select 'r1', public.request_referral(pg_temp.id('o1'), 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000002', 'Hello, I would like to apply.');
select is((select status from public.referral_requests where id = pg_temp.id('r1')), 'requested'::public.referral_status, 'a pending (not yet scanned) resume is accepted');
select throws_ok($$ select public.request_referral(pg_temp.id('o1'), 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000001') $$,
  '22023', 'invalid_duplicate', 'a duplicate for the same post and alumna is refused');
insert into ids select 'r2', public.request_referral('0e000000-0000-0000-0000-000000000031', 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000001');
insert into ids select 'r3', public.request_referral(pg_temp.id('o7'), 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.request_referral(pg_temp.id('o8'), 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000001') $$,
  '22023', 'limit_reached', 'a fourth open request is refused');
select is((select count(*)::int from public.referral_status_history where referral_id = pg_temp.id('r1')), 1, 'the request wrote its first history row');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.request_referral(pg_temp.id('o7'), 'a0000000-0000-0000-0000-000000000001', 'f1000000-0000-0000-0000-000000000001') $$,
  '42501', 'not_allowed', 'only a student can ask for a referral');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000003' and type = 'referral_requested'), 3,
  'the alumna is notified of each request');

-- who sees what
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select count(*)::int from public.referral_requests), 3, 'the student sees their three requests');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.referral_requests), 3, 'the alumna sees the requests addressed to her');
select is((select count(*)::int from public.referral_inbox() where student_name = 'Fake Student One'), 3, 'the inbox shows the student name');
select is((select count(*)::int from public.referral_inbox() where resume_file_id is not null), 3, 'the inbox gives the resume while the request is open');
select is((select count(*)::int from public.referral_status_history), 3, 'the alumna sees the history of her requests');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.referral_requests), 0, 'a third person sees no request');
select is((select count(*)::int from public.referral_status_history), 0, 'a third person sees no history');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.referral_requests), 0, 'even staff read no request row');
reset role;

-- the resume: open only while the request is open
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select is((select count(*)::int from public.referral_resume_file(pg_temp.id('r1'))), 1, 'the alumna can ask for the resume of an open request');
select is((select count(*)::int from storage.objects where name = 'a0000000-0000-0000-0000-000000000001/cv-pending.pdf'), 1,
  'the alumna can sign a link to the resume of an open request');
select is((select count(*)::int from storage.objects where name = 'a0000000-0000-0000-0000-000000000001/cv-bad.pdf'), 0,
  'she cannot reach a file that is not attached to a request');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select * from public.referral_resume_file(pg_temp.id('r1')) $$, 'P0002', 'not_found', 'the student does not use this function');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from storage.objects where name like 'a0000000-0000-0000-0000-000000000001/%'), 0, 'a third person reaches no resume');
reset role;

-- ---------------------------------------------------------------- the move table
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'referred') $$, '22023', 'invalid_transition', 'a student cannot move requested to referred');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'declined') $$, '22023', 'invalid_transition', 'a student cannot decline');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'outcome_offer') $$, '22023', 'invalid_transition', 'requested cannot jump to an offer');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'withdrawn') $$, 'P0002', 'not_found', 'a third user cannot move a request');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'declined') $$, 'P0002', 'not_found', 'staff are not part of a request either');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'withdrawn') $$, '22023', 'invalid_transition', 'an alumna cannot withdraw');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'interview') $$, '22023', 'invalid_transition', 'requested cannot go to interview');
select lives_ok($$ select public.referral_transition(pg_temp.id('r1'), 'referred', 'Sent your CV to the team') $$, 'alumna: requested to referred');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'declined') $$, '22023', 'invalid_transition', 'alumna: referred cannot be declined');
select lives_ok($$ select public.referral_transition(pg_temp.id('r2'), 'declined') $$, 'alumna: requested to declined');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000001' and type = 'referral_status'), 2,
  'the student is notified of each change');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.referral_transition(pg_temp.id('r1'), 'interview') $$, 'either side: referred to interview');
select throws_ok($$ select public.referral_transition(pg_temp.id('r2'), 'withdrawn') $$, '22023', 'invalid_transition', 'nothing moves out of declined');
select lives_ok($$ select public.referral_transition(pg_temp.id('r3'), 'withdrawn', 'Found another job') $$, 'student: requested to withdrawn');
select throws_ok($$ select public.referral_transition(pg_temp.id('r3'), 'requested') $$, '22023', 'invalid_transition', 'nothing moves out of withdrawn');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.referral_transition(pg_temp.id('r1'), 'outcome_offer') $$, 'either side: interview to outcome_offer');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'outcome_rejected') $$, '22023', 'invalid_transition', 'nothing moves out of outcome_offer (rejected)');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'withdrawn') $$, '22023', 'invalid_transition', 'nothing moves out of outcome_offer (withdrawn)');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'interview') $$, '22023', 'invalid_transition', 'nothing moves out of outcome_offer (interview)');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'referred') $$, '22023', 'invalid_transition', 'nothing moves out of outcome_offer (referred)');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'requested') $$, '22023', 'invalid_transition', 'nothing moves out of outcome_offer (requested)');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'declined') $$, '22023', 'invalid_transition', 'nothing moves out of outcome_offer (declined)');
select throws_ok($$ select public.referral_transition(pg_temp.id('r1'), 'referred', repeat('n', 301)) $$, '22023', 'invalid_note', 'a note over 300 characters is refused');
reset role;
select is((select count(*)::int from public.referral_status_history where referral_id = pg_temp.id('r1')), 4, 'history rows: requested, referred, interview, offer');
select is((select status::text from public.referral_requests where id = pg_temp.id('r1')), 'outcome_offer', 'the final status is stored');

-- a rejection path and the student withdrawing from an interview
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
insert into ids select 'r4', public.request_referral(pg_temp.id('o8'), 'a0000000-0000-0000-0000-000000000003', 'f1000000-0000-0000-0000-000000000001');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.referral_transition(pg_temp.id('r4'), 'referred') $$, 'r4 referred');
select lives_ok($$ select public.referral_transition(pg_temp.id('r4'), 'outcome_rejected') $$, 'either side: referred to outcome_rejected');
reset role;

-- the resume stops working at a final status
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select * from public.referral_resume_file(pg_temp.id('r1')) $$, 'P0002', 'not_found', 'at a final status the resume link is refused');
select is((select count(*)::int from storage.objects where name = 'a0000000-0000-0000-0000-000000000001/cv-pending.pdf'), 0,
  'at a final status the alumna can no longer sign a link');
select is((select count(*)::int from public.referral_inbox() where status = 'outcome_offer' and resume_file_id is null), 1,
  'the inbox hides the resume reference at a final status');
reset role;

-- history and requests cannot be changed by any client
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ insert into public.referral_status_history (referral_id, to_status) values (pg_temp.id('r1'), 'outcome_offer') $$, '42501', null, 'student: no insert into history');
select throws_ok($$ update public.referral_status_history set to_status = 'requested' $$, '42501', null, 'student: no update of history');
select throws_ok($$ delete from public.referral_status_history $$, '42501', null, 'student: no delete from history');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ delete from public.referral_status_history $$, '42501', null, 'alumna: no delete from history');
select throws_ok($$ update public.referral_requests set status = 'declined' $$, '42501', null, 'alumna: no direct status update');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ update public.referral_status_history set note = 'x' $$, '42501', null, 'staff: no update of history');
reset role;

-- ================================================================ placements
select is((select count(*)::int from public.placements where is_verified), 0, 'no verified placement yet');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.create_placement_from_referral(pg_temp.id('r1')) $$, '42501', 'not_allowed', 'a student cannot create a placement');
select throws_ok($$ select * from public.placement_review_queue() $$, '42501', 'not_allowed', 'a student cannot open the placement queue');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select throws_ok($$ select public.create_placement_from_referral(pg_temp.id('r4')) $$, '22023', 'invalid_status', 'only an offer can become a placement');
select is((select count(*)::int from public.placement_review_queue()), 1, 'the queue lists the offer waiting for a placement');
insert into ids select 'p1', public.create_placement_from_referral(pg_temp.id('r1'));
select is((select is_verified from public.placements where id = pg_temp.id('p1')), false, 'a new placement is not verified');
select is((select source::text from public.placements where id = pg_temp.id('p1')), 'referral', 'its source is referral');
select throws_ok($$ select public.create_placement_from_referral(pg_temp.id('r1')) $$, '22023', 'invalid_duplicate', 'one placement per referral');
reset role;
select is((select count(*)::int from public.placements where is_verified), 0, 'an unverified placement is not counted');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.verify_placement(pg_temp.id('p1')) $$, '42501', 'not_allowed', 'a student cannot verify a placement');
select is((select count(*)::int from public.placements), 1, 'the student sees their own placement');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.verify_placement(pg_temp.id('p1')) $$, 'staff verify the placement');
reset role;
select is((select count(*)::int from public.placements where is_verified), 1, 'now one verified placement is counted');
select is((select count(*)::int from public.audit_logs where action in ('placement_created', 'placement_verified')), 2, 'placement actions are audited');

-- ================================================================ notification preferences
update public.opportunities set created_at = now() - interval '2 days' where id::text like '0e000000%';
insert into public.notification_preferences (user_id, type, channel, enabled)
  values ('a0000000-0000-0000-0000-000000000003', 'opportunity_approved', 'in_app', false);
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'o9', pg_temp.mk('Network engineer', 'Fake Tech Ltd', 'We are hiring a network engineer for our infrastructure team.');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.staff_review_opportunity(pg_temp.id('o9'), 'approve') $$, 'approve o9');
select lives_ok($$ select public.staff_review_opportunity(pg_temp.id('o9'), 'hold') $$, 'hold sends it back to the queue');
reset role;
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000003' and type = 'opportunity_approved'), 4,
  'a disabled in-app preference stops the notification');
select is((select count(*)::int from public.notifications where user_id = 'a0000000-0000-0000-0000-000000000004' and type = 'opportunity_pending'), 10,
  'staff are notified of each post waiting for review');

-- ================================================================ view columns
select is((select count(*)::int from information_schema.columns
            where table_schema = 'public' and table_name = 'opportunities_public'
              and column_name in ('scam_score', 'posted_by', 'reviewed_by', 'moderation', 'reject_reason', 'embedding')), 0,
  'the public view carries no moderation, poster or score column');

select * from finish();
rollback;
