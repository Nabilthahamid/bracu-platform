# Feature 11: Business showcase

A small shelf of member businesses. An active member (student or alumnus) lists up to 3 businesses. After staff approve, a card appears under its category. Tapping the card opens the owner's own website or page **outside the app**, after a "you are leaving the app" notice. The app only sends visitors out: no payments, orders, prices, cart, reviews, ratings, in-app chat, WebView or AI.

Status: built and tested locally (pgTAP and Flutter). **Not yet approved by OCSAR (to confirm with OCSAR).** Bangla text is a draft and needs a native reader. Not clicked through in a browser or on an emulator.

Every card says "Listed by a member, not verified by OCSAR".

## How it fits together (MVC)

```
View (views/)  ->  Controller (controllers/)  ->  Repository (repositories/)  ->  Supabase
 widgets            Riverpod Notifier              the only Supabase caller        view + SQL functions
```

A View imports its controller, shared widgets and models, never a repository or `supabase_flutter`. `scripts/check_layers.sh` last run: `layers ok`.

### Files, one by one (`apps/app/lib/features/business/`)

| File | Layer | What it does | Connected to |
|---|---|---|---|
| `models/business_error.dart` | Model | Sealed `BusinessError`: `BusinessNotAllowed`, `BusinessInvalid(field)`, `BusinessLimitReached`, `BusinessNotFound`, `BusinessNetwork`, `BusinessUnknown`. | repository throws, controllers keep, views translate |
| `models/business_models.dart` | Model | `BusinessCategory`, `BusinessListing` (a public row or an owner row), `BusinessQueueItem`, `BusinessReport`, `BusinessDraft`, `UploadedLogo`, the enums `BusinessStatus`, `BusinessReportReason`, `BusinessIssue`, and the screen states. | all |
| `repositories/business_repository.dart` | Model | `BusinessRepository` (interface), `SupabaseBusinessRepository`, `mapBusinessError`. Reads the view and `business_categories`; every write is an RPC. Uploads the logo to the private `business-logos` bucket and signs short-lived links. | controllers; tests swap in a fake |
| `controllers/business_controllers.dart` | Controller | `CategoryListController`, `BusinessListController` (scope `home`, `all` or a category id; search, city, paging; drops a stale answer), `BusinessDetailController`, `PostBusinessController` (form checks, logo upload, create or update), `MyBusinessesController`, `ReportBusinessController`, `OpenBusinessController` (the notice gate, `openBusiness`), `BusinessModerationController`, `CategoryAdminController`, `businessLogoUrlProvider`, `businessLinkLooksValid`. | the screens |
| `views/business_home_screen.dart` | View | Category tiles and the newest cards. | `/business` |
| `views/business_category_screen.dart` | View | Cards of one category (or all), with search and city filter. | `/business/category/:id` |
| `views/business_card.dart` | View | `BusinessCard`, `BusinessLogo`, `LeavingSheet`, `openBusinessLink`, `BusinessCardGrid`. | all card screens |
| `views/business_detail.dart` | View | `BusinessDetailContent`, the detail sheet and `/business/:id` page: description, city, contact only if shown, Open link, Share, Report. | cards, shared links |
| `views/business_report_dialog.dart` | View | Report reasons and detail. | detail |
| `views/post_business_screen.dart` | View | The form with a live card preview and the note "Staff review your listing before it appears." Also edits. | `/business/new`, `/business/edit` |
| `views/my_businesses_screen.dart` | View | Status chips, reject reason, Edit, Hide or Show, Delete. | `/business/mine` |
| `views/business_moderation_screen.dart` | View | Staff queue, flagged first: link host, owner, reports, Check link, Approve, Hold, Reject (reason needed). | `/staff/business` |
| `views/category_admin_screen.dart` | View | Staff: add, rename, reorder, disable, enable categories. | `/staff/business/categories` |
| `views/business_text.dart` | View | Turns errors, issues, statuses and reasons into text. | screens |

Shared code reused, not duplicated: `LinkOpener` (`core/links`), `share_service` (`businessLink`), `FilePickerService`, `StaffGate`, `NotificationBell`. A signed-out person who opens any `/business...` link sees only the sign-in screen. Dashboard tiles: Business (everyone), Review business listings and Business categories (staff).

## Database

| Migration | Content |
|---|---|
| `0020_f11_business_tables` | `business_categories` (8 seeded), `business_listings`, `business_reports`, `business_clicks`; RLS on all; the view `business_listings_public`; the private `business-logos` bucket with its storage policies; `biz_logo_visible()`. |
| `0021_f11_business_functions` | All functions below. |
| `tests/0013_f11_business.test.sql` | 158 pgTAP tests. |
| `seed.sql` (appended) | 4 fake listings (3 approved, 1 pending). |

`bracu_platform_v2.dbml` was updated in the same change (`business_reports` and `business_clicks` are new; `is_hidden` and `click_count` added; city is 80 characters).

## Functions and who may call them

All are `SECURITY DEFINER` with `search_path = ''`. "Member" = signed in and `active`. "Staff" = `ocsar_staff` or `admin`. Errors are plain keys (`not_allowed`, `not_found`, `limit_reached`, `invalid_<field>`).

