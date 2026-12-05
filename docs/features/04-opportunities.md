# Feature 4: Opportunities and referral tracking

Any active member can post a job or other opportunity. Staff approve it before others see it. Students see a fit score, apply through the poster's link, or ask an alumnus for a referral and follow it to an outcome. OCSAR counts only verified placements. Fixed rules only: no AI (Part B is listed at the end).

Status: built and tested locally (pgTAP and Flutter). Bangla text is a draft and needs a native reader (to confirm). Not clicked through in a browser or on an emulator.

## How it fits together (MVC)

```
View (views/) -> Controller (controllers/) -> Repository (repositories/) -> Supabase
widgets          Riverpod Notifier              the only Supabase caller     views + SQL functions
```

`scripts/check_layers.sh` last run: `layers ok`.

### Files (`apps/app/lib/features/`)

| Folder | Files |
|---|---|
| `opportunities/models/` | `opportunity.dart` (Opportunity, OpportunityType, PostStatus), `opportunity_fit.dart`, `opportunity_draft.dart`, `queue_item.dart`, `opportunity_states.dart`, `opportunity_error.dart` (sealed: NotAllowed, Invalid, LimitReached, NotFound, Network, Unknown) |
| `opportunities/repositories/` | `opportunity_repository.dart` (interface, Supabase implementation, `mapOpportunityError`) |
| `opportunities/controllers/` | OpportunityListController, OpportunityDetailController, PostOpportunityController, MyPostsController, OpportunityModerationController, PostingSettingController, `opportunity_validators.dart` |
| `opportunities/views/` | a OpportunityListScreen, b OpportunityDetailScreen, c PostOpportunityScreen, d MyPostsScreen, h OpportunityModerationScreen, j PostingSettingScreen, plus `opportunity_tile.dart`, `opportunity_text.dart`, `staff_gate.dart` |
| `referrals/models/` | `referral_request.dart`, `referral_event.dart`, `referral_status.dart` (also `nextMoves`), `candidate.dart` (Candidate, ResumeFile), `placement.dart`, `referral_states.dart` |
| `referrals/repositories/` | `referral_repository.dart` |
| `referrals/controllers/` | ReferralRequestController, MyReferralsController, ReferralInboxController, PlacementReviewController |
| `referrals/views/` | e ReferralRequestScreen, f MyReferralsScreen, g ReferralInboxScreen, i PlacementReviewScreen, plus `timeline.dart`, `referral_text.dart` |
| `core/share/share_service.dart` | share_plus behind a seam, and the deep link builder |

Routes: `/opportunities`, `/opportunities/post`, `/opportunities/mine`, `/opportunities/edit`, `/opportunities/:id`, `/opportunities/:id/referral`, `/referrals/mine`, `/referrals/inbox`, `/staff/opportunities`, `/staff/placements`, `/staff/settings`. A signed-out person who opens `/opportunities/<id>` sees only the sign-in screen, and lands on the post after signing in. Share text carries `APP_BASE_URL/opportunities/<id>` (set with `--dart-define=APP_BASE_URL=...`; the default is the local web address).

## Database

| Migration | Content |
|---|---|
| `0011_f4_tables` | enums `opportunity_type`, `referral_status` (with `declined`); tables `app_settings`, `alumni_open_to`, `opportunities` (with search column and GIN index), `opportunity_matches` (Part B, unused), `referral_requests`, `referral_status_history`, `scam_signals`, `scam_patterns`, `scam_checks`, `placements`; RLS on all, column-level grants, view `opportunities_public`. |
| `0012_f4_opportunity_functions` | scam keyword lists, link and email checks, posting, moderation, search, fit, reports. |
| `0013_f4_referral_functions` | candidates, request, `referral_transition`, inbox, resume access, placements. |
| `tests/0009_f4_opportunities.test.sql` | 81 pgTAP tests. |
| `seed.sql` (appended) | one fake company, an `alumni_open_to` row, 4 fake posts (3 approved, 1 scam-like flagged). |

`bracu_platform_v2.dbml` was updated in the same change. The tables did not exist before this feature, so they are created, not altered.

## Functions and who may call them

All are `SECURITY DEFINER` with `search_path = ''`. "Member" means a signed-in user whose status is `active`. Errors are plain keys (`not_allowed`, `not_found`, `limit_reached`, `invalid_<field>`).

| Function | Caller | Rules |
|---|---|---|
| `get_opportunity_posting()` | member | current setting |
| `staff_set_opportunity_posting(value)` | staff | `verified_users`, `alumni_and_staff`, `staff_only`; audit row |
| `opp_can_post()` | member | true when the setting allows this person (the app uses it to show the Post button) |
| `create_opportunity(...)` | member allowed by the setting | validates every field, status `pending`, runs the scam rules, notifies staff. 5 posts per 24 h. Only an alumnus or staff can set `has_referral` |
| `update_opportunity(id, ...)` | the poster | a change to title, organization, description, link or email sends an approved or rejected post back to `pending` and rescores it |
| `close_opportunity(id)` | the poster or staff | sets `closed_at` |
| `my_opportunities()` | member | own posts with status and reject reason |
| `search_opportunities(...)` | member | reads only `opportunities_public`; prefix search; type, remote, location, referral, deadline filters; newest or deadline; 20 per page |
| `my_opportunity_fit(id)` | member | skills, CGPA, degree only |
| `report_content('opportunity', id, reason, detail)` | member, not the poster | 3 different people flag an approved post |
| `staff_opportunity_queue()` | staff | flagged first, then scam score, then date; carries the signals |
| `staff_review_opportunity(id, action, reason)` | staff | `approve`, `reject` (reason required), `hold`; audit row; notifies the poster |
| `score_opportunity(id)`, `opp_check_fields`, `opp_valid_url`, `opp_valid_email`, `notify_pref`, `notify_staff`, `user_has_role` | internal | not callable by clients |
| `referral_candidates(opportunity)` | member | the alumnus who posted with `has_referral`, or an alumnus who works there now and offers referrals |
| `request_referral(opportunity, alumni, resume_file, message)` | student | see rules below |
| `referral_transition(id, new_status, note)` | the student or the alumnus of that request | the only way a status changes |
| `my_referrals()`, `referral_inbox()` | student, alumnus | own rows with the history |
| `referral_resume_file(id)` | the alumnus, only while open | where to sign a 60-second link |
| `create_placement_from_referral(id)`, `verify_placement(id)`, `placement_review_queue()` | staff | only an `outcome_offer` becomes a placement; created unverified |

