# SMARTEJ 11 — Build and release plan

## Current verified deliverables
- Responsive front-end fantasy team-builder prototype for Cricket, Football and Kabaddi.
- Demo team validation and local-device save.
- GitHub Pages deployment workflow configured; a successful deployment run was recorded on 2026-12-22.
- Admin dashboard visual/local prototype at `admin.html`.

## Not production-ready
The current site is a static front-end. It does not provide real accounts, a secure backend, shared database, server-side admin permissions, official live scores, verified player statistics, automated contest scoring, push notifications, or an Android APK. LocalStorage is not a database and must not be used for sensitive data or authoritative contest results.

## Recommended next implementation sequence
1. **Backend foundation:** choose a supported backend, define data model, authentication, server-side authorization, validation, rate limits, backups and audit logs.
2. **Sports data:** select and contract with an authorized cricket/football/kabaddi data provider; build ingestion, caching, attribution and outage handling.
3. **Fantasy engine:** versioned sport-specific roster rules, player credits, captain multipliers, scoring rules, lock times, tie-breaks and reproducible score calculations; test with synthetic fixtures.
4. **Admin operations:** protected admin accounts, role separation, match/contest publishing, moderation, audit history and operational alerts.
5. **Quality and privacy:** automated tests, accessibility, privacy notice, terms, deletion/export process, incident response and security review.
6. **Android:** package the tested web/mobile product only after backend and security work; sign release builds and test on real devices.
7. **Launch gate:** begin with free-to-play only. Do not add deposits, paid entry, cash prizes, withdrawals or wallet features without specialist Indian legal and regulatory review and required approvals.

## Safety and integrity principles
- No real-money functionality in this prototype.
- Never present sample players, fixtures or scores as live/official data.
- Never put privileged secrets or service-role keys in browser code.
- Enforce permissions and scoring on the server, not in the browser.
- Keep user data minimal and protect it with access controls and retention limits.
