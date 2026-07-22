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
