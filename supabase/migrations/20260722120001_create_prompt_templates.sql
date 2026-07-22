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
