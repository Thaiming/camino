-- Camino metaverse: shared guestbook, Cruz de Ferro stones and arrival list.
-- Run this once in Supabase (SQL Editor -> New query -> Run).
create table if not exists public.camino_posts (
  id uuid primary key default gen_random_uuid(),
  kind text not null check (kind in ('note','stone','arrival')),
  town int not null check (town between 0 and 33),
  name text not null default '순례자' check (char_length(name) <= 16),
  body text not null default '' check (char_length(body) <= 140),
  meta jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
alter table public.camino_posts enable row level security;
-- everyone can read
create policy "read all" on public.camino_posts for select to anon using (true);
-- everyone can add (no edits or deletes from the page; you moderate in the dashboard)
create policy "insert" on public.camino_posts for insert to anon with check (true);
create index if not exists camino_posts_kind_town on public.camino_posts (kind, town, created_at desc);
-- make sure the page (anon role) can reach the table through the Data API
grant usage on schema public to anon;
grant select, insert on public.camino_posts to anon;
