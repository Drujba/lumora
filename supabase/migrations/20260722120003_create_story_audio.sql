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
