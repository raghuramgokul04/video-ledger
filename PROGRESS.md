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
| 9 | Run `supabase_check.sql`, then `supabase_setup.sql` in Supabase SQL Editor (done by hand: our role is Developer, so Claude's Supabase connector can't be authorised for his org) | waiting (Raghu) |
| 10 | Auth → URL Configuration: Site URL + `/login` and `/reset-password` redirect URLs (needs Admin/Owner if Developer can't save) | waiting (Raghu / owner) |
| 11 | Test logged-in flows on the live site after deploy (upload, edit, delete account) | not started |
| 12 | Phone layout: ledger rows (dates hidden, long IDs overflowing, edit icon hover-only), 4 tabs fit, signup grid | done |
| 13 | Buttons: variant classes had no base style (icon/text wrapped, e.g. "View Ledger →") | done |
| 14 | iPhone zooms into inputs < 16px → inputs 16px on phones | done |
| 15 | Reset-password page: clear message for expired link; sign out after change | done |
| 16 | Login: friendly errors, signed-in users skip /login; Team page error + retry | done |
| 17 | Vercel: security headers + long cache for hashed assets | done |
| 18 | Repo write access → PR #2 merged to `main`, deployed and verified live | done |
| 19 | Supabase org invite accepted (Developer role) | done |
| 20 | Read-only DB health check script `supabase_check.sql` | done |

## Done log

- 2026-11-27 — Tasks 1–5: `7ff66b8`; tasks 6–8: `e55c5f3`; CI + docs: `aeef941` (branch `fix/storage-and-bugs`).
- 2026-12-02 — Tasks 12–14: `db77046`; tasks 15–17: `9463245`.
- 2026-12-03 — PR #2 merged to `main` as `af46831`; Vercel deploy verified (new bundle, security headers, hidden files not served).
