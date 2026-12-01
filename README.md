<div align="center">

# 📢 ASIK — Aspirasi Mahasiswa UTY

**Suara mahasiswa, ditindaklanjuti secara transparan dan aman.**  
Platform penyampaian aspirasi, kritik membangun, dan saran resmi mahasiswa Universitas Teknologi Yogyakarta.

<p>
  <img src="https://img.shields.io/badge/Next.js-14.2-000000?style=for-the-badge&logo=nextdotjs&logoColor=white" alt="Next.js 14.2" />
  <img src="https://img.shields.io/badge/TypeScript-5.7-3178C6?style=for-the-badge&logo=typescript&logoColor=white" alt="TypeScript 5.7" />
  <img src="https://img.shields.io/badge/Tailwind_CSS-3.4-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white" alt="Tailwind CSS 3.4" />
  <img src="https://img.shields.io/badge/Supabase-Postgres_%2B_RLS-3FCF8E?style=for-the-badge&logo=supabase&logoColor=white" alt="Supabase" />
</p>

</div>

---

## 📖 Tentang ASIK

**ASIK (Aspirasi Mahasiswa)** adalah kanal umpan balik digital yang mengutamakan privasi mahasiswa untuk lingkungan **Universitas Teknologi Yogyakarta (UTY)** dan **HIMATIKA UTY**.

Mahasiswa dapat menyampaikan masukan terkait akademik, fasilitas kampus, maupun kemahasiswaan tanpa perlu login. Identitas pengirim (Nama dan NPM) dilindungi di tingkat database melalui **PostgreSQL Row Level Security (RLS)** dan *Column-Level Privileges*—hanya dapat diakses oleh administrator terverifikasi untuk validasi mahasiswa aktif. Saat suatu aspirasi selesai ditangani, aspirasi beserta tanggapan resmi kampus dipublikasikan di **Feed Publik secara 100% anonim**.

---

## ✨ Fitur Utama

- 🔒 **100% Anonim di Publik & Terproteksi RLS** — Data pribadi (`nama`, `npm`) tidak pernah terekspos ke endpoint publik (`anon`), baik di API maupun antarmuka.
- 📝 **Formulir Aspirasi dengan Anti-Spam** — Validasi input ketat (NPM 8–10 digit, batas panjang judul & uraian), *honeypot field*, serta jeda pengisian minimum 3 detik.
- ⚡ **Status Real-time & Transparansi Alur** — Alur penanganan 4 tahap (*Pengiriman → Disposisi → Pembahasan → Publikasi*) serta halaman Feed Publik (`/aspirasi`) untuk melacak aspirasi yang telah ditindaklanjuti.
- 📊 **Dashboard Moderasi Admin** — Ringkasan metrik status (`Menunggu`, `Diproses`, `Ditindaklanjuti`, `Ditolak`), filter cepat, dan **Side-Drawer Panel** untuk memperbarui status serta menulis tanggapan resmi.
- 🏷️ **Manajemen Kategori & Laporan Ekspor** — Tambah/hapus kategori secara dinamis langsung dari database, ekspor rekapitulasi ke Excel (`.xlsx`), dan cetak laporan siap-PDF.
- 📱 **Responsif & Aksesibel** — Antarmuka bersih dari layar ponsel hingga desktop (lengkap dengan navigasi bawah khusus admin di mobile), animasi halus berbasis GPU, serta fokus keyboard yang jelas.

---

## 🛠️ Tech Stack

