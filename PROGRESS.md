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
| 9 | Owner: re-run `supabase_setup.sql` in Supabase SQL Editor | waiting (owner) |
| 10 | Owner: check Auth → URL Configuration has the Vercel URL + `/reset-password` and `/login` | waiting (owner) |
| 11 | Test logged-in flows on the live site after deploy (upload, edit, delete account) | not started |
| 12 | Phone layout: ledger rows (dates hidden, long IDs overflowing, edit icon hover-only), 4 tabs fit, signup grid | done |
| 13 | Buttons: variant classes had no base style (icon/text wrapped, e.g. "View Ledger →") | done |
| 14 | iPhone zooms into inputs < 16px → inputs 16px on phones | done |
| 15 | Reset-password page: clear message for expired link; sign out after change | done |
| 16 | Login: friendly errors, signed-in users skip /login; Team page error + retry | done |
| 17 | Vercel: security headers + long cache for hashed assets | done |
| 18 | Owner: give repo write access (collaborator) or merge PR #1 | waiting (owner) |
| 19 | Owner: invite us to his Supabase org so DB fixes can be applied | waiting (owner) |

## Done log

- 2026-11-27 — Tasks 1–5: `7ff66b8`; tasks 6–8: `e55c5f3`; CI + docs: `aeef941` (branch `fix/storage-and-bugs`).
- 2026-12-02 — Tasks 12–14: `db77046`; tasks 15–17: `9463245`.