| Function | Caller | Rules |
|---|---|---|
| `create_listing(...)` | member | validates every field and the link; at most 3 listings not deleted; at most 5 new in 24 hours (deleted ones count); status `pending`; notifies staff |
| `update_listing(id, ...)` | the owner | a change to name, short description, details, link or logo sends an approved, rejected or flagged listing back to `pending` |
| `set_listing_hidden(id, hidden)`, `delete_listing(id)` (soft) | the owner or staff | staff actions are audited |
| `my_listings()` | member | own rows with status, reject reason, hidden, click count |
| `register_business_logo(key)` | member | the file must be in the person's own folder, PNG or JPG, at most 2 MB (size and type read from storage) |
| `staff_review_listing(id, action, reason)` | staff | `approve`, `reject` (reason needed), `hold`; audit; notifies the owner (type `business_reviewed`, never the link) |
| `staff_business_queue()` | staff | pending and flagged, flagged first, with link host, owner name, report count and reasons |
| `staff_manage_category(action, id, name, sort)` | staff | `create`, `rename`, `reorder`, `disable`, `enable`, `delete` (only if the category never had a listing); audit |
| `report_listing(id, reason, detail)` | member, not the owner | once per listing per member; 3 different members since staff last decided flag the listing and take it out of the public view |
| `record_click(id)` | member | one count per member per listing per day; the owner's own tap adds nothing |
| `search_listings(category, text, city, page)` | member | approved and visible only; `simple` text search (Bangla and English); 20 per page; newest first |
| `biz_check_link`, `biz_check_fields`, `biz_check_logo`, `biz_visible`, `notify_*` | internal | not callable by clients |

## Link rules, as built

Enforced in SQL (`biz_check_link`, built on `opp_valid_url`), and mirrored in the form for early feedback. Spaces around the link are trimmed and the host is lowercased.

| Test link | Result |
|---|---|
| `https://example.test/shop` | allowed |
| `  HTTPS://Example.TEST/Path?Q=1  ` | allowed, saved as `https://example.test/Path?Q=1` |
| `https://www.facebook.com/fakeshop`, `https://instagram.com/fakeshop`, `https://www.linkedin.com/company/fake`, `https://www.tiktok.com/@fake`, `https://youtube.com/@fake` | allowed |
| `https://my-shop.com.bd` | allowed |
| `http://example.test` | refused |
| `javascript:alert(1)`, `data:text/html,hi` | refused |
| `https://192.168.1.10/shop` | refused (IP address) |
| `https://user:pass@example.test` | refused (user info) |
| `https://bit.ly/abc`, `tinyurl.com`, `t.co`, `goo.gl`, `cutt.ly`, `is.gd` | refused (shorteners) |
| `https://localhost/shop` | refused (host without a dot) |
| a link over 500 characters, or with a space inside, or empty | refused |

## Policies and grants

- RLS on all four tables. No client writes any business table (checked by tests): moderation, `reviewed_*`, `click_count` and `deleted_at` change only inside functions.
- `business_listings`: the owner and staff read; everyone else reads `business_listings_public` (approved, not hidden, not deleted, category active). The view is closed to `anon`, shows contact only when `show_contact` is true and the viewer is an active member, and holds no owner id, email or student id.
- Logos: private bucket, PNG or JPG, 2 MB. A member may sign the logo of a visible listing; the owner and staff may sign their own or any. Links last 2 minutes.
- No WebView: the only thing that leaves the app is the link, through `LinkOpener`.

## The leaving-the-app notice

The first time in a session a member taps a link (from a card or the detail sheet), a bottom sheet says "You are leaving the app. OCSAR does not check or guarantee this business.", shows the host in plain text, and offers Open or Cancel. `OpenBusinessController.openBusiness` refuses to count a click or open anything until the notice was confirmed once; after that the same session opens links straight away (your decision 5).

## Test results (last run)

- `supabase test db`: 683 passed (158 new for F11). `supabase db lint`: no schema errors. `check_rls.sql`: 0 rows.
- `flutter analyze`: no issues. `flutter test`: 378 passed (59 new for F11). `check_layers.sh`: layers ok.

## Decisions I made (to confirm)

1. Logo files accept `pending` or `clean` and refuse `infected`, as for resumes in F4 (your decision), because nothing sets `clean` yet.
2. Editing the details text also sends the listing back to review (you listed name, description, link, logo).
3. A flagged listing that the owner edits goes back to `pending`.
4. Reports made before staff last decided do not count again, so one approval is not undone by old reports.
5. The error classes are named `Business...` (for example `BusinessNotAllowed`) so they never clash with the opportunity errors. There is a sixth case, `BusinessUnknown`, as in the other features.
6. `business_clicks` is an extra table (not in your list) that makes the one-count-per-day rule possible.
7. Phone numbers: digits, spaces, `+`, `(`, `)` and `-`, 6 to 40 characters. Short description: 10 to 280 characters.
8. Deleted listings are kept (soft delete) for 12 months (ASSUMPTION, in the data inventory).

## Not done, or to review

- No browser or emulator click-through. No image was ever shown from the private bucket in a real browser.
- Nothing sets a logo to `clean` (no scanner yet).
- Bangla strings are drafts.
- Share links use `APP_BASE_URL` and the app's hash routing: a shared `/business/<id>` link may need the web server to be set up for deep links (ASSUMPTION, same as F4).
- No push notifications or email; the owner learns about a decision from the in-app bell.
- OCSAR has not approved F11.
