# Feature 3: Verification and alumni record claim

Route `/verify` (login required). Opened from the tile `hubVerify` on the account hub.

## What the person can do
- See their verification records: method (BRACU email, alumni record, manual review) and status (pending, approved, not approved).
- Claim an alumni record by pasting the one-time code OCSAR sent them.

## How the parts connect
```
VerifyView -> VerificationController -> SupabaseVerificationRepository -> table verifications (read)
(list, code box)  (empty-code check,       (the only Supabase caller)      function claim_alumni_record (rpc)
                   refresh after claim)
```

## Files
| Layer | File | Job |
|---|---|---|
| Model | `features/verification/models/verification_models.dart` | `VerificationRecord`, `ClaimFailure` (invalidToken, differentEmail, notActive, empty, network, unknown), `VerificationState`. |
| Model | `features/verification/repositories/verification_repository.dart` | `myVerifications` (reads own rows), `claimRecord` (calls the SQL function), `mapClaimError` (database message to `ClaimFailure`), `ClaimException`. |
| Controller | `features/verification/controllers/verification_controller.dart` | `load`; `claim` trims the code, refuses an empty one without calling the server, reloads the list on success. |
| View | `features/verification/views/verify_view.dart` | Status list, code field, Claim button, translated error or success message. |
| Shared | `core/errors.dart`, `core/widgets/failure_text.dart` | Error mapping and text. |
| Wiring | `core/router/app_router.dart`, `features/auth/views/account_view.dart` | `/verify` route (protected), hub tile. |
| Tests | `test/features/verification/verification_test.dart`, `test/helpers/fake_verification_repository.dart` | Error mapping, 5 controller tests, 3 screen tests. |

## Where the rules really live (database)
`claim_alumni_record(p_token)` in migration `0005_identity_functions`:
- OCSAR staff import alumni with `import_alumni_batch`. It returns each plain code once and stores only a sha256 hash.
- A code works once, and only for the email it was issued to; the account must be active (sign-up no longer needs an email confirmation, see migration 0014).
- On success the record is linked, the alumni role and an approved verification are recorded.
The app cannot bypass this: it only calls the function and shows the result.
