-- Isle Tycoon: online multiplayer tables.
-- Run this once in your Supabase project: Dashboard → SQL Editor → New query → paste → Run.

create table if not exists public.rooms (
  code        text primary key,
  state       jsonb       not null,
  version     integer     not null default 1,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

-- Anyone with the link can read and play in a room (no sign-in needed).
alter table public.rooms enable row level security;

drop policy if exists "rooms are readable"   on public.rooms;
drop policy if exists "rooms can be created" on public.rooms;
drop policy if exists "rooms can be played"  on public.rooms;

create policy "rooms are readable"   on public.rooms for select using (true);
create policy "rooms can be created" on public.rooms for insert with check (true);
create policy "rooms can be played"  on public.rooms for update using (true) with check (true);

-- Send every move to connected players in real time.
do $$
begin
  alter publication supabase_realtime add table public.rooms;
exception when duplicate_object then null;
end $$;

-- Optional housekeeping: delete rooms nobody has touched for a week.
-- Run by hand, or schedule it with Supabase Cron (Integrations → Cron).
-- delete from public.rooms where updated_at < now() - interval '7 days';
