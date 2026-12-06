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

-- a quick listing in the category "other"
create or replace function pg_temp.mk(n text, url text default 'https://example.test/shop', show boolean default false,
                                      mail text default null, logo uuid default null) returns uuid
language sql as $f$
  select public.create_listing((select id from public.business_categories where slug = 'other'), n,
    'A short description that is long enough', null, url, logo, 'Dhaka', mail, null, show)
$f$;

-- an update that changes only what is passed
create or replace function pg_temp.upd(lid uuid, url text, logo uuid default null, city text default 'Chattogram') returns void
language sql as $f$
  select public.update_listing(lid, (select id from public.business_categories where slug = 'other'),
    'Fake Shop B', 'A short description that is long enough', null, url, logo, city, 'shop-b@example.test', null, true)
$f$;

-- fixtures: start without the demo listings
delete from public.business_listings;

-- ================================================================ categories and seed
select is((select count(*)::int from public.business_categories), 8, 'eight categories are seeded');
select is((select count(*)::int from public.business_categories where is_active), 8, 'all of them are active');

-- ================================================================ signed out
select pg_temp.as_anon();
select throws_ok($$ select * from public.business_listings_public $$, '42501', null, 'signed out: the public view is closed');
select throws_ok($$ select * from public.business_listings $$, '42501', null, 'signed out: the table is closed');
select throws_ok($$ select public.create_listing(null, 'x', 'x', null, 'https://example.test', null, null, null, null, false) $$,
  '42501', null, 'signed out: cannot create');
reset role;

-- ================================================================ link rules (the helper, as built)
select is(public.biz_check_link('  HTTPS://Example.TEST/Path?Q=1  '), 'https://example.test/Path?Q=1', 'spaces trimmed, host lowercased, path kept');
select is(public.biz_check_link('https://www.facebook.com/fakeshop'), 'https://www.facebook.com/fakeshop', 'facebook page allowed');
select is(public.biz_check_link('https://instagram.com/fakeshop'), 'https://instagram.com/fakeshop', 'instagram allowed');
select is(public.biz_check_link('https://www.linkedin.com/company/fake'), 'https://www.linkedin.com/company/fake', 'linkedin allowed');
select is(public.biz_check_link('https://www.tiktok.com/@fake'), 'https://www.tiktok.com/@fake', 'tiktok allowed');
select is(public.biz_check_link('https://youtube.com/@fake'), 'https://youtube.com/@fake', 'youtube allowed');
select is(public.biz_check_link('https://my-shop.com.bd'), 'https://my-shop.com.bd', 'a normal website passes');
select throws_ok($$ select public.biz_check_link('http://example.test') $$, '22023', 'invalid_link', 'http:// refused');
select throws_ok($$ select public.biz_check_link('javascript:alert(1)') $$, '22023', 'invalid_link', 'javascript: refused');
select throws_ok($$ select public.biz_check_link('data:text/html,hi') $$, '22023', 'invalid_link', 'data: refused');
select throws_ok($$ select public.biz_check_link('https://192.168.1.10/shop') $$, '22023', 'invalid_link', 'IP address refused');
select throws_ok($$ select public.biz_check_link('https://user:pass@example.test') $$, '22023', 'invalid_link', 'user:pass@ refused');
select throws_ok($$ select public.biz_check_link('https://bit.ly/abc') $$, '22023', 'invalid_link', 'bit.ly refused');
select throws_ok($$ select public.biz_check_link('https://tinyurl.com/abc') $$, '22023', 'invalid_link', 'tinyurl.com refused');
select throws_ok($$ select public.biz_check_link('https://t.co/abc') $$, '22023', 'invalid_link', 't.co refused');
select throws_ok($$ select public.biz_check_link('https://goo.gl/abc') $$, '22023', 'invalid_link', 'goo.gl refused');
select throws_ok($$ select public.biz_check_link('https://cutt.ly/abc') $$, '22023', 'invalid_link', 'cutt.ly refused');
select throws_ok($$ select public.biz_check_link('https://is.gd/abc') $$, '22023', 'invalid_link', 'is.gd refused');
select throws_ok($$ select public.biz_check_link('https://localhost/shop') $$, '22023', 'invalid_link', 'a host without a dot refused');
select throws_ok($$ select public.biz_check_link('https://example.test/' || repeat('a', 500)) $$, '22023', 'invalid_link', 'a link over 500 characters refused');
select throws_ok($$ select public.biz_check_link('https://exa mple.test') $$, '22023', 'invalid_link', 'a link with a space inside refused');
select throws_ok($$ select public.biz_check_link('') $$, '22023', 'invalid_link', 'an empty link refused');

