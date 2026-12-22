# Connect the SMARTEJ 11 demo to Supabase

This checklist prepares the project for a real backend. The live site is still a static prototype until every step below is completed and tested.

## 1. Create the free project
1. Open https://supabase.com/ and sign in.
2. Create a project named `smartej11` and choose a strong database password.
3. Keep the database password private. It is not the frontend API key.

## 2. Create the database tables
1. In the Supabase dashboard, open **SQL Editor**.
2. Open this repository's `supabase/schema.sql`.
3. Copy the full SQL into a new SQL query and run it.
4. Check **Table Editor** for `profiles`, `fantasy_teams`, `fantasy_team_players`, and `arena_points`.

## 3. Configure email authentication
1. In Supabase, open **Authentication → URL Configuration**.
2. Set Site URL to `https://parameshnag3-blip.github.io/Smarrj11`.
3. Add these Redirect URLs:
   - `https://parameshnag3-blip.github.io/Smarrj11/**`
   - `http://localhost:*`
4. Under **Authentication → Providers**, enable Email.
5. Keep email confirmation enabled for public use.

## 4. Add the two browser-safe values
1. Open **Project Settings → API** (or **API Keys**, depending on dashboard layout).
2. Copy the Project URL and the **publishable** key (or legacy `anon` key).
3. In `auth.html`, replace:
   - `YOUR_SUPABASE_PROJECT_URL`
   - `YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY`
4. Commit the change and wait for GitHub Pages deployment.

These two values are designed for browser use when Row Level Security is correctly enabled. Never place the database password, `service_role` key, secret API keys, or access tokens in HTML, JavaScript, GitHub Pages, screenshots, or chat.

## 5. Test before using real accounts
- Create a test account with an email address you control.
- Confirm the email if requested, then sign in and sign out.
- Check that a second test account cannot read or edit the first account's teams.
- Confirm that clients cannot insert or update Arena points.
- Do not call the project production-ready until these tests pass.

## Current limitations
- The existing `auth.html` is a starter screen; it does not yet save fantasy teams to Supabase.
- Admin operations are not implemented as secure server-side functions.
- Arena points remain browser-local in the demo.
- No live cricket, football, or kabaddi data provider is connected.
- No deposits, paid entry, cash prizes, wallet, or withdrawals are included.
