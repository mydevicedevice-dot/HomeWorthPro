-- ─────────────────────────────────────────────────────────
--  Run this in: Supabase Dashboard > SQL Editor > New Query
-- ─────────────────────────────────────────────────────────

-- 1. Create leads table
create table if not exists leads (
  id               uuid        default gen_random_uuid() primary key,
  created_at       timestamptz default now(),
  full_name        text        not null,
  phone            text        not null,
  email            text        not null,
  property_address text        not null,
  status           text        default 'new'
    check (status in ('new', 'contacted', 'qualified', 'closed'))
);

-- 2. Enable Row Level Security
alter table leads enable row level security;

-- 3. Anyone (anon) can INSERT a lead (landing page form)
create policy "public_insert" on leads
  for insert to anon
  with check (true);

-- 4. Authenticated users (admin) can read all leads
create policy "auth_select" on leads
  for select to authenticated
  using (true);

-- 5. Authenticated users (admin) can update status
create policy "auth_update" on leads
  for update to authenticated
  using (true)
  with check (true);

-- 6. Helpful index for the admin dashboard sort
create index if not exists leads_created_at_idx on leads (created_at desc);