-- ================================================================ create and visibility
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select pg_temp.mk('Fake Shop', 'http://example.test') $$, '22023', 'invalid_link', 'create_listing refuses http://');
select throws_ok($$ select public.create_listing(gen_random_uuid(), 'Fake Shop', 'A short description that is long enough', null, 'https://example.test', null, null, null, null, false) $$,
  '22023', 'invalid_category', 'an unknown category is refused');
select throws_ok($$ select public.create_listing((select id from public.business_categories limit 1), 'F', 'A short description that is long enough', null, 'https://example.test', null, null, null, null, false) $$,
  '22023', 'invalid_name', 'a one-letter name is refused');
select throws_ok($$ select public.create_listing((select id from public.business_categories limit 1), 'Fake Shop', 'too short', null, 'https://example.test', null, null, null, null, false) $$,
  '22023', 'invalid_short_description', 'a short description under 10 characters is refused');
select throws_ok($$ select pg_temp.mk('Fake Shop', 'https://example.test/shop', true) $$, '22023', 'invalid_contact', 'show_contact with no contact is refused');
insert into ids select 'a', pg_temp.mk('Fake Shop A');
insert into ids select 'b', pg_temp.mk('Fake Shop B', 'https://example.test/b', true, 'shop-b@example.test');
select is((select moderation::text from public.business_listings where id = pg_temp.id('a')), 'pending', 'a new listing is pending');
select is((select count(*)::int from public.business_listings), 2, 'the owner reads their own rows');
select is((select count(*)::int from public.my_listings()), 2, 'my_listings shows them');
select is((select moderation from public.my_listings() where id = pg_temp.id('a')), 'pending', 'with the status');
reset role;
select ok((select count(*) from public.notifications where type = 'business_pending' and user_id = 'a0000000-0000-0000-0000-000000000004') >= 2,
  'staff are notified of each new listing');

select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.business_listings_public), 0, 'another member sees no pending listing');
select is((select count(*)::int from public.business_listings), 0, 'and cannot read the base table');
select is((select count(*)::int from public.my_listings()), 0, 'and has none of their own');
select is((select count(*)::int from public.search_listings()), 0, 'search shows no pending listing');
select throws_ok($$ select public.staff_review_listing(pg_temp.id('a'), 'approve') $$, '42501', 'not_allowed', 'a student cannot approve');
select throws_ok($$ select public.staff_business_queue() $$, '42501', 'not_allowed', 'a student cannot read the queue');
reset role;

-- staff
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.staff_business_queue()), 2, 'staff see both in the queue');
select is((select link_host from public.staff_business_queue() where id = pg_temp.id('a')), 'example.test', 'the queue shows the link host');
select throws_ok($$ select public.staff_review_listing(pg_temp.id('a'), 'reject') $$, '22023', 'invalid_reason', 'reject needs a reason');
select throws_ok($$ select public.staff_review_listing(pg_temp.id('a'), 'burn') $$, '22023', 'invalid_action', 'an unknown action is refused');
select lives_ok($$ select public.staff_review_listing(pg_temp.id('a'), 'hold') $$, 'hold works');
select is((select moderation::text from public.business_listings where id = pg_temp.id('a')), 'pending', 'hold leaves it pending');
select lives_ok($$ select public.staff_review_listing(pg_temp.id('a'), 'reject', 'The link does not open a business.') $$, 'reject with a reason');
select lives_ok($$ select public.staff_review_listing(pg_temp.id('b'), 'approve') $$, 'approve');
reset role;
select is((select count(*)::int from public.audit_logs where action in ('business_hold', 'business_reject', 'business_approve')), 3, 'each staff action is logged');
select is((select count(*)::int from public.notifications where type = 'business_reviewed' and user_id = 'a0000000-0000-0000-0000-000000000001'), 2, 'the owner is notified of both decisions');
select ok(not exists (select 1 from public.notifications where type = 'business_reviewed' and (body like '%example.test%' or deep_link like '%example.test%')),
  'the notification never carries the link');

