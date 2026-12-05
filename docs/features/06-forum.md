# Feature 6: Q&A forum

Verified members ask questions, answer, comment, vote and report. Staff moderate. A question can be anonymous: other members never see who asked, and staff can see it only through a logged action.

Status: built and tested locally. Bangla text is a draft and needs a native reader (to confirm).

## How it fits together (MVC)

```
View (views/)  ->  Controller (controllers/)  ->  Repository (repositories/)  ->  Supabase
 widgets            Riverpod Notifier              the only Supabase caller        views + SQL functions
```

A View imports its controller, shared widgets and models, never a repository or `supabase_flutter`. `scripts/check_layers.sh` fails the build if that breaks (last run: `layers ok`).

### Files, one by one (`apps/app/lib/features/forum/`)

| File | Layer | What it does | Connected to |
|---|---|---|---|
| `models/tag.dart` | Model | A topic label. Parses a `tags` row. | `Question`, `AskState` |
| `models/question.dart` | Model | One row of `questions_public`: title, body, score, answer count, author name/role (null when anonymous), `isMine`, `myVote`, tags. | list, detail |
| `models/answer.dart` | Model | One row of `answers_public`. | detail |
| `models/comment.dart` | Model | One row of `comments_public`. | detail |
| `models/forum_report.dart` | Model | One reported item in the staff queue: text, count, reasons. No author. | moderation |
| `models/forum_error.dart` | Model | Sealed `ForumError`: `RateLimited`, `NotAllowed`, `NotFound`, `Invalid(reason)`, `NetworkProblem`, `Unknown`. | repository throws, controllers keep, views translate |
| `models/forum_states.dart` | Model | The four screen states plus the enums `QuestionSort`, `AskIssue`, `ForumNotice`. | controllers |
| `repositories/forum_repository.dart` | Model | `ForumRepository` (interface), `SupabaseForumRepository`, `mapForumError`. Reads the three views and `tags`; every write is an RPC. | controllers; tests swap in a fake |
| `controllers/forum_list_controller.dart` | Controller | Tabs, search, tag filter, paging (20 per page); drops a response that arrives after the filters changed. | `ForumHomeScreen` |
| `controllers/ask_controller.dart` | Controller | Live title/body/tag checks, then `post_question`. | `AskQuestionScreen` |
| `controllers/question_detail_controller.dart` | Controller | One question: load, vote (same vote twice takes it back), accept, answer, comment, edit, delete, report. One instance per question id. | `QuestionDetailScreen` |
| `controllers/moderation_controller.dart` | Controller | Queue, dismiss/remove/restore, reveal author, tags. | `ModerationQueueScreen` |
| `views/forum_home_screen.dart` | View | Newest/Top/Unanswered tabs, search, tag chips, endless list, empty state, retry. | list controller |
| `views/ask_question_screen.dart` | View | The form, the anonymous switch with its explanation, no private option. | ask controller |
| `views/question_detail_screen.dart` | View | Question, accepted answer first, answers, comments, answer box. Accept only for the asker. | detail controller |
| `views/moderation_queue_screen.dart` | View | Staff only. Reports, logged reveal, tags. A student sees "staff only" and no call is made. | moderation controller, `myRolesProvider` |
| `views/question_tile.dart` | View | One list row. | home screen |
| `views/author_line.dart` | View | Name, Alumni badge, date. "Anonymous" when there is no name. | tile, detail |
| `views/vote_column.dart` | View | Up, score, down. Disabled on your own post. | detail |
| `views/comment_section.dart` | View | Comments under one question or answer, plus the add box. | detail |
| `views/content_menu.dart` | View | The "..." menu: Edit and Delete on yours, Report on others'. | detail |
| `views/report_dialog.dart` | View | Reason picker (scam, spam, harassment, wrong info, other) and delete confirmation. | detail |
| `views/forum_error_text.dart` | View | `ForumError` to translated text. | all screens |

Other files touched: `core/router/app_router.dart` (routes `/forum`, `/forum/ask`, `/forum/:id`, `/staff/moderation`; all need sign-in; `/forum/ask` is listed before `/forum/:id`), `features/auth/views/account_view.dart` (tiles `hubForum`, and `hubModeration` for staff), `l10n/app_en.arb` and `app_bn.arb`, `core/theme/app_theme.dart` and `assets/fonts/NotoSansBengali.ttf` (Bengali fallback font, SIL OFL 1.1).

### Database (`supabase/`)

| Migration | Content |
|---|---|
| `0007_forum_tables.sql` | Enums, tables (`tags`, `questions`, `question_tags`, `answers`, `comments`, `votes`, `content_reports`), search column and GIN index, 5-tag trigger, RLS on all seven, column-level grants, the views `questions_public`, `answers_public`, `comments_public`. |
| `0008_forum_functions.sql` | The functions below. |
| `seed.sql` (appended) | 18 tags, 10 fake questions (3 anonymous, 2 Bangla), 4 answers, 2 comments. |
| `tests/0007_forum.test.sql` | 59 pgTAP tests. |

`bracu_platform_v2.dbml` was updated in the same commit as 0007.

## Functions and who may call them

