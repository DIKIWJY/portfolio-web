-- =====================================================================
-- Data awal portofolio: Diki (dari CV_ATS_DIKI_3.pdf dan tampilan artifact)
-- Cara pakai: jalankan supabase/schema.sql (instalasi baru) atau
-- supabase/migration-tampilan-baru.sql (database yang sudah berjalan) dulu, lalu tempel seluruh file
-- ini di Supabase -> SQL Editor -> New query -> Run.
-- Aman dijalankan ulang: pengaturan ditimpa, proyek diperbarui lewat slug,
-- pengalaman dengan perusahaan yang sama diganti. Data lain tidak disentuh.
-- Semua teks bisa diubah lagi dari /admin.
-- =====================================================================

insert into public.site_settings (id, full_name, headline, tagline, location, email, available, availability_note, about, highlights, skills)
values (
  1,
  'Diki',
  'Full-Stack Developer',
  'Saya membangun sistem informasi untuk kebutuhan nyata: memantau dokumen kredit di PT Pupuk Sriwidjaja, menggantikan pencatatan manual di dinas, dan mengelola data peserta sertifikasi.',
  'Palembang, Sumatera Selatan',
  '2230803169@radenfatah.ac.id',
  true,
  'Full-Stack / Web Developer',
  'Saya biasa mulai dari masalahnya, baru kodenya. Di Dinas Pendidikan Kota Palembang saya mewawancarai staf dan menggambar use case dan ERD sebelum membangun sistemnya. Di PT Pupuk Sriwidjaja saya merancang tampilan di Figma, lalu membangun backend Golang dan frontend Next.js.

Saya lulusan S1 Sistem Informasi UIN Raden Fatah Palembang (IPK 3.75), pernah memimpin Study Club Sistem Informasi sebagai Ketua Umum, dan meraih Juara Harapan 1 Hackathon PTKIN 2025. Saya terbuka untuk posisi full-stack atau web developer.',
  '[{"value": "3.75", "label": "IPK S1 Sistem Informasi"}, {"value": "4", "label": "Sistem informasi dibangun"}, {"value": "3", "label": "Instansi tempat kerja praktik"}, {"value": "2", "label": "Juara tingkat nasional 2025"}]'::jsonb,
  '[{"group": "Backend", "items": ["Golang", "Gin", "GORM", "Laravel", "CodeIgniter"]}, {"group": "Frontend", "items": ["Next.js", "React JS", "TypeScript", "JavaScript", "Tailwind CSS"]}, {"group": "Data & DevOps", "items": ["PostgreSQL", "Docker", "MinIO", "Git"]}, {"group": "Desain & Analisis", "items": ["Figma", "Draw.io", "Bizagi Modeler"]}]'::jsonb
)
on conflict (id) do update set
  full_name = excluded.full_name, headline = excluded.headline, tagline = excluded.tagline,
  location = excluded.location, email = excluded.email, available = excluded.available,
  availability_note = excluded.availability_note, about = excluded.about,
  highlights = excluded.highlights, skills = excluded.skills;

-- Pengalaman
delete from public.experiences where company in ('PT Pupuk Sriwidjaja Palembang','Dinas Pendidikan Kota Palembang','PUSTIPD','PUSTIPD (Pusat Teknologi Informasi dan Pangkalan Data)','Study Club Sistem Informasi');

insert into public.experiences (role, company, location, period, is_current, summary, published, sort_order) values
  ('Kerja Praktik Full-Stack Developer', 'PT Pupuk Sriwidjaja Palembang', 'Palembang', 'April 2026 - Juli 2026', false, 'Full-stack pada sistem monitoring SKBDN, dengan Golang di backend dan Next.js di frontend.', true, 1),
  ('Kerja Praktik Full-Stack Developer', 'Dinas Pendidikan Kota Palembang', 'Palembang', 'Juli 2025 - Agustus 2025', false, 'Membangun SI-KP, sistem berbasis web pengganti pencatatan manual peserta kerja praktik.', true, 2),
  ('Kerja Praktik Web Developer', 'PUSTIPD', 'Palembang', 'Oktober 2024 - April 2025', false, 'Landing page dan fitur admin untuk sistem informasi LSP, dengan PHP dan CodeIgniter.', true, 3),
  ('Ketua Umum', 'Study Club Sistem Informasi', 'UIN Raden Fatah Palembang', '', false, 'Memimpin Study Club Sistem Informasi sebagai Ketua Umum.', true, 4);

