# Video Ledger — Progress

## Plan

| # | Task | Status |
|---|------|--------|
| 1 | Signup photo upload silently fails when "Confirm email" is on (no session → storage RLS rejects) | done |
| 2 | Profile photo: validation (type, 2 MB), clean up old files, "Remove photo" | done |
| 3 | `avatars` bucket: force public + size/type limits even if it was created by hand | done |
| 4 | SQL script not re-runnable (storage policy DROP/CREATE names differed) | done |
| 5 | "Delete my account" did not delete the login or the photo files | done |
| 6 | Ledger edit form lost focus after every keystroke (components defined inside render) | done |
| 7 | Missing CSS: `/8` and `/12` opacity classes, `bg-ledger-bg` | done |
| 8 | Silent errors on load / delete; `navigate()` called during render | done |
| 9 | Database fixes applied to live Supabase (migration `fix_storage_account_delete_and_security`), backup taken first | done |
| 10 | Auth → URL Configuration: Site URL + `/login` and `/reset-password` redirect URLs | done |
| 11 | Test logged-in flows on the live site after deploy (upload, edit, delete account) | not started |
| 12 | Phone layout: ledger rows (dates hidden, long IDs overflowing, edit icon hover-only), 4 tabs fit, signup grid | done |
| 13 | Buttons: variant classes had no base style (icon/text wrapped, e.g. "View Ledger →") | done |
| 14 | iPhone zooms into inputs < 16px → inputs 16px on phones | done |
| 15 | Reset-password page: clear message for expired link; sign out after change | done |
| 16 | Login: friendly errors, signed-in users skip /login; Team page error + retry | done |
| 17 | Vercel: security headers + long cache for hashed assets | done |
| 18 | Repo write access → PR #2 merged to `main`, deployed and verified live | done |
| 19 | Supabase org access (Administrator) + connector authorised for Raghuram-Prism | done |
| 20 | Read-only DB health check script `supabase_check.sql` | done |
| 21 | Security/perf advisors: handle_new_user not callable via API, fixed search_path, RLS uses `(select auth.uid())` | done |
| 22 | Long titles typed into "Video Number" wrap (3 lines phone / 2 desktop) instead of being cut | done |
| 25 | Live verification: main = live bundle; DB permission test as owner user (15/15 pass, rolled back); public pages OK on phone + desktop | done |
| 26 | Team page said "0 registered editors" while loading; titles without notes now use full row width on desktop | done |
| 27 | Auth settings: Site URL + /login, /reset-password redirect URLs set; "Confirm email" OFF (default Supabase email only reaches org members, ~2/hour) | done |
| 28 | Optional: custom SMTP (Resend/Brevo + own domain), then "Confirm email" can go back ON | not started |
| 29 | Final check: owner signs in on live site, adds a photo, sees it in Storage → avatars | waiting (owner) |
| 23 | Optional: Leaked password protection (Auth settings, Pro plan only) | not started |
| 24 | Optional: possible duplicate entry "V1337: Kachori House" (2 rows, same date) — ask owner | waiting (owner) |

## Done log

- 2026-11-27 — Tasks 1–5: `7ff66b8`; tasks 6–8: `e55c5f3`; CI + docs: `aeef941` (branch `fix/storage-and-bugs`).
- 2026-12-02 — Tasks 12–14: `db77046`; tasks 15–17: `9463245`.
- 2026-12-03 — PR #2 merged to `main` as `af46831`; Vercel deploy verified (new bundle, security headers, hidden files not served).
- 2026-12-03 — Live DB: backup saved locally (1 profile, 12 videos), migration applied, data unchanged after; advisors 10 → 3 (all expected).
- 2026-12-03 — Live checks: main 8bc0b10 deployed and matches; RLS/storage test as owner 15/15; auth logs clean.
- 2026-12-03 — Auth: URL configuration saved, Confirm email turned off (auth config reload seen in logs 06:29/06:30 UTC).
