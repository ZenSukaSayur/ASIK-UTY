-- ASIK MVP schema for Supabase. Apply in the SQL Editor or through a migration.

create table public.aspirasi (
  id uuid primary key default gen_random_uuid(),
  nama text,
  npm text,
  kategori text not null,
  judul text not null,
  isi text not null,
  status text not null default 'baru',
  tindak_lanjuti text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint aspirasi_status_check check (
    status in ('baru', 'diproses', 'ditindaklanjuti', 'ditolak', 'disembunyikan')
  ),
  constraint aspirasi_kategori_check check (
    kategori in ('Akademik', 'Fasilitas', 'Kemahasiswaan', 'Lainnya')
  ),
  constraint aspirasi_npm_check check (npm is null or npm ~ '^[0-9]{8,10}$')
);

create table public.admin_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null unique,
  nama text,
  created_at timestamptz not null default now()
);

create index aspirasi_created_at_idx on public.aspirasi (created_at desc);
create index aspirasi_status_created_at_idx on public.aspirasi (status, created_at desc);
create index aspirasi_kategori_idx on public.aspirasi (kategori);

create function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger aspirasi_set_updated_at
before update on public.aspirasi
for each row execute function public.set_updated_at();

alter table public.aspirasi enable row level security;
alter table public.admin_profiles enable row level security;

-- Start from no client privileges; expose only the columns each client needs.
revoke all on table public.aspirasi from anon, authenticated;
revoke all on table public.admin_profiles from anon, authenticated;
grant insert (nama, npm, kategori, judul, isi) on public.aspirasi to anon;
grant select (id, kategori, judul, isi, status, tindak_lanjuti, created_at)
  on public.aspirasi to anon;
grant select on public.aspirasi to authenticated;
grant update (status, tindak_lanjuti, updated_at) on public.aspirasi to authenticated;
grant delete on public.aspirasi to authenticated;
grant select on public.admin_profiles to authenticated;

create policy "Public insert aspirasi"
on public.aspirasi for insert to anon
with check (status = 'baru' and tindak_lanjuti is null);

create policy "Public read acted-upon aspirasi"
on public.aspirasi for select to anon
using (status = 'ditindaklanjuti');

create policy "Admin read aspirasi"
on public.aspirasi for select to authenticated
using (exists (
  select 1 from public.admin_profiles ap where ap.id = (select auth.uid())
));

create policy "Admin update aspirasi"
on public.aspirasi for update to authenticated
using (exists (
  select 1 from public.admin_profiles ap where ap.id = (select auth.uid())
))
with check (exists (
  select 1 from public.admin_profiles ap where ap.id = (select auth.uid())
));

create policy "Admin delete aspirasi"
on public.aspirasi for delete to authenticated
using (exists (
  select 1 from public.admin_profiles ap where ap.id = (select auth.uid())
));

create policy "Admin read own profile"
on public.admin_profiles for select to authenticated
using (id = (select auth.uid()));
