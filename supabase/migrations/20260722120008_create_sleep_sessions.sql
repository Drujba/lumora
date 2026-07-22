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