select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select is((select reject_reason from public.my_listings() where id = pg_temp.id('a')), 'The link does not open a business.', 'the owner sees the reject reason');
reset role;

select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.business_listings_public), 1, 'a member sees only the approved one');
select is((select count(*)::int from public.search_listings()), 1, 'search too');
select is((select contact_email from public.business_listings_public), 'shop-b@example.test', 'contact shown when the owner chose to show it');
select is((select owner_role from public.business_listings_public), 'student', 'the owner is shown as student');
select is((select owner_name from public.business_listings_public), 'Fake Student One', 'with their display name');
select ok(not exists (select 1 from information_schema.columns where table_name = 'business_listings_public' and column_name in ('owner_id', 'email', 'student_id', 'moderation', 'click_count', 'reviewed_by')),
  'the view holds no owner id, email, student id or status columns');
reset role;
update public.business_listings set show_contact = false where id = pg_temp.id('b');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select contact_email from public.business_listings_public), null, 'contact hidden when show_contact is off');
reset role;
update public.business_listings set show_contact = true where id = pg_temp.id('b');

-- a suspended person sees nothing
update public.users set status = 'suspended' where id = 'a0000000-0000-0000-0000-000000000002';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.business_listings_public), 0, 'a suspended member sees no listing');
select throws_ok($$ select public.report_listing(pg_temp.id('b'), 'scam') $$, '42501', 'not_allowed', 'and cannot use the functions');
reset role;
update public.users set status = 'active' where id = 'a0000000-0000-0000-0000-000000000002';

-- ================================================================ hide and delete
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.set_listing_hidden(pg_temp.id('b'), true) $$, 'the owner hides a listing');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.business_listings_public), 0, 'a hidden listing leaves the public view');
select throws_ok($$ select public.set_listing_hidden(pg_temp.id('b'), false) $$, 'P0002', 'not_found', 'another member cannot unhide it');
select throws_ok($$ select public.delete_listing(pg_temp.id('b')) $$, 'P0002', 'not_found', 'nor delete it');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.set_listing_hidden(pg_temp.id('b'), false) $$, 'the owner shows it again');
select lives_ok($$ select public.delete_listing(pg_temp.id('a')) $$, 'the owner deletes a listing (soft)');
select is((select count(*)::int from public.my_listings()), 1, 'a deleted listing leaves my_listings');
reset role;
select is((select deleted_at is not null from public.business_listings where id = pg_temp.id('a')), true, 'the row is kept with deleted_at set');

-- ================================================================ clients cannot write
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ update public.business_listings set moderation = 'approved' where id = pg_temp.id('b') $$, '42501', null, 'a client cannot set moderation');
select throws_ok($$ update public.business_listings set click_count = 999 where id = pg_temp.id('b') $$, '42501', null, 'a client cannot set click_count');
select throws_ok($$ update public.business_listings set deleted_at = now() where id = pg_temp.id('b') $$, '42501', null, 'a client cannot set deleted_at');
select throws_ok($$ insert into public.business_listings (owner_id, category_id, name, short_description, link_url) select 'a0000000-0000-0000-0000-000000000001', id, 'x', 'y', 'https://example.test' from public.business_categories limit 1 $$, '42501', null, 'a client cannot insert a row');
select throws_ok($$ delete from public.business_listings $$, '42501', null, 'a client cannot delete a row');
select throws_ok($$ insert into public.business_categories (name, slug) values ('Mine', 'mine') $$, '42501', null, 'a client cannot add a category');
select throws_ok($$ insert into public.business_reports (listing_id, reporter_id, reason) values (pg_temp.id('b'), 'a0000000-0000-0000-0000-000000000001', 'scam') $$, '42501', null, 'a client cannot write a report row');
select throws_ok($$ update public.business_clicks set day = day $$, '42501', null, 'a client cannot write a click row');
reset role;

