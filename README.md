```markdown
# ASIK (Aspirasi Mahasiswa UTY)

Platform penyampaian aspirasi mahasiswa berbasis privasi untuk Universitas Teknologi Yogyakarta (UTY) dan HIMATIKA. ASIK memungkinkan mahasiswa memberikan umpan balik, saran, dan kritik secara anonim, sementara identitas asli (PII) dilindungi secara ketat dan hanya dapat diakses oleh admin untuk keperluan verifikasi.

![Next.js](https://img.shields.io/badge/Next.js-14.2-black?style=flat-square&logo=next.js)
![TypeScript](https://img.shields.io/badge/TypeScript-5.7-blue?style=flat-square&logo=typescript)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.4-38B2AC?style=flat-square&logo=tailwind-css)
![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL-3ECF8E?style=flat-square&logo=supabase)

---

## 📖 Tentang ASIK

Mahasiswa seringkali ragu menyampaikan aspirasi karena takut akan konsekuensi atau masalah privasi. **ASIK** hadir sebagai jembatan yang aman: mahasiswa dapat mengirim masukan tanpa perlu membuat akun, dan pihak kampus/HIMATIKA memiliki *dashboard* terpusat untuk menindaklanjuti aspirasi tersebut. 

Aplikasi ini menerapkan **Row Level Security (RLS)** di tingkat database. Aspirasi yang sudah ditindaklanjuti oleh admin akan dipublikasikan di *feed* publik, namun 100% bebas dari identitas asli (Nama & NPM).

## ✨ Fitur Utama

- **Pengiriman Anonim**: Formulir aspirasi tanpa perlu registrasi akun.
- **Proteksi Anti-Spam**: Dilengkapi dengan perlindungan *Honeypot* dan *Time-gate* untuk mencegah bot.
- **Dashboard Admin Terpusat**: Admin dapat melihat detail identitas (Nama & NPM) untuk verifikasi internal, mengubah status (Baru, Diproses, Ditindaklanjuti, Ditolak), serta memberikan catatan tindak lanjut.
- **Feed Publik Transparan**: Menampilkan aspirasi yang telah ditindaklanjuti secara anonim.
- **Desain Responsif & Premium**: Antarmuka *mobile-first* yang dilengkapi animasi halus menggunakan Framer Motion.
- **Ekspor Laporan**: Admin dapat mengunduh data aspirasi dalam format PDF dan Excel.
- **Keamanan Tingkat Lanjut**: RLS Supabase memastikan data *Personally Identifiable Information* (PII) tidak akan bocor ke publik.

## 🛠️ Tech Stack

- **Framework**: Next.js 14 (App Router)
- **Bahasa**: TypeScript
- **Styling**: Tailwind CSS, Lucide Icons, Framer Motion (Animasi)
- **Database & Auth**: Supabase (PostgreSQL, RLS)
- **Library Tambahan**: SheetJS (`xlsx`) untuk ekspor Excel.
```

---

### BAGIAN 2: Panduan Instalasi (Langkah 1-3)
*(Lanjutkan paste di bawah Bagian 1)*

```markdown
## 🚀 Panduan Instalasi Lokal

### Prasyarat
- Node.js (v18 atau lebih baru)
- NPM
- Akun Supabase (Gratis)

### Langkah-langkah

1. **Clone Repositori**
   ```bash
   git clone https://github.com/ZenSukaSayur/ASIK-UTY.git
   cd ASIK-UTY
   ```

2. **Instal Dependensi**
   ```bash
   npm install
   ```

3. **Konfigurasi Environment**
   Salin file `.env.example` menjadi `.env.local`, lalu isi dengan kredensial Supabase Anda:
   ```bash
   cp .env.example .env.local
   ```
   Buka file `.env.local` dan isi:
   ```env
   NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
   ```
```

---

### BAGIAN 3: Panduan Instalasi (Langkah 4-5) & Struktur Folder
*(Lanjutkan paste di bawah Bagian 2)*

```markdown
4. **Setup Database Supabase**
   - Buka **SQL Editor** di dashboard Supabase Anda.
   - Jalankan query yang ada di dalam file `database/schema.sql`.
   - Jalankan query yang ada di dalam file `database/seed.sql` (untuk membuat admin pertama).

5. **Jalankan Aplikasi**
   ```bash
   npm run dev
   ```
   Buka [http://localhost:3000](http://localhost:3000) di browser Anda.

## 📁 Struktur Proyek

```text
├── database/             # File SQL (Schema & Seed)
├── public/               # Aset statis (Logo Kampus & HIMATIKA)
├── src/
│   ├── app/              # Halaman Next.js (App Router)
│   │   ├── admin/        # Rute Dashboard Admin
│   │   ├── aspirasi/     # Rute Feed Publik
│   │   └── page.tsx      # Halaman Utama (Form)
│   ├── components/       # Komponen UI Reusable
│   └── lib/              # Konfigurasi Supabase & Utilitas
├── .env.example
├── package.json
└── tailwind.config.ts
```
```

---

### BAGIAN 4: Gambar Pratinjau & Footer
*(Lanjutkan paste paling bawah)*

```markdown
## 📸 Pratinjau Antarmuka

| Halaman Utama (Form) | Dashboard Admin |
| :---: | :---: |
| ![Home](docs/images/home-desktop.png) | ![Admin](docs/images/admin-dashboard.png) |

| Feed Publik | Tampilan Mobile |
| :---: | :---: |
| ![Feed](docs/images/public-feed.png) | ![Mobile](docs/images/home-mobile.png) |

---
*Dikembangkan untuk keperluan internal HIMATIKA Universitas Teknologi Yogyakarta.*
```

---
**Langkah Terakhir:**
Setelah keempat bagian itu digabung (tanpa tulisan "BAGIAN 1" dll) dan disimpan, jalankan perintah ini di terminal:
```bash
git add README.md
git commit -m "docs: fix readme formatting"
git push origin main
```