-- Proyek
insert into public.projects (slug, title, summary, role, year, status, stack, repo_url, demo_url, problem, solution, result, featured, published, sort_order) values
  ('sistem-monitoring-skbdn', 'Sistem Monitoring SKBDN', 'Sistem untuk memantau Surat Kredit Berdokumen Dalam Negeri (SKBDN) di PT Pupuk Sriwidjaja: data diperbarui real-time dan dokumen PDF tersimpan rapi.', 'Full-Stack Developer (kerja praktik)', 2026, 'Contributor', array['Golang','Gin','GORM','Next.js','TypeScript','Tailwind CSS','PostgreSQL','MinIO','Docker']::text[], '', '', 'Departemen Teknologi Informasi membutuhkan cara untuk memantau SKBDN beserta dokumen PDF-nya dalam satu sistem.', 'Backend Golang dengan Gin dan GORM di atas PostgreSQL, dan frontend Next.js dengan TypeScript dan Tailwind CSS. Dokumen PDF disimpan di MinIO. Login memakai JWT dengan password di-hash bcrypt, dan perubahan data sampai ke layar lewat WebSocket tanpa memuat ulang halaman. Tampilannya saya rancang dulu di Figma.', 'Seluruh layanan (backend, frontend, database, penyimpanan dokumen) berjalan lewat Docker Compose, dari perancangan sampai pengujian.', true, true, 1),
  ('si-kp-dinas-pendidikan', 'SI-KP Dinas Pendidikan', 'Sistem Informasi Kerja Praktik untuk Dinas Pendidikan Kota Palembang: pendaftaran online, absensi, laporan akhir, penilaian, sertifikat, dan export CSV.', 'Full-Stack Developer (kerja praktik)', 2025, 'Archived', array[]::text[], '', '', 'Peserta kerja praktik di Dinas Pendidikan Kota Palembang masih dicatat secara manual.', 'Saya mengumpulkan kebutuhan lewat observasi dan wawancara dengan staf, lalu merancang sistem dengan use case diagram, class diagram, dan ERD. Pengerjaannya memakai metode Rapid Application Development (RAD). Mahasiswa mendaftar online, absen, dan mengunggah laporan akhir. Admin menilai, menerbitkan sertifikat, memantau lewat dashboard, dan mengekspor data ke CSV.', 'Sistem berbasis web yang dirancang untuk menggantikan pencatatan manual peserta kerja praktik.', true, true, 2),
  ('sistem-informasi-lsp', 'Sistem Informasi LSP', 'Landing page dan fitur admin untuk mengelola data peserta pada sistem informasi Lembaga Sertifikasi Profesi (LSP) di PUSTIPD, dengan tampilan responsif.', 'Web Developer (kerja praktik)', 2024, 'Contributor', array['PHP','CodeIgniter','Bootstrap','JavaScript']::text[], '', '', '', 'Saya mengerjakan frontend yang responsif untuk landing page dan beberapa fitur admin pengelolaan peserta. Kodenya dikerjakan bersama tim langsung di server lewat SSH di VS Code, dengan PHP dan CodeIgniter di backend serta HTML, CSS, Bootstrap, dan JavaScript di frontend.', '', false, true, 3),
  ('sim-study-club', 'SIM Study Club (Skripsi)', 'Sistem informasi manajemen berbasis Laravel untuk study club, disusun sebagai skripsi S1 Sistem Informasi.', 'Full-Stack Developer (skripsi)', null, 'Archived', array['Laravel','PHP']::text[], '', '', '', 'Sistem informasi manajemen dengan framework Laravel untuk mengelola kegiatan study club.', '', false, true, 4)
on conflict (slug) do update set
  title = excluded.title, summary = excluded.summary, role = excluded.role, year = excluded.year,
  status = excluded.status, stack = excluded.stack, problem = excluded.problem, solution = excluded.solution,
  result = excluded.result, featured = excluded.featured, published = excluded.published, sort_order = excluded.sort_order;

-- Tautan sosial
update public.site_settings set
  github_url = 'https://github.com/DIKIWJY/',
  linkedin_url = 'https://www.linkedin.com/in/diki-5603032b1/'
where id = 1;

-- =====================================================================
-- Tampilan baru: pengaturan tambahan, cara kerja, dan sertifikat.
-- Jalankan migration-tampilan-baru.sql dulu (menambah kolom dan tabel baru).
-- Nomor WhatsApp sengaja dikosongkan: isi lewat /admin/settings supaya
-- tombol WhatsApp aktif. Foto ID card juga diunggah dari sana.
-- =====================================================================

update public.site_settings set
  typed_words = 'Golang, Next.js, PostgreSQL, Figma',
  process_title = 'Dari masalah ke sistem yang dipakai',
  process_lede = 'Cara kerja yang sama saya pakai di setiap proyek, dari dinas pemerintahan sampai BUMN.',
  contact_heading = 'Let''s build something useful together.',
  contact_copy = 'Saya terbuka untuk peran Full-Stack Developer. Cara tercepat adalah chat langsung lewat WhatsApp, tanpa perlu mengisi form.'
where id = 1;

-- Kerja praktik di PT Pupuk Sriwidjaja ditandai sedang berjalan.
update public.experiences set is_current = true where company = 'PT Pupuk Sriwidjaja Palembang';

-- Cara kerja
delete from public.process_steps where title in ('Pahami masalahnya','Rancang tampilannya','Bangun sistemnya','Rilis dan rawat');

