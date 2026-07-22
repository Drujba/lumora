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