-- ================================================================ editing sends it back to review
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select pg_temp.upd(pg_temp.id('b'), 'https://example.test/b') $$, 'a change of city only');
select is((select moderation from public.my_listings() where id = pg_temp.id('b')), 'approved', 'a city change keeps it approved');
select lives_ok($$ select pg_temp.upd(pg_temp.id('b'), 'https://example.test/new-page') $$, 'a change of link');
select is((select moderation from public.my_listings() where id = pg_temp.id('b')), 'pending', 'a link change sends it back to pending');
select throws_ok($$ select pg_temp.upd(pg_temp.id('b'), 'http://example.test/x') $$, '22023', 'invalid_link', 'an update with a bad link is refused');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select pg_temp.upd(pg_temp.id('b'), 'https://example.test/x') $$, 'P0002', 'not_found', 'only the owner can update');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.staff_review_listing(pg_temp.id('b'), 'approve') $$, 'staff approve again');
reset role;

-- ================================================================ limits
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
insert into ids select 'l1', pg_temp.mk('Limit One');
insert into ids select 'l2', pg_temp.mk('Limit Two');
insert into ids select 'l3', pg_temp.mk('Limit Three');
select throws_ok($$ select pg_temp.mk('Limit Four') $$, '22023', 'limit_reached', 'a fourth active listing is refused');
select lives_ok($$ select public.delete_listing(pg_temp.id('l1')) $$, 'delete one');
insert into ids select 'l4', pg_temp.mk('Limit Four');
select lives_ok($$ select public.delete_listing(pg_temp.id('l2')) $$, 'delete another');
select lives_ok($$ select public.delete_listing(pg_temp.id('l3')) $$, 'and another');
insert into ids select 'l5', pg_temp.mk('Limit Five');
select throws_ok($$ select pg_temp.mk('Limit Six') $$, '22023', 'limit_reached', 'a sixth new listing in one day is refused, even with room left');
reset role;

-- ================================================================ reports
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.report_listing(pg_temp.id('l4'), 'scam') $$, 'P0002', 'not_found', 'a pending listing cannot be reported (not visible)');
reset role;
update public.business_listings set moderation = 'approved', reviewed_at = now() - interval '1 hour' where id = pg_temp.id('l4');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select throws_ok($$ select public.report_listing(pg_temp.id('l4'), 'scam') $$, '42501', 'not_allowed', 'the owner cannot report their own listing');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.report_listing(pg_temp.id('l4'), 'spam') $$, '22023', 'invalid_reason', 'an unknown reason is refused');
select lives_ok($$ select public.report_listing(pg_temp.id('l4'), 'scam', 'looks fake') $$, 'a report');
select throws_ok($$ select public.report_listing(pg_temp.id('l4'), 'scam') $$, '22023', 'invalid_duplicate', 'the same reporter twice is refused');
reset role;
select is((select moderation::text from public.business_listings where id = pg_temp.id('l4')), 'approved', 'one report does not flag');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select lives_ok($$ select public.report_listing(pg_temp.id('l4'), 'wrong_link') $$, 'a second member reports');
reset role;
select is((select moderation::text from public.business_listings where id = pg_temp.id('l4')), 'approved', 'two reports do not flag (the repeat did not count)');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ select public.report_listing(pg_temp.id('l4'), 'not_a_business') $$, 'a third member reports');
reset role;
select is((select moderation::text from public.business_listings where id = pg_temp.id('l4')), 'flagged', 'three different reporters flag it');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.business_listings_public where id = pg_temp.id('l4')), 0, 'a flagged listing leaves the public view');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select report_count from public.staff_business_queue() where id = pg_temp.id('l4')), 3, 'the queue shows 3 reports');
select is((select moderation from public.staff_business_queue() order by (moderation = 'flagged') desc limit 1), 'flagged', 'flagged comes first');
select is((select array_length(reasons, 1) from public.staff_business_queue() where id = pg_temp.id('l4')), 3, 'and the reasons');
select lives_ok($$ select public.staff_review_listing(pg_temp.id('l4'), 'approve') $$, 'staff decide: approve again');
reset role;
select is((select moderation::text from public.business_listings where id = pg_temp.id('l4')), 'approved', 'it is public again');

