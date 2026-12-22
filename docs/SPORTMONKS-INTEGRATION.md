# SMARTEJ 11 — Cricket data provider connection

## Decision for the prototype
Use Sportmonks Cricket API v2 as the first provider to evaluate for a Cricket-only proof of concept. This is not a purchase or a production-provider approval. Before public use, confirm the current plan's competition coverage, player-image display rights, caching rules, attribution requirements, rate limits and commercial licence in writing.

Official references:
- Cricket API docs: https://docs.sportmonks.com/v2/cricket-api
- Player endpoint: https://docs.sportmonks.com/v2/cricket-api/our-api/players/players
- Live scores: https://www.sportmonks.com/faq/
- Provider product page: https://www.sportmonks.com/cricket-api/

## What the API documents
- Cricket API v2 base URL: https://cricket.sportmonks.com/api/v2.0/
- Player list endpoint: GET /players
- Live score endpoint: GET /livescores
- Match/fixture details: GET /fixtures/{fixture_id}
- Documented player response fields include fullname and image_path.
- Documented live-score includes include runs, batting, bowling and lineup (subject to plan coverage).
- Authentication uses an API token. Treat it as a secret.

## Important plan limitation
Sportmonks documentation says the free Cricket plan is limited to selected competitions (including T20 Internationals, CSA T20 Challenge and Big Bash League). Do not assume it includes IPL, all India domestic matches, or every league. Confirm coverage in the account before building the match list around it.

## Required secure architecture
GitHub Pages is static and must never call Sportmonks with a private token embedded in browser JavaScript.
1. Create a Sportmonks account and generate a token in its dashboard.
2. Create a Supabase project for SMARTEJ 11 (not yet connected).
3. Store the token only as a Supabase Edge Function secret named SPORTMONKS_API_TOKEN.
4. Implement an Edge Function (server-side) that calls Sportmonks and returns only approved fields to the app.
5. Add caching, request throttling, provider error handling and data timestamps.
6. Test player image URLs and confirm image licensing/display permissions before rendering them publicly.
7. Do not commit API tokens, passwords, service-role keys or other secrets to this repository.

## Founder action required
The founder must create the external Sportmonks account and Supabase project. ChatGPT cannot create or accept account credentials on the founder's behalf. Never paste the private Sportmonks token into chat. Once both accounts exist, configure the token as a server-side secret in the Supabase dashboard and continue implementation.

## Current status
NOT CONNECTED. No real provider token or Supabase project has been supplied/configured. The current app remains a sample-data demo. No live scores or real player photos are being displayed.
