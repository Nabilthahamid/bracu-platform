# Profile builder (Edit Profile)

Status: built and tested locally. Bangla text is a draft (to be read by a native speaker). Not clicked through in a browser or emulator.

## Sections (11)
personal, contact, career objective + open to, education, training and certificates, employment, skills, languages, projects, references, CV upload. Each has its own edit screen at `/profile/edit/<section>`; `/profile` shows the photo, name, completeness bar and cards; `/members/:id` shows another member.

## Database
| Migration | Content |
|---|---|
| `0009_profile_builder_tables` | New profile columns and limits, `profiles_select` owner/staff only, education/work extra columns, trigger that clears "verified" when a verified entry is edited, 5 new tables (training, language, project, reference, field visibility) with RLS, list-size limit triggers, view `profiles_public`. |
| `0010_profile_builder_functions` | `profile_completeness_of`, `get_profile_completeness`, `get_my_profile_bundle`, `get_member_profile`, `register_profile_file`, `verify_education` (staff only). |
| `tests/0008_profile_builder.test.sql` | 42 pgTAP tests: isolation, hidden fields, references private, no client-set verified columns, completeness score. |

Other members read profiles only through `profiles_public` / `get_member_profile`, which drop hidden fields. References are visible to the owner and staff only. The CV is in the private bucket and opened only by a 60-second signed link. No national ID or passport is stored.

## Flutter (`apps/app/lib/features/profile/`)
- `models/`: freezed Profile, Education, Employment, Training, Skill/UserSkill, LanguageSkill, Project, Reference, FieldLevel, ProfileBundle, states, `ProfileFieldError`.
- `repositories/profile_repository.dart`: the only Supabase caller. Reads use one RPC; writes touch the person's own rows; files go through `register_profile_file`.
- `controllers/`: `ProfileController` (personal, contact, objective, visibility, photo), `SectionListController<T>` base with Education/Employment/Training/Languages/Projects/References controllers, `SkillsController`, `CompletenessController`, `CvUploadController`, `MemberProfileController`, `profile_validators.dart`.
- `views/`: ProfileScreen, MemberProfileScreen, 11 edit screens, shared scaffolds, visibility picker, verified badge (shown only when staff verified).
- Resume (CV autofill) is unchanged: `features/resume/` still uses `getMyProfile`, `saveProfile`, `addEducation`, `addWork`, `addSkill`.

## Checks (last run)
`flutter analyze`: no issues. `flutter test`: 214 passed. `check_layers.sh`: layers ok. `supabase test db`: 228 passed. `db lint`: no schema errors. `check_rls.sql`: 0 rows.

## Not done / to decide
- No staff screen for `verify_education` (function and tests exist).
- Bangla strings are drafts.
- CV autofill speed: unchanged. About 2 to 4 s with the model warm, about 79 s on the first call after the model unloads (keep_alive is 12 h). The 5 s target holds only when warm. No automatic timing test (it needs the local model).
- No virus scan on uploads (your decision).
- Company on a job is free text (decision 5 unanswered).
