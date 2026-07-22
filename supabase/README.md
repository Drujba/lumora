# Supabase setup

## 1. Create a project

Go to [supabase.com](https://supabase.com), sign in, and create a new project
(pick any name/region — free tier is fine for development).

## 2. Add credentials to `.env`

In your project dashboard: **Project Settings → API**. Copy:

- **Project URL** → `SUPABASE_URL`
- **anon / publishable key** → `SUPABASE_ANON_KEY`

Paste both into `.env` at the repo root (not `.env.example` — that one stays
a template and is committed).

## 3. Enable anonymous sign-ins

**Authentication → Sign In / Providers → Anonymous Sign-Ins** — toggle it on.
This is off by default; the app's "Continue as Guest" button won't work
until you enable it here, regardless of how correct your URL/key are.

## 4. Apply the schema

The migrations in `supabase/migrations/` are plain SQL, applied in filename
order (they're numbered so this is unambiguous). Two ways to run them:

**Option A — SQL Editor (fastest, no CLI install)**
Open **SQL Editor** in the dashboard, paste each file's contents in order,
run it, then move to the next file.

**Option B — Supabase CLI**
```bash
brew install supabase/tap/supabase
supabase login
supabase link --project-ref <your-project-ref>
supabase db push
```
The project ref is in the dashboard URL: `supabase.com/dashboard/project/<ref>`.

## What's in the schema

| Table              | Purpose                                                        |
| ------------------- | ---------------------------------------------------------------- |
| `profiles`          | App-specific user data; auto-created on signup via a trigger on `auth.users` |
| `prompt_templates`  | OpenAI prompt scaffolding for story generation (admin-managed)   |
| `stories`           | Generated stories (title, content, mood/theme/narrator, etc.)    |
| `story_audio`       | Generated narration audio per story                              |
| `favorites`         | User ↔ story bookmarks                                          |
| `history`           | Listening history / playback progress                           |
| `subscriptions`     | Cached RevenueCat entitlement status (read-only for users)       |
| `settings`          | Per-user preferences (voice, background sound, notifications)    |
| `sleep_sessions`    | Start/end times of a listening session, for sleep tracking       |

Every table has row-level security enabled, scoped to `auth.uid()` so a
user can only ever read/write their own rows. `prompt_templates` is
read-only for the app and only writable via the service role key (i.e.
from a trusted backend, not the client). `subscriptions` is the same —
users can read their own status, but only a RevenueCat webhook (using the
service role key) can write it, so entitlement can't be spoofed from the
app.

## Verifying it worked

Once `.env` has real values and the migrations are applied, `flutter run`
should let Sign Up / Sign In / Continue as Guest actually reach the Home
screen instead of failing with a host-lookup error.
