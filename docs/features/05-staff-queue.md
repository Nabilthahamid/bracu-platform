# Feature: Staff verification queue

Route `/staff/verifications`. Opened from the tile `hubStaffQueue` on the account page. **The tile is shown only to people with the `ocsar_staff` or `admin` role.**

## What staff do
- See people waiting for manual verification: name, email, how they asked (BRACU email, alumni record, manual review), and any note.
- Type an optional note, then press **Approve** or **Reject**. The person leaves the queue and "Decision saved." appears.
- If nobody is waiting: "Nothing waiting."
- Anyone else who opens the address sees "This page is for OCSAR staff."

## How the parts connect
```
StaffQueueView -> StaffController -> SupabaseStaffRepository -> verifications (read, staff RLS)
(rows, buttons)   (load, review)      (the only Supabase caller)   rpc review_verification (decision)
      \-> myRolesProvider -> StaffRepository.myRoles() -> user_roles (decides what to show)
```

## Files
| Layer | File | Job |
|---|---|---|
| Model | `features/staff/models/staff_models.dart` | `PendingVerification`, `StaffState`, `hasStaffRole(roles)`. |
| Model | `features/staff/repositories/staff_repository.dart` | `myRoles`, `pendingVerifications` (joins the person's name and email), `review` (calls the SQL function). |
| Controller | `features/staff/controllers/staff_controller.dart` | `myRolesProvider`, `load`, `review` (reloads the queue after a decision). |
| View | `features/staff/views/staff_queue_view.dart` | Role check, queue rows with note field, Approve and Reject. |
| Shared | `core/widgets/verification_text.dart` | Method names, shared with the verification page. |
| Wiring | `core/router/app_router.dart`, `features/auth/views/account_view.dart` | Protected route; tile only for staff. |
| Tests | `test/features/staff/staff_test.dart`, `test/helpers/fake_staff_repository.dart` | 13 tests: role check, model parsing, controller, tile visibility, approve, reject, empty queue, non-staff. |

## Where the rules really live
Hiding the tile is only for convenience. The database decides: `review_verification` raises "staff only" for anyone else and writes an audit-log row. Checked live against the local database: a student was refused, staff approval set the status to `approved` with the note, and one audit row was written.
