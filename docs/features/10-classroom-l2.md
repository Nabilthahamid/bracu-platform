# Classroom L2: assignments, exams, grades, reminders, gradebook

**Planned addition, not yet approved by OCSAR (to confirm with OCSAR).** L3 to L5 are not part of this document. Branch `feature-l2-assignments`, migrations 0024 and 0025.

A teacher or TA posts an assignment with a due date, optional rubric and late rules. Students submit text or files. The teacher grades, then publishes. A student sees a grade only after it is published. Exams are scheduled by the teacher; scores are entered by hand and published the same way. Status: written and committed; **not yet run** (the Supabase CLI, Docker and Flutter were not available, so only `scripts/check_layers.sh` has been executed).

## Rules held in SQL, not in the app
- Late or on time is decided by the server clock inside `submit_assignment`. The phone's clock is never used.
- `grades` has one writer: `grade_submission`. It checks 0 <= points <= max, applies the late penalty only when the teacher asks for it, and writes `log_audit` with the old and new points.
- RLS: a student reads only their own submission, only their own published grade, only their own published exam score. A draft assignment is hidden from students. Teacher and TA of the class read all of that class.
- A class average is shown only when at least 3 grades are published.
- A submission file is served to the student and the class teacher or ta by a signed link that lasts 60 seconds. It is not scanned for viruses (removed in migration 0032).

## Functions and who may call them (SECURITY DEFINER, empty search_path)
| Function | Caller |
|---|---|
| `create_assignment`, `update_assignment`, `publish_assignment`, `close_assignment`, `delete_assignment` | teacher or ta of a class that is not archived |
| `register_submission_file`, `submit_assignment`, `my_submission` | the student who is a member |
| `assignment_submissions`, `submission_files_of`, `submission_file_key`, `grade_submission`, `publish_grades`, `return_submission` | teacher or ta |
| `create_exam`, `update_exam`, `record_exam_scores`, `publish_exam_scores` | teacher or ta |
| `my_gradebook`, `my_upcoming` | members (own rows only) |
| `class_gradebook`, `export_gradebook_csv` | teacher or ta |
| `staff_grade_audit` | staff (reads the audit trail of grade changes) |
| `send_class_reminders` | pg_cron each minute; no client call |

Reminders reuse the `jobs` queue: 24 h and 1 h before a due date, 48 h and 2 h before an exam. Closing or deleting cancels the jobs; moving a date reschedules them. Notifications respect the user's notification preferences (`notify_pref`).

## Flutter (`apps/app/lib/features/classroom/`)
Model `assignment_models.dart`, `assignment_error.dart`; repository `assignment_repository.dart` (one class, three interfaces: assignments, exams, gradebook); controllers `assignment_controllers.dart`; views `assignments_tab`, `assignment_detail_screen`, `assignment_editor_screen`, `grading_screen`, `exams_tab`, `score_entry_screen`, `gradebook_screen`, `upcoming_screen`. Routes under `/classes/:id/...` and `/upcoming`.

## Tests
- pgTAP: `supabase/tests/0015_l2_assignments.test.sql`.
- Flutter: `test/features/classroom/assignments_test.dart` (error mapping, editor checks, submit rules, grading points, gradebook pivot, exam scores, hidden grade, disabled submit).

## Not done / open
- No notification-preferences screen exists in the app, so the new types cannot be switched off there yet (the table and `notify_pref` support it).
- Uploaded files are not scanned for viruses (owner's decision, 2026-12-11).
- Retention of grades and submissions is undecided (to confirm with a lawyer).