`request_referral` rules: student role; the post is visible; the person is a candidate; the file is the student's own PDF or DOCX in `user-files` with `scan_status` `pending` or `clean` (your decision: infected is refused); no duplicate; at most 3 open requests (requested, referred, interview); message up to 500 characters.

## Referral move table, as built

| From | To | Who |
|---|---|---|
| requested, referred, interview | withdrawn | student |
| requested | referred, declined | alumnus |
| referred | interview, outcome_rejected | either |
| interview | outcome_offer, outcome_rejected | either |
| declined, withdrawn, outcome_offer, outcome_rejected | anything | nobody |

Every other move is refused with `invalid_transition`. A person who is not part of the request gets `not_found`. The history row, `updated_at` and the notification to the other person are written in the same call.

## Policies and grants

- RLS on every new table. No client writes any F4 table directly (checked by tests): moderation, `scam_score`, status and history change only inside functions.
- `opportunities` base table: staff read only. Everyone else reads `opportunities_public` (approved, open, before the deadline, no `scam_score`, no poster id, `apply_email` only for active members) or the functions above. The view is closed to `anon`.
- `referral_requests` and history: only the student and the alumnus of that request (staff read neither).
- `scam_patterns`: staff can add, change and delete keyword patterns. `scam_signals` (weights) are fixed.
- Resumes: the alumnus gets a storage read policy for that one file, only while the request is open. At a final status the link stops working.
- `alumni_open_to`: a person manages their own row; there is no screen for it yet.

## Scam rules

Weights are fixed: upfront fee 0.4, chat app only 0.2, unverified company 0.15, sensitive data 0.3, pressure 0.1, too good 0.15. The sum is capped at 1. At 0.6 or more a pending or approved post becomes `flagged` and shows first in the staff queue. The score is a hint, never proof. Keyword lists are rows in `scam_patterns` (English and Bangla).

The six fake test posts and their scores:

| Post | Score | Result |
|---|---|---|
| 1 Clean, English, known company | 0.000 | pending |
| 2 Clean, English, unknown company | 0.150 (unverified company) | pending |
| 3 Clean, Bangla, unknown organization | 0.150 (unverified company) | pending |
| 4 Scam-like, English (fee, NID, WhatsApp, pressure, daily earnings) | 1.000 | flagged |
| 5 Scam-like, English (deposit, passport, OTP, pressure) | 1.000 | flagged |
| 6 Scam-like, Bangla (fee, NID, WhatsApp, pressure, daily income) | 1.000 | flagged |

## Test results (last run)

- `supabase test db`: 423 passed (81 are new for F4). `supabase db lint`: no schema errors. `check_rls.sql`: 0 rows.
- `flutter analyze`: no issues. `flutter test`: 270 passed. `check_layers.sh`: layers ok.

## Decisions I made (to confirm)

1. Resume check accepts `pending` or `clean` (your decision). The spec said `clean` only.
2. Both `ocsar_staff` and `admin` can change the posting setting (the spec says "staff" and "admin" in two places).
3. `hold` keeps the post `pending` and in the queue and records who looked. The status list has no separate "held" value.
4. A change to the organization also sends an approved post back to review (the spec lists title, description, link, email). The scam rules read the organization.
5. Limit of 5 posts per 24 hours per person (not in the spec), to slow spam.
6. Only an alumnus or staff can tick "I can give referrals". A student cannot promise referrals.
7. `OpportunityError` has a sixth case, `Unknown`, as in the forum.
8. Link rule also refuses user info (`https://name@host`) and one-label hosts such as `localhost`.
9. Share links use `APP_BASE_URL`; the real public address is not decided (ASSUMPTION).

## Not done, or to review

- No screen where an alumnus turns on "offers referrals" in `alumni_open_to`. The table accepts the row; there is no UI. Until then only the poster path produces candidates.
- No staff screen to edit scam keywords (staff can do it in the table with the right role; no UI).
- No "mark as reported" notice for staff when one post collects reports other than in the queue.
- Posts do not auto-expire in the list beyond the deadline filter (they simply leave the view).
- Notifications are rows in the app; no push or email.
- Bangla strings are drafts.
- Not clicked through in a browser or on an emulator.

## Part B (AI), follow-ups that need the AI service from P5

Embedding-based fit score; AI scam review that can only raise the score; AI extraction of requirements from a pasted description; `opportunity_matches` notifications. The table `opportunity_matches` exists and is empty.
