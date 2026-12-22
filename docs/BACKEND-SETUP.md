# SMARTEJ 11 — Backend setup starter

## What has been added
- `supabase/schema.sql`: starter database tables and Row Level Security policies.
- Supports profiles, private fantasy practice teams, team players and practice points.
- Users can only read/change their own teams. Clients cannot directly award themselves Arena points.
- No money, wallet, deposits, paid contests, cash prizes or withdrawals are included.

## What is NOT connected yet
This repository is still a static GitHub Pages prototype. The SQL file has not been run against a live database. Login, cloud saves, admin operations and live sports data are not active.

## Safe setup sequence
1. Create a Supabase project and keep its credentials private.
2. Open the project's SQL Editor and run `supabase/schema.sql`.
3. Configure Supabase Auth providers and redirect URLs for the deployed site.
4. Add only the Supabase project URL and publishable/anon key to the frontend configuration. Never put the service-role key in HTML, JavaScript, GitHub Pages or a public repository.
5. Implement sign-in, sign-out and session handling; then replace browser-only team saving with authenticated database calls.
6. Award practice points only through a trusted Edge Function/server after validating each activity. Do not trust points sent by the browser.
7. Create admin actions only behind server-side role checks. Do not expose service-role credentials to the browser.

## Live sports data
No provider has been selected or connected. Before implementation, compare provider coverage for cricket, football and kabaddi, licensing, rate limits, price and permitted display/cache use. Keep API keys on a server/Edge Function; never embed them in public HTML.

## Required tests before launch
- A signed-in user cannot read or edit another user's teams.
- An unauthenticated visitor cannot access private team records.
- A browser cannot mint or edit Arena points.
- Admin endpoints reject ordinary users.
- API keys are absent from built frontend files and Git history.
- Verify data provider rights and Indian legal compliance before any public release.