| Lapisan | Teknologi |
|---|---|
| **Framework** | [Next.js 14](https://nextjs.org/) (App Router) & React 18 |
| **Bahasa** | [TypeScript 5.7](https://www.typescriptlang.org/) |
| **Styling & Animasi** | [Tailwind CSS 3.4](https://tailwindcss.com/), [Framer Motion](https://www.framer.com/motion/), [Lucide Icons](https://lucide.dev/) |
| **Backend & Auth** | [Supabase](https://supabase.com/) (PostgreSQL, Auth, Row Level Security) |
| **Ekspor Data** | [SheetJS (`xlsx`)](https://sheetjs.com/) & CSS `@media print` |

---

## 🚀 Panduan Instalasi (Untuk Pengurus HIMATIKA)

Ikuti langkah berikut untuk menjalankan proyek ini secara lokal atau menyiapkan environment produksi baru.

### 1. Clone Repositori & Instal Dependensi

```bash
git clone https://github.com/ZenSukaSayur/ASIK-UTY.git
cd ASIK-UTY
npm install
```

### 2. Siapkan Database & Auth di Supabase

1. Buat proyek baru di [Supabase Dashboard](https://supabase.com/dashboard).
2. Buka **SQL Editor**, salin seluruh isi file [`database/schema.sql`](./database/schema.sql), lalu jalankan (*Run*). Skrip ini akan membuat tabel `public.aspirasi`, `public.admin_profiles`, indeks, *trigger* `updated_at`, serta kebijakan RLS & hak akses kolom.
3. Buat tabel `public.kategori` untuk kategori dinamis pada formulir & halaman admin:

```sql
create table if not exists public.kategori (
  id uuid primary key default gen_random_uuid(),
  nama text not null unique,
  created_at timestamptz not null default now()
);

alter table public.kategori enable row level security;

create policy "Public read kategori"
on public.kategori for select to anon, authenticated
using (true);

create policy "Admin manage kategori"
on public.kategori for all to authenticated
using (exists (
  select 1 from public.admin_profiles ap where ap.id = (select auth.uid())
))
with check (exists (
  select 1 from public.admin_profiles ap where ap.id = (select auth.uid())
));
```

4. **Buat Akun Admin Pertama:**
   - Tambahkan user admin melalui menu **Authentication → Users → Add user** di dashboard Supabase.
   - Jalankan query dari [`database/seed.sql`](./database/seed.sql) dengan mengganti email sesuai akun yang baru dibuat:

```sql
INSERT INTO public.admin_profiles (id, email, nama)
SELECT id, email, 'Admin HIMATIKA'
FROM auth.users
WHERE email = 'admin@example.com'
ON CONFLICT (id) DO NOTHING;
```

### 3. Konfigurasi Environment Variables

Salin template `.env.example` menjadi `.env.local`:

```bash
cp .env.example .env.local
```

Buka `.env.local` dan isi kredensial dari **Project Settings → API** di dashboard Supabase Anda:

```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
```

> ⚠️ **Penting:** Jangan pernah membagikan atau meng-commit file `.env.local` maupun *Service Role Key* ke GitHub.

### 4. Jalankan Server Development

```bash
npm run dev
```

Buka [http://localhost:3000](http://localhost:3000) di browser:
- **Portal Mahasiswa & Form Aspirasi:** `/`
- **Feed Aspirasi Publik:** `/aspirasi`
- **Portal Login Admin (Akses Langsung):** `/admin/login`

---

## 📁 Struktur Folder

```text
ASIK-UTY/
├── database/
│   ├── schema.sql              # Skema PostgreSQL, trigger, RLS, & hak akses kolom
│   ├── seed.sql                # Template SQL untuk registrasi admin_profiles
│   └── API.md                  # Dokumentasi kontrak PostgREST & model keamanan
├── public/
│   ├── images/                 # Aset logo resmi UTY & HIMATIKA
│   └── design-reference/       # Blueprint referensi UI/UX (SVG & PNG)
├── src/
│   ├── app/
│   │   ├── page.tsx            # Beranda & Formulir Aspirasi Mahasiswa
│   │   ├── aspirasi/page.tsx   # Feed Publik aspirasi yang ditindaklanjuti
│   │   ├── layout.tsx          # Root layout aplikasi
│   │   ├── globals.css         # Konfigurasi Tailwind, animasi, & aturan print PDF
│   │   └── admin/
│   │       ├── login/page.tsx      # Halaman autentikasi administrator
│   │       ├── aspirasi/page.tsx   # Dashboard Overview & Side-Drawer moderasi
│   │       ├── kelola/page.tsx     # Antrean kelola aspirasi aktif
│   │       └── kategori/page.tsx   # Manajemen kategori & ekspor Excel/PDF
│   ├── components/
│   │   ├── LayoutShell.tsx     # Pemisah layout publik vs panel admin
│   │   └── Navigation.tsx      # Navbar responsif & tautan logo resmi
│   └── lib/
│       └── supabase.ts         # Klien Supabase (admin session & anonymous public)
├── .env.example                # Template variabel environment
└── .gitignore                  # Pengecualian .env.local, node_modules, & .next
```

---

<div align="center">

Built with ❤️ by **HIMATIKA UTY**

</div>
