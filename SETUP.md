# GharDwaar setup

## Supabase database
1. Create a Supabase project. Keep the database password private.
2. Run `supabase-schema.sql` in Supabase SQL Editor.
3. Copy the Project URL and the publishable key (or legacy anon key) into `config.js`.
4. Never put a `service_role` or secret key in browser files.
5. Add your deployed website URL to Supabase Authentication URL Configuration.
6. Sign up on the website. If email confirmation is enabled, confirm the email before login.

RLS allows public reads and lets signed-in owners create, update, or delete only their own listings. Listing phone numbers are public to visitors.

Until `config.js` is filled, the app uses local demo mode; entries save only in that browser.
