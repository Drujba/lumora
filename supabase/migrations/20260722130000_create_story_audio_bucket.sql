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
