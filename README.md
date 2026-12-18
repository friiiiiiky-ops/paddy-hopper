# buwung tebang

## Enable the shared online leaderboard

The game uses Supabase's REST API for a shared top-scores table. Until configured, it continues to use scores stored in each browser.

1. Create a Supabase project.
2. In the Supabase SQL Editor, run the contents of [`supabase-setup.sql`](supabase-setup.sql).
3. In the project's API settings, copy the Project URL and the `anon`/publishable key.
4. In `index.html`, set `SUPABASE_URL` and `SUPABASE_ANON_KEY` in the `CONFIG` object. The anon/publishable key is intended for browser use. **Never put a `service_role` or secret key in this file.**
5. Commit and push the updated `index.html` to `main`.

The leaderboard refreshes every 30 seconds and also reloads after a score is submitted. Name-only scores are public and can be spoofed; the database validates names and score ranges and prevents a player's saved score from decreasing, but it cannot verify that a score was earned fairly.