-- ================================================================ clicks
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select lives_ok($$ select public.record_click(pg_temp.id('l4')) $$, 'a click');
select lives_ok($$ select public.record_click(pg_temp.id('l4')) $$, 'the same click again the same day');
reset role;
select is((select click_count from public.business_listings where id = pg_temp.id('l4')), 1, 'counts once per member per listing per day');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ select public.record_click(pg_temp.id('l4')) $$, 'another member clicks');
reset role;
select is((select click_count from public.business_listings where id = pg_temp.id('l4')), 2, 'which counts');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000003');
select lives_ok($$ select public.record_click(pg_temp.id('l4')) $$, 'the owner taps their own card');
reset role;
select is((select click_count from public.business_listings where id = pg_temp.id('l4')), 2, 'and adds nothing');
update public.business_clicks set day = day - 1;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select lives_ok($$ select public.record_click(pg_temp.id('l4')) $$, 'the next day');
reset role;
select is((select click_count from public.business_listings where id = pg_temp.id('l4')), 3, 'it counts again');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select public.record_click(gen_random_uuid()) $$, 'P0002', 'not_found', 'a click on nothing is refused');
reset role;

-- ================================================================ categories
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select public.staff_manage_category('create', null, 'Mine') $$, '42501', 'not_allowed', 'a student cannot manage categories');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select lives_ok($$ insert into ids select 'cat', public.staff_manage_category('create', null, 'Pets and Care') $$, 'staff create a category');
select is((select slug from public.business_categories where id = pg_temp.id('cat')), 'pets-and-care', 'with a slug');
select throws_ok($$ select public.staff_manage_category('create', null, 'Pets and Care') $$, '22023', 'invalid_name', 'a duplicate name is refused');
select lives_ok($$ select public.staff_manage_category('rename', pg_temp.id('cat'), 'Pets') $$, 'rename');
select lives_ok($$ select public.staff_manage_category('reorder', pg_temp.id('cat'), null, 99) $$, 'reorder');
select is((select sort_order::int from public.business_categories where id = pg_temp.id('cat')), 99, 'the order changed');
select lives_ok($$ select public.staff_manage_category('delete', pg_temp.id('cat')) $$, 'an empty category can be deleted');
select throws_ok($$ select public.staff_manage_category('delete', (select id from public.business_categories where slug = 'other')) $$,
  '22023', 'invalid_in_use', 'a category with listings cannot be deleted');
select lives_ok($$ select public.staff_manage_category('disable', (select id from public.business_categories where slug = 'other')) $$, 'it can be disabled');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.business_listings_public), 0, 'listings of a disabled category leave the public view');
select is((select count(*)::int from public.business_categories), 7, 'members no longer see the disabled category');
select throws_ok($$ select pg_temp.mk('In Disabled') $$, '22023', 'invalid_category', 'and cannot post into it');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000004');
select is((select count(*)::int from public.business_categories), 8, 'staff see all categories');
select lives_ok($$ select public.staff_manage_category('enable', (select id from public.business_categories where slug = 'other')) $$, 'enable again');
reset role;
select ok((select count(*) from public.audit_logs where action like 'business_category_%') >= 6, 'category changes are logged');

-- ================================================================ search
insert into public.business_listings (owner_id, category_id, name, short_description, link_url, city, moderation)
select 'a0000000-0000-0000-0000-000000000003', id, 'মিষ্টি ঘর (ফেক)', 'ঘরে তৈরি মিষ্টি ও কেক, অর্ডারের জন্য লিংকে যান।', 'https://example.test/mishti', 'Dhaka', 'approved'
from public.business_categories where slug = 'food-and-catering';
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select count(*)::int from public.search_listings(null, 'মিষ্টি')), 1, 'Bangla text search works');
select is((select count(*)::int from public.search_listings(null, 'fake shop')), 1, 'English text search works (only the approved Fake Shop B)');
select is((select count(*)::int from public.search_listings(null, 'fak')), 1, 'prefix search works');
select is((select count(*)::int from public.search_listings((select id from public.business_categories where slug = 'food-and-catering'))), 1, 'category filter');
select is((select count(*)::int from public.search_listings(null, null, 'chattogram')), 1, 'city filter, any case');
select is((select count(*)::int from public.search_listings(null, 'zzzz')), 0, 'no match');
select is((select count(*)::int from public.search_listings(null, 'x'' & | ! ( ) : * < >')), 0, 'odd characters in the search do not break it');
reset role;

