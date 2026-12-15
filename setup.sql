-- Einmal im Supabase SQL Editor ausführen.
-- Alle angemeldeten Nutzer dieses Projekts (du + Partner) teilen Rezepte und Einkaufsliste.
-- Neue Registrierungen sind abgeschaltet (siehe Anleitung), es gibt also nur die Konten, die du anlegst.
create table if not exists recipes (
  id text primary key,
  user_id uuid default auth.uid() references auth.users on delete set null,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists shopping (
  id text primary key,
  user_id uuid default auth.uid() references auth.users on delete set null,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table recipes enable row level security;
alter table shopping enable row level security;
create policy "haushalt rezepte" on recipes for all to authenticated using (true) with check (true);
create policy "haushalt einkaufsliste" on shopping for all to authenticated using (true) with check (true);
