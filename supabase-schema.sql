create extension if not exists pgcrypto;
create table if not exists public.properties (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 kind text not null check (kind in ('sale','rent')), type text not null check (type in ('Apartment','Independent house','Plot')),
 title text not null check (char_length(title) between 3 and 80), city text not null, area text not null,
 price numeric not null check(price>0), beds int not null default 0, baths int not null default 0,
 size numeric not null check(size>0), phone text not null, photo text, description text not null default '', created_at timestamptz not null default now()
);
alter table public.properties enable row level security;
grant select on public.properties to anon, authenticated;
grant insert, update, delete on public.properties to authenticated;
drop policy if exists "Public can read listings" on public.properties;
create policy "Public can read listings" on public.properties for select using(true);
drop policy if exists "Owners insert listings" on public.properties;
create policy "Owners insert listings" on public.properties for insert to authenticated with check(auth.uid()=owner_id);
drop policy if exists "Owners update listings" on public.properties;
create policy "Owners update listings" on public.properties for update to authenticated using(auth.uid()=owner_id) with check(auth.uid()=owner_id);
drop policy if exists "Owners delete listings" on public.properties;
create policy "Owners delete listings" on public.properties for delete to authenticated using(auth.uid()=owner_id);
