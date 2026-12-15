-- FIRMAN MARKETING — baseline Supabase schema dengan allowlist admin.
-- Jalankan sekali di Supabase SQL Editor setelah membuat project.
create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.properties (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  location text,
  price text,
  type text,
  status text not null default 'Tersedia',
  image_url text,
  description text,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.feedback (
  id uuid primary key default gen_random_uuid(),
  name text,
  category text,
  message text not null,
  created_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;
alter table public.properties enable row level security;
alter table public.feedback enable row level security;

-- Admin hanya dapat membaca baris allowlist miliknya sendiri.
drop policy if exists "Admin can read own role" on public.admin_users;
create policy "Admin can read own role" on public.admin_users
  for select to authenticated using (user_id = auth.uid());

-- Publik hanya membaca properti yang sudah diterbitkan.
drop policy if exists "Public can read published properties" on public.properties;
create policy "Public can read published properties" on public.properties
  for select to anon, authenticated using (published = true);

-- Hanya UUID yang dimasukkan pemilik ke admin_users yang boleh mengelola properti.
drop policy if exists "Authenticated manage properties" on public.properties;
drop policy if exists "Admins manage properties" on public.properties;
create policy "Admins manage properties" on public.properties
  for all to authenticated
  using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
  with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

-- Form masukan dapat dikirim publik, tetapi hanya admin allowlist yang dapat membaca/mengelola.
drop policy if exists "Public submit feedback" on public.feedback;
create policy "Public submit feedback" on public.feedback
  for insert to anon, authenticated with check (
    message is not null and length(trim(message)) between 1 and 5000
  );
drop policy if exists "Authenticated read feedback" on public.feedback;
drop policy if exists "Authenticated manage feedback" on public.feedback;
drop policy if exists "Admins read feedback" on public.feedback;
drop policy if exists "Admins update feedback" on public.feedback;
create policy "Admins read feedback" on public.feedback
  for select to authenticated using (
    exists (select 1 from public.admin_users a where a.user_id = auth.uid())
  );
create policy "Admins update feedback" on public.feedback
  for update to authenticated
  using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
  with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

-- Setelah membuat user admin di Authentication > Users, jalankan perintah berikut
-- dengan UUID user tersebut (ganti UUID contoh):
-- insert into public.admin_users (user_id) values ('00000000-0000-0000-0000-000000000000');
-- Jangan aktifkan pendaftaran publik admin. Jangan pernah menaruh service_role key di frontend.