insert into public.process_steps (title, body, tools, published, sort_order) values
  ('Pahami masalahnya', 'Wawancara pengguna, petakan alur kerja, lalu tuangkan ke use case dan ERD sebelum menulis kode.', array['Draw.io','Bizagi Modeler']::text[], true, 0),
  ('Rancang tampilannya', 'Wireframe dan prototipe di Figma, divalidasi dulu dengan pengguna supaya tidak bongkar ulang.', array['Figma','Tailwind CSS']::text[], true, 1),
  ('Bangun sistemnya', 'Backend dan API yang rapi, frontend yang responsif, data tersimpan aman dan mudah dilacak.', array['Golang','Gin','GORM','Laravel','Next.js']::text[], true, 2),
  ('Rilis dan rawat', 'Uji, deploy, pantau, lalu perbaiki berdasarkan masukan nyata dari pengguna di lapangan.', array['PostgreSQL','Docker','MinIO','Git']::text[], true, 3);

-- Sertifikat dan penghargaan (gambar sertifikat diunggah dari /admin/certificates)
delete from public.certificates where title in (
  'Juara Harapan 1 Mini Hackathon KST PTKIN 2025',
  'Juara 3 Lomba Digital Poster Tingkat Nasional WPS Fair Polsri 2025',
  'Juara Harapan 3 Kompetisi Poster dan Infografis KST PTKIN 2025',
  'Mahasiswa Berprestasi Non Akademik Tingkat Fakultas',
  'Proyek Terbaik Bootcamp Laravel Web Developer Batch 68',
  'Peserta Terbaik Bootcamp Laravel Web Developer Batch 68',
  'Cybersecurity for Businesses - The Fundamental Edition',
  'Spec-Driven Development dengan Kiro',
  'Belajar Dasar Cloud dan Gen AI di AWS',
  'Belajar Back-End Pemula dengan JavaScript',
  'Belajar Dasar Pemrograman JavaScript',
  'Bootcamp Laravel Web Development'
);

insert into public.certificates (title, issuer, issued_at, kind, description, published, sort_order) values
  ('Juara Harapan 1 Mini Hackathon KST PTKIN 2025', 'FORDEK Fakultas Sains dan Teknologi PTKIN se-Indonesia', 'September 2025', 'Penghargaan', 'Lomba mini hackathon tingkat nasional bertema Islamic Apps & Web. Tim membangun HalGo (Halal Go), aplikasi web berbasis PHP (CodeIgniter).', true, 0),
  ('Juara 3 Lomba Digital Poster Tingkat Nasional WPS Fair Polsri 2025', 'Warta Politeknik Sriwijaya (WPS POLSRI)', 'Oktober 2025', 'Penghargaan', 'Poster digital berjudul "Modernisasi Berjiwa Nusantara" dengan subtema digitalisasi.', true, 1),
  ('Juara Harapan 3 Kompetisi Poster dan Infografis KST PTKIN 2025', 'FORDEK Fakultas Sains dan Teknologi PTKIN se-Indonesia', '2025', 'Penghargaan', 'Poster tingkat nasional berjudul "Eco Masjid Digital".', true, 2),
  ('Mahasiswa Berprestasi Non Akademik Tingkat Fakultas', 'Fakultas Sains dan Teknologi UIN Raden Fatah Palembang', 'Desember 2025', 'Penghargaan', 'Terpilih atas capaian di bidang non akademik selama masa studi.', true, 3),
  ('Proyek Terbaik Bootcamp Laravel Web Developer Batch 68', 'Sanbercode', 'Agustus 2025', 'Penghargaan', 'ReviewBook, aplikasi web review buku berbasis Laravel, terpilih sebagai proyek terbaik.', true, 4),
  ('Peserta Terbaik Bootcamp Laravel Web Developer Batch 68', 'Sanbercode', 'Agustus 2025', 'Penghargaan', 'Diumumkan melalui kanal Instagram resmi Sanbercode.', true, 5),
  ('Cybersecurity for Businesses - The Fundamental Edition', 'EC-Council (CodeRed)', 'November 2026', 'Pelatihan', 'Dasar keamanan siber: mitigasi risiko ancaman digital dan perlindungan aset informasi.', true, 6),
  ('Spec-Driven Development dengan Kiro', 'Dicoding Indonesia', 'April 2026', 'Pelatihan', 'Spesifikasi aplikasi dari requirements, design, sampai task, dengan alur kerja berbantuan AI.', true, 7),
  ('Belajar Dasar Cloud dan Gen AI di AWS', 'Dicoding Indonesia', 'Februari 2026', 'Pelatihan', 'EC2, S3, DynamoDB, IAM, CloudWatch, serta dasar machine learning dan generative AI.', true, 8),
  ('Belajar Back-End Pemula dengan JavaScript', 'Dicoding Indonesia', 'Maret 2026', 'Pelatihan', 'RESTful API dengan Node.js dan Hapi, deployment ke Amazon EC2, pengujian dengan Postman.', true, 9),
  ('Belajar Dasar Pemrograman JavaScript', 'Dicoding Indonesia', 'Februari 2026', 'Pelatihan', 'Struktur data, OOP dan functional programming, modul ES, serta asynchronous dengan async-await.', true, 10),
  ('Bootcamp Laravel Web Development', 'Sanbercode', 'Juli 2025', 'Pelatihan', 'PHP OOP, MySQL dan ERD, Git, serta Laravel: MVC, migration, Eloquent ORM, CRUD, dan deployment.', true, 11);
