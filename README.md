# SMARTEJ 11

SMARTEJ 11 is an original, mobile-first, free-to-play fantasy sports practice prototype founded by **Sasmita Nag**.

## Open the demo
- GitHub Pages: https://parameshnag3-blip.github.io/Smarrj11/
- AI Fan Arena demo: https://parameshnag3-blip.github.io/Smarrj11/arena.html
- Admin visual demo: https://parameshnag3-blip.github.io/Smarrj11/admin.html

## Features currently in the browser prototype
- Cricket, Football and Kabaddi sample team builder.
- 100-credit budget, sport-specific sample roster size, role filters.
- Captain and Vice-Captain selection.
- Save up to five practice teams per sport on the same device; load and delete saved teams.
- AI Fan Arena with clearly labelled sample quiz and practice challenges.
- Installable-web-app foundation and a service-worker cache for basic offline fallback.

## Important limitations
This is a static front-end prototype, not a production fantasy sports service. Player names, credits, points, fixtures and challenges are sample data. No real athlete photographs, official live scores, real AI inference, server-side scoring, shared user database, secure production admin, push notifications, or Android APK/AAB release is included yet. Team saving uses browser localStorage and stays on that device/browser.

The Supabase SQL file is a starter schema only. It has not been run against a live project. The account page contains placeholders and does not collect credentials until configured. Never put a Supabase service-role key or other privileged secret in browser code.

## Safety and launch policy
- Practice-only; no deposits, paid entry, cash prizes, withdrawals, wallet or stake-based prediction features.
- Obtain specialist Indian legal advice before adding monetization or any real-money functionality.
- Use licensed/authorized sports data and athlete imagery only.
- Enforce authentication, permissions, team rules and scoring on trusted server-side systems before public production.

## Developer notes
- Start with `index.html` or use the GitHub Pages link.
- Database starter: `supabase/schema.sql`.
- Setup notes: `docs/BACKEND-SETUP.md`, `docs/SUPABASE-CONNECT-CHECKLIST.md`.
- Read `docs/PROJECT-STATUS.md` and `docs/LAUNCH-CHECKLIST.md` before treating any feature as production-ready.
