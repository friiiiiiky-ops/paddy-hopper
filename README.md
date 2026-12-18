# buwung tebang

## Account sign-in and shared leaderboard

Players must create an account with a username and password or sign in with Google before playing and submitting scores. Username accounts do not use an email address: the game maps usernames to an internal, non-deliverable address for Supabase Auth.

To configure Supabase:

1. Run [`supabase-setup.sql`](supabase-setup.sql) in the Supabase SQL Editor. Row-level security lets anyone read scores, but only a signed-in user can submit or update a score for their own account.
2. In **Authentication → Providers → Email**, enable email/password sign-in and disable email confirmations. This is required for username accounts to sign in immediately without email verification.
3. In **Authentication → Providers → Google**, enable Google and configure its OAuth credentials.
4. In **Authentication → URL Configuration**, set the site URL and add the game URL to the allowed redirect URLs for Google sign-in.
5. In `index.html`, set `SUPABASE_URL` and `SUPABASE_ANON_KEY` in `CONFIG` to your project's URL and anon/publishable key. The anon/publishable key is intended for browser use. **Never put a `service_role` or secret key in this file.**

The shared leaderboard refreshes every 30 seconds and after a score is submitted. The database prevents a player's saved score from decreasing, but it cannot verify that a score was earned fairly.
