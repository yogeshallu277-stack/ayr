# Private Job Desk

This is a separate, static dashboard intended to sit at `/job-dashboard/` on the portfolio's GitHub Pages site. The HTML and JavaScript are public, so they contain only a Supabase publishable key. Job preferences, saved jobs, and reminders are private rows protected by Supabase Auth and row level security (RLS). Do not add a service role key or provider secrets to these browser files.

## Current state

The dashboard UI and backend functions are ready, but sign-in, listings, and email delivery remain inactive until you create/configure the provider accounts and put their settings into Supabase. The initial suggested searches are Social Media, Content Creator, Electronics and Communication, and ECE Intern; Andhra Pradesh and Remote. You can change these after signing in.

## Activate it

1. Create a Supabase project. In Authentication settings, use email/password and disable public signups after creating your own account. Set the site URL and redirect URL to your eventual GitHub Pages dashboard URL.
2. Apply `supabase/migrations/202612210001_private_job_desk.sql` in the Supabase SQL editor.
3. Copy the project URL and publishable key into `app.js`. The key is intentionally browser-safe; never use the service role key there.
4. In Supabase Edge Function secrets, add `ADZUNA_APP_ID` and `ADZUNA_APP_KEY`, then deploy `search-jobs`.
5. For email reminders, add `RESEND_API_KEY`, `REMINDER_FROM_EMAIL` (an address on a verified sending domain), and a long random `REMINDER_CRON_SECRET`; deploy `send-reminders`.
6. Schedule `send-reminders` every 5 minutes from Supabase Cron, sending the `x-cron-secret` header. The function uses the Supabase service role key only inside the server runtime. Browser reminders fire while this dashboard remains open and notification permission is enabled; email reminders work while it is closed.
7. Create your account, turn public signups off, then deploy this folder under the portfolio's GitHub Pages output as `job-dashboard/`. Do not add secrets to Git.

Adzuna's API uses an application ID and key. Job links lead to the listing provider/employer. Search result availability and location matching depend on that provider's inventory.
