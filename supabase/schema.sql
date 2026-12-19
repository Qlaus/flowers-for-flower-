-- Bu Anın Çiçeği — istatistik tablosu
-- Supabase → SQL Editor'de bir kez çalıştır. En alttaki e-postayı kendininkiyle değiştir.

create table if not exists public.events (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  type        text not null check (type in ('visit', 'new', 'save')),
  seed        text check (seed ~ '^[0-9]{14}$'),
  style       text check (char_length(style) <= 20),
  flower      text check (char_length(flower) <= 60),
  visitor     uuid,
  first_visit boolean not null default false,
  shared      boolean not null default false,
  device      text check (device in ('mobile', 'tablet', 'desktop')),
  screen      text check (char_length(screen) <= 20),
  lang        text check (char_length(lang) <= 20),
  referrer    text check (char_length(referrer) <= 120)
);
create index if not exists events_created_at_idx on public.events (created_at desc);
alter table public.events enable row level security;

-- Paneli görebilecek e-postalar. API'den okunamaz/yazılamaz.
create table if not exists public.admins (email text primary key);
alter table public.admins enable row level security;

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins where email = auth.jwt() ->> 'email');
$$;

-- Herkes olay ekleyebilir (geçmiş/gelecek tarihli değil); yalnızca adminler okuyabilir.
drop policy if exists "log events" on public.events;
create policy "log events" on public.events for insert to anon, authenticated
  with check (created_at between now() - interval '5 minutes' and now() + interval '5 minutes');

drop policy if exists "admins read events" on public.events;
create policy "admins read events" on public.events for select to authenticated
  using (public.is_admin());

grant insert on public.events to anon, authenticated;
grant select on public.events to authenticated;

insert into public.admins (email) values ('SENIN-EPOSTAN@ornek.com')
  on conflict do nothing;

-- API'nin yeni tabloları hemen görmesi için
notify pgrst, 'reload schema';
