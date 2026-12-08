# Classroom L3: lessons and quizzes

**Planned addition, not yet approved by OCSAR (to confirm with OCSAR).** Branch `feature-l3-quizzes`, migrations 0026 and 0027.

A teacher organises lessons into modules (text or an https link; files stay under Materials). A teacher builds a question bank (multiple choice, true/false, short answer), then makes a timed quiz from it. A student starts an attempt, answers within the time, and submits. Multiple choice and true/false are marked exactly by the database; short answers wait for the teacher. Status: written, committed and **checked**: `flutter analyze` clean, `flutter test` 465 pass, `supabase db reset` applies, `supabase test db` 920 pass (16 files), RLS check returns 0 rows.

## Rules held in SQL
- The correct answer lives in `quiz_questions.correct`. Only a teacher or ta of the class can read that table. A student gets questions from `attempt_questions()`, which has no answer column; a test checks that a unique marker in `correct` and `explanation` never appears in what a student receives.
- `due_at` is set by the server (start + duration, never after `closes_at`). `save_answer` refuses after `due_at` (error `closed`). The phone clock only draws the countdown.
- An attempt that runs out without a submit is finished by `expire_attempts()` (pg_cron each minute), using the answers saved before `due_at`.
- Points columns of `quiz_attempts` are not granted to clients. A student sees a score only through `my_attempts` / `review_attempt`, and only after the result is published. A quiz with no short questions is final and published at once.
- A student sees the correct answers in a review only if the teacher turned on `show_answers` and the quiz is closed or past its closing time.
- A question that has answers cannot be edited (`in_use`); a quiz that has attempts cannot be edited or deleted (`has_attempts`).
- Changing a short-answer grade writes `log_audit('quiz_grade_set')` with old and new points.
- Quiz scores (best published attempt) now appear in `my_gradebook`, `class_gradebook`, the CSV export and `my_upcoming`.

## Functions and who may call them (SECURITY DEFINER, empty search_path)
| Function | Caller |
|---|---|
| `create_module`, `delete_module`, `add_lesson`, `publish_lesson`, `delete_lesson` | teacher or ta, class not archived |
| `mark_lesson_done`, `my_progress` | student members (own rows) |
| `add_question`, `update_question`, `delete_question` | teacher or ta |
| `create_quiz`, `update_quiz`, `set_quiz_items`, `publish_quiz`, `close_quiz`, `delete_quiz` | teacher or ta |
| `start_attempt`, `attempt_questions`, `save_answer`, `submit_attempt`, `my_attempts` | student members; a teacher or ta cannot take their own quiz |
| `review_attempt` | the student (published result only) or a teacher or ta (everything) |
| `quiz_attempts_of`, `grade_short_answer`, `publish_quiz_results` | teacher or ta |
| `expire_attempts` | pg_cron only |

Notifications: `lesson_new`, `quiz_new` (to students), `quiz_result` (preference-aware).

## Flutter
Models `quiz_models.dart`; repository `quiz_repository.dart`; controllers `quiz_controllers.dart`; views `lessons_screen`, `question_bank_screen`, `quizzes_screen`, `quiz_editor_screen`, `quiz_detail_screen`, `attempt_screen`, `review_screen`. Routes under `/classes/:id/lessons|questions|quizzes|quiz/new`. Two new icons in the class header.

## Tests
- pgTAP `supabase/tests/0016_l3_quizzes.test.sql` (52 checks).
- Flutter `test/features/classroom/quiz_test.dart` (31 tests).

## Not done / open
- No reminder is sent before a quiz opens or closes (L2 had assignment and exam reminders).
- Quiz questions cannot be edited in the app after creation (the SQL function exists).
- A quiz cannot be edited in the app after creation (the SQL function exists).
- Lesson files: use Materials. Lessons carry text or a link only.
- Quiz answers and scores: retention is undecided (to confirm with a lawyer).
