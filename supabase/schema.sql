-- Silvester 2026 – Supabase Datenbankschema
-- Im Supabase SQL Editor vollständig ausführen.
-- Öffentliche Gästeliste: Namen, Zusagen und Begleitpersonen sind für Besucher sichtbar.
-- Private Nachrichten werden getrennt gespeichert und sind NICHT öffentlich lesbar.

create extension if not exists pgcrypto;

create table if not exists public.guest_rsvps (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(trim(name)) between 1 and 80),
  attending boolean not null,
  companions text[] not null default '{}',
  created_at timestamptz not null default now()
);

create table if not exists public.guest_messages (
  id uuid primary key default gen_random_uuid(),
  guest_rsvp_id uuid references public.guest_rsvps(id) on delete cascade,
  message text not null check (char_length(trim(message)) between 1 and 1000),
  created_at timestamptz not null default now()
);

create table if not exists public.song_requests (
  id uuid primary key default gen_random_uuid(),
  song_artist text check (song_artist is null or char_length(song_artist) <= 180),
  spotify_url text check (spotify_url is null or (char_length(spotify_url) <= 500 and spotify_url like 'https://open.spotify.com/%')),
  requested_by text check (requested_by is null or char_length(requested_by) <= 80),
  created_at timestamptz not null default now(),
  constraint song_request_has_content check (
    (song_artist is not null and length(trim(song_artist)) > 0)
    or (spotify_url is not null and length(trim(spotify_url)) > 0)
  )
);

alter table public.guest_rsvps enable row level security;
alter table public.guest_messages enable row level security;
alter table public.song_requests enable row level security;

-- Jeder darf die Gästeliste sehen und eine Zu-/Absage einreichen.
drop policy if exists "Public can read guest list" on public.guest_rsvps;
create policy "Public can read guest list"
  on public.guest_rsvps for select to anon, authenticated using (true);

drop policy if exists "Public can submit RSVP" on public.guest_rsvps;
create policy "Public can submit RSVP"
  on public.guest_rsvps for insert to anon, authenticated
  with check (true);

-- Nachrichten dürfen eingereicht, aber nicht öffentlich ausgelesen werden.
drop policy if exists "Public can submit private guest messages" on public.guest_messages;
create policy "Public can submit private guest messages"
  on public.guest_messages for insert to anon, authenticated
  with check (true);

-- Musikwünsche können eingereicht und von allen Gästen angesehen werden.
drop policy if exists "Public can read song requests" on public.song_requests;
create policy "Public can read song requests"
  on public.song_requests for select to anon, authenticated using (true);

drop policy if exists "Public can submit song requests" on public.song_requests;
create policy "Public can submit song requests"
  on public.song_requests for insert to anon, authenticated
  with check (true);

grant usage on schema public to anon, authenticated;
grant select, insert on public.guest_rsvps to anon, authenticated;
grant insert on public.guest_messages to anon, authenticated;
grant select, insert on public.song_requests to anon, authenticated;
