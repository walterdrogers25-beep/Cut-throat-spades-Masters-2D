-- CTSM Supabase schema (run in dashboard SQL editor; Realtime broadcast already live without it)
create table if not exists public.ctsm_profiles(id text primary key,name text,tokens int default 3125,wins int default 0,avatar text,created_at timestamptz default now());
create table if not exists public.ctsm_tables(id uuid primary key default gen_random_uuid(),room_id text,status text default 'waiting',seats jsonb,state jsonb,created_at timestamptz default now());
create table if not exists public.ctsm_table_players(table_id uuid references public.ctsm_tables(id),player_id text,seat int,primary key(table_id,seat));
create table if not exists public.ctsm_chat(id bigint generated always as identity primary key,room_id text,player_id text,body text,created_at timestamptz default now());
create table if not exists public.ctsm_records(id bigint generated always as identity primary key,player_id text,room_id text,result text,created_at timestamptz default now());
alter table public.ctsm_profiles enable row level security;alter table public.ctsm_tables enable row level security;alter table public.ctsm_table_players enable row level security;alter table public.ctsm_chat enable row level security;alter table public.ctsm_records enable row level security;
create policy ctsm_public on public.ctsm_profiles for all using(true) with check(true);
create policy ctsm_public on public.ctsm_tables for all using(true) with check(true);
create policy ctsm_public on public.ctsm_table_players for all using(true) with check(true);
create policy ctsm_public on public.ctsm_chat for all using(true) with check(true);
create policy ctsm_public on public.ctsm_records for all using(true) with check(true);
alter publication supabase_realtime add table public.ctsm_tables,public.ctsm_chat;

alter table public.ctsm_profiles add column if not exists avatar text;
