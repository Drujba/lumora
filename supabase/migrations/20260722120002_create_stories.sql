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
