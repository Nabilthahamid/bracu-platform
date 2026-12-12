# Classroom L5: attendance, progress, staff counts, end of term

Status: built on branch `feature-l5-reports`, approved by OCSAR (owner confirmed on 2026-12-12). Migration 0029.
Attendance and progress are student education records (retention and access: to confirm with a lawyer).

## What it does
- **Attendance.** A teacher or ta opens a session for 1 to 120 minutes (one open session per class). A 5-character code is shown only to them. A student types the code to mark themself present. A teacher or ta can set present, late, excused or absent by hand (audited). A closed session counts an unmarked student as absent. ASSUMPTION: code plus a short window is enough for a pilot; it does not prove the student is in the room.
- **Progress.** `my_summary` (student, own), `student_progress` and `class_summary` (teacher or ta). Counts submitted work, the average of **published** grades only, attendance of closed sessions, lessons done.
- **Staff counts.** `staff_counts` returns counts only (no names, no grades). A number under 5 is returned as null and shown as "fewer than 5".
- **End of term.** `end_of_term` (teacher or staff) archives the class, marks queued reminder jobs for it as done, closes open sessions and queues `archive_cleanup`. The cleanup is non-destructive: it only writes an audit line with counts. Nothing is deleted without an OCSAR decision.

## Functions and who may call them (SECURITY DEFINER, empty search_path)
| Function | Caller |
|---|---|
| `open_attendance`, `close_attendance`, `set_attendance`, `attendance_sessions_of`, `attendance_roster` | teacher or ta (class not archived for writes) |
| `mark_attendance`, `my_attendance`, `my_summary` | student members; teachers and ta use the other functions |
| `student_progress`, `class_summary` | teacher or ta |
| `staff_counts` | staff |
| `end_of_term` | class teacher or staff |
| `run_archive_cleanup` | pg_cron only (hourly) |

## Flutter
`report_models.dart`, `report_repository.dart`, `report_controllers.dart`; views `attendance_screen`, `progress_screen`, `staff_counts_screen`. Class menu: Attendance, Progress, End of term. Staff hub: Classroom numbers (`/staff/classroom`).

## Tests
pgTAP `supabase/tests/0018_l5_reports.test.sql`; Flutter `test/features/classroom/report_test.dart`.

## Not done / open
- Calendar and CSV export already exist from L2 (`my_upcoming`, gradebook export); no new calendar screen was added in L5.
- No per-student attendance export.
- Attendance code is not rate-limited per student beyond the short window (ASSUMPTION for the pilot).
- Retention of attendance and the cleanup rule: to confirm with OCSAR and a lawyer.
