-- TRIVIA WORLD: esquema inicial de salas. Ejecutar en Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.rooms (
  code text primary key check (code ~ '^[A-Z0-9]{6}$'),
  host_name text not null,
  status text not null default 'waiting' check (status in ('waiting','playing','finished')),
  created_at timestamptz not null default now()
);
create table if not exists public.room_players (
  id uuid primary key default gen_random_uuid(),
  room_code text not null references public.rooms(code) on delete cascade,
  player_name text not null check (char_length(player_name) between 1 and 18),
  score integer not null default 0 check (score >= 0),
  is_host boolean not null default false,
  joined_at timestamptz not null default now(),
  unique(room_code, player_name)
);
create index if not exists room_players_room_code_idx on public.room_players(room_code);
alter table public.rooms enable row level security;
alter table public.room_players enable row level security;
-- Demo inicial: lectura de salas y lista de participantes para clientes anon.
-- Para producción, sustituir estas políticas por RPC/Edge Functions con identidad
-- autenticada, límites de jugadores, control de host y validación server-side.
create policy "rooms readable" on public.rooms for select to anon, authenticated using (true);
create policy "rooms create" on public.rooms for insert to anon, authenticated with check (true);
create policy "players readable" on public.room_players for select to anon, authenticated using (true);
create policy "players join" on public.room_players for insert to anon, authenticated with check (true);
create policy "players update" on public.room_players for update to anon, authenticated using (true) with check (true);
alter publication supabase_realtime add table public.room_players;
alter publication supabase_realtime add table public.rooms;
