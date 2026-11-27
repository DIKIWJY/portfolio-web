-- =====================================================================
-- Migrasi untuk tampilan baru (WhatsApp, ID card, Cara kerja, Sertifikat).
--
-- Cara pakai: Supabase Dashboard -> SQL Editor -> New query -> tempel
-- seluruh isi file ini -> Run.
--
-- AMAN untuk database yang sudah berjalan:
--   * hanya MENAMBAH kolom dan tabel baru, tidak menghapus data apa pun
--   * TIDAK menyentuh fungsi is_admin(), jadi tidak perlu mengganti email
--   * bisa dijalankan berulang kali
-- Setelah ini, jalankan supabase/seed-diki.sql kalau ingin isi contohnya.
-- =====================================================================

-- 1. Kolom baru di pengaturan situs
alter table public.site_settings add column if not exists whatsapp text not null default '';
alter table public.site_settings add column if not exists avatar_url text not null default '';
alter table public.site_settings add column if not exists typed_words text not null default '';
alter table public.site_settings add column if not exists contact_heading text not null default '';
alter table public.site_settings add column if not exists contact_copy text not null default '';
alter table public.site_settings add column if not exists process_title text not null default '';
alter table public.site_settings add column if not exists process_lede text not null default '';

-- 2. Langkah cara kerja
create table if not exists public.process_steps (
  id          uuid primary key default gen_random_uuid(),
  title       text not null check (char_length(title) between 1 and 80),
  body        text not null default '' check (char_length(body) <= 400),
  tools       text[] not null default '{}',
  published   boolean not null default true,
  sort_order  integer not null default 0,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

create index if not exists process_steps_order_idx on public.process_steps (published, sort_order, created_at);

drop trigger if exists trg_process_steps_updated on public.process_steps;
create trigger trg_process_steps_updated
  before update on public.process_steps
  for each row execute function public.touch_updated_at();

-- 3. Sertifikat dan penghargaan
create table if not exists public.certificates (
  id          uuid primary key default gen_random_uuid(),
  title       text not null check (char_length(title) between 1 and 160),
  issuer      text not null default '',
  issued_at   text not null default '',
  kind        text not null default 'Pelatihan' check (kind in ('Penghargaan', 'Pelatihan')),
  description text not null default '' check (char_length(description) <= 400),
  image_url   text,
  verify_url  text not null default '',
  published   boolean not null default true,
  sort_order  integer not null default 0,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

create index if not exists certificates_order_idx on public.certificates (published, sort_order, created_at);

drop trigger if exists trg_certificates_updated on public.certificates;
create trigger trg_certificates_updated
  before update on public.certificates
  for each row execute function public.touch_updated_at();

-- 4. Row Level Security (memakai is_admin() yang sudah ada)
alter table public.process_steps enable row level security;
alter table public.certificates  enable row level security;

drop policy if exists "process read"   on public.process_steps;
drop policy if exists "process write"  on public.process_steps;
create policy "process read"  on public.process_steps for select to anon, authenticated using (published or public.is_admin());
create policy "process write" on public.process_steps for all    to authenticated using (public.is_admin()) with check (public.is_admin());

drop policy if exists "certificates read"  on public.certificates;
drop policy if exists "certificates write" on public.certificates;
create policy "certificates read"  on public.certificates for select to anon, authenticated using (published or public.is_admin());
create policy "certificates write" on public.certificates for all    to authenticated using (public.is_admin()) with check (public.is_admin());

-- 5. Minta Supabase memuat ulang skema supaya tabel baru langsung terbaca
notify pgrst, 'reload schema';
