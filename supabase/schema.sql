-- ============================================================
-- Lumora — combined schema (all migrations, in order)
-- Generated for one-shot paste into the Supabase SQL Editor.
-- The canonical, versioned source of truth is migrations/*.sql —
-- this file is a convenience bundle, not itself a migration.
-- ============================================================

-- ---- 20260722120000_create_profiles.sql ----
-- Profiles extend auth.users with app-specific fields Supabase Auth
-- doesn't store. auth.users itself is managed by Supabase and shouldn't
-- be modified directly.
create extension if not exists pgcrypto;

create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  display_name text,
  avatar_url text,
  date_of_birth date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "Users can view their own profile"
  on public.profiles for select
  using (auth.uid() = id);

create policy "Users can update their own profile"
  on public.profiles for update
  using (auth.uid() = id);

-- Shared trigger function: keeps `updated_at` current on every update.
-- Reused by every table below that has an `updated_at` column.
create function public.handle_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger set_profiles_updated_at
  before update on public.profiles
  for each row execute function public.handle_updated_at();

-- Automatically creates a profile row whenever a new auth user is
-- created, covering email/password, anonymous, and (later) OAuth
-- sign-ups alike.
create function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id) values (new.id);
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---- 20260722120001_create_prompt_templates.sql ----
-- The scaffolding prompts used to turn a user's mood/theme/narrator/etc.
-- selections into an OpenAI request. Managed by us, not end users.
create table public.prompt_templates (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text,
  template text not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.prompt_templates enable row level security;

-- Readable by any signed-in user (the app needs them to build story
-- generation requests). Writes are performed with the service role key
-- from a trusted backend, which bypasses RLS, so no write policy exists.
create policy "Authenticated users can read active prompt templates"
  on public.prompt_templates for select
  to authenticated
  using (is_active);

create trigger set_prompt_templates_updated_at
  before update on public.prompt_templates
  for each row execute function public.handle_updated_at();

-- ---- 20260722120002_create_stories.sql ----
create table public.stories (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  prompt_template_id uuid references public.prompt_templates (id) on delete set null,
  title text not null,
  summary text,
  content text not null,
  mood text,
  theme text,
  narrator text,
  age_range text,
  length_minutes integer,
  image_url text,
  status text not null default 'completed'
    check (status in ('pending', 'generating', 'completed', 'failed')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index stories_user_id_idx on public.stories (user_id);

alter table public.stories enable row level security;

create policy "Users can view their own stories"
  on public.stories for select
  using (auth.uid() = user_id);

create policy "Users can create their own stories"
  on public.stories for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own stories"
  on public.stories for update
  using (auth.uid() = user_id);

create policy "Users can delete their own stories"
  on public.stories for delete
  using (auth.uid() = user_id);

create trigger set_stories_updated_at
  before update on public.stories
  for each row execute function public.handle_updated_at();

-- ---- 20260722120003_create_story_audio.sql ----
create table public.story_audio (
  id uuid primary key default gen_random_uuid(),
  story_id uuid not null references public.stories (id) on delete cascade,
  voice text not null,
  audio_url text not null,
  background_sound text,
  duration_seconds integer,
  created_at timestamptz not null default now()
);

create index story_audio_story_id_idx on public.story_audio (story_id);

alter table public.story_audio enable row level security;

-- story_audio has no user_id of its own, so ownership is checked through
-- the parent story.
create policy "Users can view audio for their own stories"
  on public.story_audio for select
  using (
    exists (
      select 1 from public.stories
      where stories.id = story_audio.story_id
        and stories.user_id = auth.uid()
    )
  );

create policy "Users can create audio for their own stories"
  on public.story_audio for insert
  with check (
    exists (
      select 1 from public.stories
      where stories.id = story_audio.story_id
        and stories.user_id = auth.uid()
    )
  );

create policy "Users can delete audio for their own stories"
  on public.story_audio for delete
  using (
    exists (
      select 1 from public.stories
      where stories.id = story_audio.story_id
        and stories.user_id = auth.uid()
    )
  );

-- ---- 20260722120004_create_favorites.sql ----
create table public.favorites (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  story_id uuid not null references public.stories (id) on delete cascade,
  created_at timestamptz not null default now(),
  unique (user_id, story_id)
);

create index favorites_user_id_idx on public.favorites (user_id);

alter table public.favorites enable row level security;

create policy "Users can view their own favorites"
  on public.favorites for select
  using (auth.uid() = user_id);

create policy "Users can add their own favorites"
  on public.favorites for insert
  with check (auth.uid() = user_id);

create policy "Users can remove their own favorites"
  on public.favorites for delete
  using (auth.uid() = user_id);

-- ---- 20260722120005_create_history.sql ----
create table public.history (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  story_id uuid not null references public.stories (id) on delete cascade,
  progress_seconds integer not null default 0,
  completed boolean not null default false,
  listened_at timestamptz not null default now()
);

create index history_user_id_idx on public.history (user_id);
create index history_story_id_idx on public.history (story_id);

alter table public.history enable row level security;

create policy "Users can view their own history"
  on public.history for select
  using (auth.uid() = user_id);

create policy "Users can log their own history"
  on public.history for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own history"
  on public.history for update
  using (auth.uid() = user_id);

create policy "Users can delete their own history"
  on public.history for delete
  using (auth.uid() = user_id);

-- ---- 20260722120006_create_subscriptions.sql ----
create table public.subscriptions (
  user_id uuid primary key references public.profiles (id) on delete cascade,
  revenuecat_customer_id text,
  product_id text,
  status text not null default 'none'
    check (status in ('active', 'trial', 'expired', 'cancelled', 'none')),
  expires_at timestamptz,
  updated_at timestamptz not null default now()
);

alter table public.subscriptions enable row level security;

-- Users may read their own subscription status. Writes come from a
-- trusted backend (a RevenueCat webhook) using the service role key,
-- which bypasses RLS — no insert/update policy is defined for regular
-- users, so subscription status can't be tampered with client-side.
create policy "Users can view their own subscription"
  on public.subscriptions for select
  using (auth.uid() = user_id);

create trigger set_subscriptions_updated_at
  before update on public.subscriptions
  for each row execute function public.handle_updated_at();

-- ---- 20260722120007_create_settings.sql ----
create table public.settings (
  user_id uuid primary key references public.profiles (id) on delete cascade,
  preferred_voice text,
  preferred_background_sound text,
  notifications_enabled boolean not null default true,
  updated_at timestamptz not null default now()
);

alter table public.settings enable row level security;

create policy "Users can view their own settings"
  on public.settings for select
  using (auth.uid() = user_id);

create policy "Users can create their own settings"
  on public.settings for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own settings"
  on public.settings for update
  using (auth.uid() = user_id);

create trigger set_settings_updated_at
  before update on public.settings
  for each row execute function public.handle_updated_at();

-- ---- 20260722120008_create_sleep_sessions.sql ----
create table public.sleep_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  story_id uuid references public.stories (id) on delete set null,
  started_at timestamptz not null default now(),
  ended_at timestamptz,
  duration_seconds integer
);

create index sleep_sessions_user_id_idx on public.sleep_sessions (user_id);

alter table public.sleep_sessions enable row level security;

create policy "Users can view their own sleep sessions"
  on public.sleep_sessions for select
  using (auth.uid() = user_id);

create policy "Users can create their own sleep sessions"
  on public.sleep_sessions for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own sleep sessions"
  on public.sleep_sessions for update
  using (auth.uid() = user_id);

-- ---- 20260722130000_create_story_audio_bucket.sql ----
-- Private bucket for generated narration audio. Objects are stored at
-- "{user_id}/{story_id}.mp3"; RLS scopes access to the owning user via
-- that path prefix. Playback URLs are always short-lived signed URLs
-- (never public), generated on demand by the app.
insert into storage.buckets (id, name, public)
values ('story-audio', 'story-audio', false)
on conflict (id) do nothing;

create policy "Users can read their own story audio"
  on storage.objects for select
  using (
    bucket_id = 'story-audio'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

create policy "Users can upload their own story audio"
  on storage.objects for insert
  with check (
    bucket_id = 'story-audio'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

create policy "Users can replace their own story audio"
  on storage.objects for update
  using (
    bucket_id = 'story-audio'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

create policy "Users can delete their own story audio"
  on storage.objects for delete
  using (
    bucket_id = 'story-audio'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

