# Classroom L1: classes, join code, announcements, materials

**Planned addition, not yet approved by OCSAR (to confirm with OCSAR).** L2 to L5 (assignments, quizzes, AI, reports) are not built. Branch `feature-l1-classes`, migrations 0022 and 0023.

Staff approve each teacher. A teacher creates a class and gets an 8-character join code. Students join with the code, read announcements and published materials, and are notified of new posts. A person who has not joined sees nothing. Status: written and committed; **not yet run** (the Supabase CLI, Docker and Flutter were not available when this was written, so no check has been executed).

## How it fits together

```
View (views/) -> Controller (controllers/) -> ClassroomRepository -> Supabase (tables read under RLS, SQL functions for every write)
```

Rules in SQL, not in the app: `is_class_member`, `is_class_teacher`, `is_class_writer` are used by every policy. Clients get SELECT only. `join_code` and `join_enabled` are not even readable as columns; a teacher gets them from `my_classes()`. A wrong code is **returned** by `join_class` (not raised) so the failed try is saved; the 11th try in an hour raises `rate_limited`.

## Database

| File | What it adds |
|---|---|
| `0022_l1_classes_tables.sql` | Role `teacher`; tables `courses`, `classes`, `class_members`, `class_announcements`, `class_materials`, `teacher_requests`, `class_join_attempts`; helpers; RLS and policies; private bucket `class-files` and its storage policies. (`announcements` already belongs to F10, hence `class_announcements`.) |
| `0023_l1_classes_functions.sql` | All write functions and `my_classes`, `class_people`, `mark_class_seen`, file registration and file key lookup. |

### Functions and who may call them (all SECURITY DEFINER, empty search_path)

| Function | Caller |
|---|---|
| `request_teacher_role`, `my_teacher_request` | any active user |
| `pending_teacher_requests`, `staff_review_teacher_request` | staff (approve grants the role and writes `log_audit`; reject needs a reason; the user is notified) |
| `create_class` | users with the `teacher` role; makes the code and adds the teacher as member |
| `reset_join_code`, `set_join_enabled`, `set_member_role`, `remove_member` | the class teacher (`set_member_role` makes a ta; `remove_member` cannot remove a teacher or oneself) |
| `join_class` | any active user who is not a teacher; 10 wrong codes per hour |
| `leave_class` | a non-teacher member (may join again; someone the teacher removed may not) |
| `post_announcement`, `edit_announcement`, `delete_announcement` | teacher or ta; notifies active students (type `announcement`, link `/classes/:id`) |
| `add_material`, `publish_material`, `delete_material` | teacher or ta; link must be https; a file must be the caller's own, in `class-files`, `scan_status = 'clean'`; publishing notifies students (type `class_material`) |
| `register_class_file`, `class_material_file_key` | teacher or ta (register); members who may see the material (key, then a 60-second signed link) |
| `archive_class` | the teacher or staff; read-only afterwards; logged |
| `my_classes`, `class_people`, `mark_class_seen` | members |

## Flutter (`apps/app/lib/features/classroom/`)

| File | Layer | What it does |
|---|---|---|
| `models/classroom_models.dart` | Model | `ClassRoom`, `ClassMember`, `Announcement`, `ClassMaterial`, `TeacherRequest`, `PendingTeacherRequest`, drafts. Plain immutable classes (see decisions). |
| `models/class_error.dart` | Model | Sealed `ClassError`: NotAllowed, InvalidCode, TooManyTries, NotFound, Archived, Invalid(field), Network, Unknown. |
| `repositories/classroom_repository.dart` | Model | The only Supabase caller; `mapClassError`. |
| `controllers/classroom_controllers.dart` | Controller | MyClasses, JoinClass, ClassDetail (one per class id), Announcement, Material, TeacherRequest, TeacherApproval. |
| `views/my_classes_screen.dart` | View | Teaching and Enrolled tabs; Create button and Teaching tab only with the teacher role. |
| `views/join_class_screen.dart`, `create_class_screen.dart` | View | Enter a code; create a class. |
| `views/class_home_screen.dart`, `people_screen.dart` | View | Announcements, Materials, People tabs; teacher sees code, switch, archive. |
| `views/announcement_compose_screen.dart`, `material_add_screen.dart` | View | Post; add a link, text or file. |
| `views/request_teacher_screen.dart`, `teacher_approval_queue_screen.dart` | View | Ask to become a teacher; staff queue. |

Routes: `/classes`, `/classes/join`, `/classes/new`, `/classes/teacher-request`, `/classes/:id` (+ `/announce`, `/material`), `/staff/teachers`. Home hub tiles: Classes, Join a class; staff tile: Review teacher requests.

## Tests

`supabase/tests/0014_l1_classes.test.sql` (pgTAP) and `apps/app/test/features/classroom/classroom_test.dart`.

## Not in L1

Assignments, grades, quizzes, AI, attendance, email, parent access.