-- ================================================================ logos
insert into storage.objects (bucket_id, name, metadata) values
  ('business-logos', 'a0000000-0000-0000-0000-000000000001/logo.png', '{"mimetype": "image/png", "size": 1000}'),
  ('business-logos', 'a0000000-0000-0000-0000-000000000001/big.png', '{"mimetype": "image/png", "size": 3000000}'),
  ('business-logos', 'a0000000-0000-0000-0000-000000000001/doc.pdf', '{"mimetype": "application/pdf", "size": 1000}'),
  ('business-logos', 'a0000000-0000-0000-0000-000000000002/other.png', '{"mimetype": "image/png", "size": 1000}');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select lives_ok($$ insert into ids select 'logo', public.register_business_logo('a0000000-0000-0000-0000-000000000001/logo.png') $$, 'register an own PNG');
select throws_ok($$ select public.register_business_logo('a0000000-0000-0000-0000-000000000001/big.png') $$, '22023', 'invalid_logo', 'over 2 MB refused');
select throws_ok($$ select public.register_business_logo('a0000000-0000-0000-0000-000000000001/doc.pdf') $$, '22023', 'invalid_logo', 'a PDF refused');
select throws_ok($$ select public.register_business_logo('a0000000-0000-0000-0000-000000000002/other.png') $$, '22023', 'invalid_logo', 'someone else''s folder refused');
select throws_ok($$ select public.register_business_logo('a0000000-0000-0000-0000-000000000001/none.png') $$, '22023', 'invalid_logo', 'a missing object refused');
select lives_ok($$ select pg_temp.upd(pg_temp.id('b'), 'https://example.test/new-page', pg_temp.id('logo')) $$, 'the owner attaches the logo');
reset role;
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select throws_ok($$ select pg_temp.mk('Stolen Logo', 'https://example.test/s', false, null, pg_temp.id('logo')) $$, '22023', 'invalid_logo', 'a logo file of another person is refused');
reset role;
update public.files set scan_status = 'infected' where id = pg_temp.id('logo');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000001');
select throws_ok($$ select pg_temp.upd(pg_temp.id('b'), 'https://example.test/new-page', pg_temp.id('logo'), 'Dhaka') $$, '22023', 'invalid_logo', 'an infected file is refused');
reset role;
update public.files set scan_status = 'pending' where id = pg_temp.id('logo');
update public.business_listings set moderation = 'approved', logo_file_id = pg_temp.id('logo') where id = pg_temp.id('b');
select pg_temp.as_user('a0000000-0000-0000-0000-000000000002');
select is((select logo_key from public.business_listings_public where id = pg_temp.id('b')), 'a0000000-0000-0000-0000-000000000001/logo.png', 'the view gives the storage path only');
select is(public.biz_logo_visible('a0000000-0000-0000-0000-000000000001/logo.png'), true, 'a member may sign the logo of a visible listing');
select is(public.biz_logo_visible('a0000000-0000-0000-0000-000000000002/other.png'), false, 'but not any other picture');
reset role;

-- ================================================================ who can call what
select ok(not has_function_privilege('anon', 'public.create_listing(uuid,text,text,text,text,uuid,text,text,text,boolean)', 'execute'), 'anon cannot create');
select ok(not has_function_privilege('anon', 'public.search_listings(uuid,text,text,int)', 'execute'), 'anon cannot search');
select ok(has_function_privilege('authenticated', 'public.record_click(uuid)', 'execute'), 'a member can record a click');
select ok(not has_function_privilege('authenticated', 'public.biz_check_link(text)', 'execute'), 'members cannot call the internal link check');
select ok(not has_function_privilege('authenticated', 'public.biz_visible(uuid)', 'execute'), 'nor the visibility helper');
select ok(not exists (select 1 from pg_proc p join pg_namespace n on n.oid = p.pronamespace
   where n.nspname = 'public' and p.proname in ('create_listing','update_listing','set_listing_hidden','delete_listing','my_listings',
     'staff_review_listing','staff_business_queue','staff_manage_category','report_listing','record_click','search_listings','register_business_logo')
     and (not p.prosecdef or p.proconfig is null or not ('search_path=""' = any (p.proconfig)))),
  'every F11 client function is SECURITY DEFINER with an empty search_path');

select * from finish();
rollback;
