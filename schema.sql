-- Supabase schema for shared database
create table if not exists partners (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  contact text,
  note text
);

create table if not exists crate_types (
  id text primary key,
  label text not null,
  archived boolean not null default false
);

create table if not exists movements (
  id uuid primary key default gen_random_uuid(),
  partner_id uuid not null references partners(id) on delete restrict,
  direction text not null check (direction in ('out','in')),
  crate_type_id text not null references crate_types(id) on delete restrict,
  qty int not null check (qty > 0),
  date date not null,
  note text,
  driver_name text,
  created_at timestamptz default now()
);

alter table partners enable row level security;
create policy if not exists "partners read" on partners for select using (true);
create policy if not exists "partners write" on partners for insert with check (true);
create policy if not exists "partners update" on partners for update using (true);
create policy if not exists "partners delete" on partners for delete using (true);

alter table crate_types enable row level security;
create policy if not exists "crate_types read" on crate_types for select using (true);
create policy if not exists "crate_types write" on crate_types for insert with check (true);
create policy if not exists "crate_types update" on crate_types for update using (true);
create policy if not exists "crate_types delete" on crate_types for delete using (true);

alter table movements enable row level security;
create policy if not exists "movements read" on movements for select using (true);
create policy if not exists "movements write" on movements for insert with check (true);
create policy if not exists "movements update" on movements for update using (true);
create policy if not exists "movements delete" on movements for delete using (true);
