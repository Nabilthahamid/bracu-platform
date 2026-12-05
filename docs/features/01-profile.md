# Feature 1: My profile (education, work, skills)

Route `/profile` (login required). Opened from the tile on the account hub (`/account`).

## How the three MVC parts connect

```
ProfileView  (View)        shows fields, buttons, messages; no logic
    │ ref.watch / ref.read(profileControllerProvider)
    ▼
ProfileController (Controller)   validates input, holds ProfileState, calls the repository
    │ ref.read(profileRepositoryProvider)
    ▼
SupabaseProfileRepository (Model layer)   the only code that talks to Supabase
    │ PostgREST (RLS decides what is allowed)
    ▼
Postgres tables: profiles, education_entries, work_entries, user_skills, skills
```

Rules enforced by `scripts/check_layers.sh`: a View never imports a repository or `supabase_flutter`; a Controller never imports a widget.

## Files

### Model (data and database access)
| File | Job |
|---|---|
| `lib/features/profile/models/profile_models.dart` | Immutable data classes: `Profile`, `EducationEntry`, `WorkEntry`, `Skill`, `UserSkill`, `ProfileVisibility` (maps to the DB strings), `ProfileState` (what the screen shows), `ProfileFieldError`. `fromRow` turns a database row into an object. |
| `lib/features/profile/repositories/profile_repository.dart` | `ProfileRepository` (interface) and `SupabaseProfileRepository`. Loads and saves the profile, adds and deletes education, work and skills. Maps database errors to `DataException`. Exposes `profileRepositoryProvider`. |
| `lib/core/errors.dart` | `DataFailure` enum (permissionDenied, notFound, invalidInput, network, unknown), `DataException`, `mapDataError` (Postgres code to failure). Shared by every feature. |

### Controller (state and rules for the screen)
| File | Job |
|---|---|
| `lib/features/profile/controllers/profile_validators.dart` | Pure checks: headline and bio length, batch year range, links must be `https://`, education dates in order. Returns a `ProfileFieldError`, never text. |
| `lib/features/profile/controllers/profile_controller.dart` | `ProfileController` (Riverpod Notifier): `load`, `save`, `addEducation`, `deleteEducation`, `addWork`, `deleteWork`, `addSkill`, `removeSkill`, `clearMessages`. Validates first, then calls the repository, then updates `ProfileState`. `clockYearProvider` makes the current year testable. |

### View (screens)
| File | Job |
|---|---|
| `lib/features/profile/views/profile_view.dart` | The page: headline, bio, batch, LinkedIn, GitHub, visibility, Save, alumni badge, success and error banners. |
| `lib/features/profile/views/education_section.dart` | Education list and the add dialog. |
| `lib/features/profile/views/work_section.dart` | Work list and the add dialog. |
| `lib/features/profile/views/skills_section.dart` | Skill chips, catalogue picker, level picker. |
| `lib/features/profile/views/profile_messages.dart` | Turns a `ProfileFieldError` into translated text. |
| `lib/core/widgets/failure_text.dart` | Turns a `DataFailure` into translated text. |

### Wiring
| File | Change |
|---|---|
| `lib/features/auth/views/account_view.dart` | Now the hub: tile `hubProfile` goes to `/profile`. |
| `lib/core/router/app_router.dart` | Added `/profile`; it is a protected path. |
| `lib/l10n/app_en.arb`, `app_bn.arb` | New strings in both languages. |

### Tests
| File | Covers |
|---|---|
| `test/core/errors_test.dart` | Database error code mapping. |
| `test/features/profile/profile_validators_test.dart` | Every validation rule. |
| `test/features/profile/profile_controller_test.dart` | Controller with `FakeProfileRepository`. |
| `test/features/profile/profile_view_test.dart` | Hub to profile, save, bad link, add education, add skill, login required. |
| `test/helpers/fake_profile_repository.dart` | In-memory repository for tests. |

## Where the rules really live
The app checks input only to give friendly messages. Who may read or change a profile is decided by Row Level Security in the database (`supabase/migrations/..._0001_identity_core.sql`, `..._0004_profile_graph.sql`), so the app cannot bypass it.

## Check results
`flutter analyze`: no issues. `flutter test`: 86 passed. `check_layers.sh`: ok.
