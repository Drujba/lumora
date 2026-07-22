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