All are `SECURITY DEFINER` with `search_path = ''`. "Member" means a signed-in user whose status is `active`.

| Function | Caller | Limits and rules |
|---|---|---|
| `post_question(title, body, tag_ids, is_anonymous)` | member | 10 per rolling 24 h; title 10 to 250; body up to 10000; up to 5 active tags |
| `post_answer(question_id, body)` | member | 30 per 24 h; up to 10000; notifies the asker (no name) |
| `post_comment(target_kind, target_id, body)` | member | 60 per 24 h; up to 1000; on a question or answer |
| `cast_vote(target_kind, target_id, value)` | member | 1, -1 or 0; not your own post; returns the new score |
| `accept_answer(question_id, answer_id)` | the asker only | replaces the earlier choice; status becomes `answered` |
| `edit_content(kind, id, new_body)` | the author only | sets `edited_at` |
| `delete_content(kind, id)` | the author only | soft delete; deleting the accepted answer reopens the question |
| `report_content(kind, id, reason, detail)` | member, not the author | one report per person per item; 3 different people flag it |
| `search_questions(query, tag_id, sort, limit, offset)` | member | `newest`, `top`, `unanswered`; limit capped at 20; reads through `questions_public` |
| `my_questions()` | member | your own items that are no longer public (flagged, removed, deleted) |
| `staff_report_queue(status)` | staff | reported text, never the author |
| `staff_resolve_report(report_id, action, note)` | staff | `dismiss`, `remove`, `restore`; writes an audit row |
| `staff_reveal_author(question_id)` | staff | always writes an audit row |
| `staff_manage_tag(name, is_active)` | staff | creates or retires a tag; audit row |
| `forum_fail`, `forum_member`, `forum_visible_question`, `forum_recompute_score`, `forum_question_visible` | internal | not callable by clients, except `forum_question_visible` (read-only check) |

Errors are plain keys in the message (`not_allowed`, `not_found`, `rate_limited`, `invalid_<reason>`), which the repository maps to `ForumError`.

## Policies and grants

- RLS is on for all seven tables. `scripts/check_rls.sql` returns 0 rows.
- `tags`: members read active tags, staff read all. No client writes.
- `questions`, `answers`, `comments`, `question_tags`: only staff pass RLS. Ordinary members get 0 rows.
- On those tables the `author_id` column is not granted to anyone, staff included, so even staff cannot select it. The only door is `staff_reveal_author`, which is logged.
- `votes`: you read only your own rows.
- `content_reports`: staff read; `reporter_id` is not granted to anyone.
- No table accepts a client insert, update or delete. The score, status and moderation columns change only inside the functions.
- The three views run as their owner and filter themselves: active member, `moderation = 'approved'`, not deleted, public. They are closed to `anon`.

## Anonymity: every place a leak could happen, and what was checked

| Place | How it is closed | Test |
|---|---|---|
| Question view columns | `author_id`, `author_name`, `author_role` are null when anonymous | yes |
| Time of posting | rounded to the day for anonymous items | yes |
| Join or filter by author id or name | the view never holds it for anonymous questions | yes (`author_id =`, `author_name =`) |
| Base table | no author column grant, RLS staff only | yes (`42501`) |
| The asker answers or comments on their own anonymous question | the answer and comment views hide the author when it equals the asker | yes |
| Other people's answers on an anonymous question | keep their names (they are not anonymous) | yes |
| Search | `search_questions` returns the view's rows | yes |
| Notifications | no name in the text | by reading the function |
| Score and vote counts | numbers only | n/a |
| Staff queue | shows text, never the author | by reading the function |
| Reveal | staff only, audit row each time | yes |
| REST API | checked live through PostgREST as a student: anonymous author is null, base table gives `[]` or `permission denied`, the staff function is refused | manual |

Known residual risks (ASSUMPTION): a very small pilot means someone can guess an asker from the topic or writing style; ordering by day-rounded time hides exact timing but not the day; a staff member could reveal an author without good reason (the audit row is the control).

## Decisions

1. `forum_question_visible` was added as a helper for the views. It only returns a boolean.
2. Search matches word prefixes, not stems. The `simple` text-search configuration has no Bangla stemmer, and Bangla words carry suffixes (ইন্টার্নশিপ finds ইন্টার্নশিপের). The cost: the pack's `websearch_to_tsquery` operators (quotes, OR, minus) are not supported.
3. The queue function `staff_report_queue` was added; the pack named the actions but not how staff list reports.
4. `ForumError` has a sixth case, `Unknown`, for errors that fit none of the five.
5. The answer view hides the asker's identity on their own answers to an anonymous question, as above.
6. Daily limits are rolling 24 hours and count deleted posts.
7. Screens are named `*_screen.dart` after the pack; earlier features use `*_view.dart`.

## Not done, or to review

- Bangla strings are drafts. A native reader should check them.
- No UI for `my_questions()` (the function and tests exist).
- No UI for editing a question title; edit changes the body only.
- Tag retire/activate is in the moderation screen; a retired tag stays on old questions' data but is hidden from views.
- Private questions, routing to alumni and AI answers are not part of F6.
- Not clicked through in a real browser or on an Android emulator; checked by widget tests and a live REST check.
