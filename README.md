# ASIK (Aspirasi Mahasiswa UTY)

ASIK is a privacy-first student feedback and aspiration platform built for Universitas Teknologi Yogyakarta (UTY) and HIMATIKA. It enables students to submit constructive feedback safely while ensuring personally identifiable information (PII) remains strictly isolated inside PostgreSQL and acted-upon responses are published anonymously to the public feed.

![Next.js](https://img.shields.io/badge/Next.js-14.2-000000?style=flat-square&logo=nextdotjs&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-5.7-3178C6?style=flat-square&logo=typescript&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.4-06B6D4?style=flat-square&logo=tailwindcss&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-Postgres_%26_RLS-3FCF8E?style=flat-square&logo=supabase&logoColor=white)

---

## Key Features

- **Anonymous Submission & Public Feed**: Students can submit aspirations without creating an account. Submitted entries include validation, spam protection (honeypot field and 3-second submission gate), and automatic anonymization on the public `/aspirasi` feed once resolved.
- **Admin Moderation Dashboard**: Verified administrators can review submissions in a structured table, filter by status or category, and manage status transitions (`Baru`, `Diproses`, `Ditindaklanjuti`, `Ditolak`, `Disembunyikan`) with official institutional responses via a right-side moderation drawer.
- **Supabase RLS Security**: Enforces PostgreSQL Row Level Security and column-level privileges (`database/schema.sql`). Unauthenticated callers (`anon`) can only insert new submissions and read non-PII columns of acted-upon entries, keeping student names and NPM numbers accessible exclusively to authenticated `admin_profiles` users.
- **Responsive UI & Reporting**: Adapts seamlessly across desktop (fixed admin sidebar) and mobile (bottom navigation bar) viewports, includes GPU-accelerated transitions, dynamic category management (`public.kategori`), Excel (`.xlsx`) export, and clean print-ready PDF styling.

---

## Tech Stack

- **Framework**: Next.js 14 (App Router), React 18, TypeScript
- **Styling**: Tailwind CSS 3.4, Lucide React
- **Animations**: Framer Motion
- **Backend & Auth**: Supabase (PostgreSQL, Row Level Security, Supabase Auth)
- **Reporting**: SheetJS (`xlsx`) and CSS `@media print`

---

## Local Setup Instructions

Follow these steps to run the application locally or provision a new environment:

1. **Clone the repository**

   ```bash
   git clone https://github.com/ZenSukaSayur/ASIK-UTY.git
   cd ASIK-UTY
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Configure environment variables**

   Copy `.env.example` to `.env.local` and supply your Supabase project credentials (`NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`):

   ```bash
   cp .env.example .env.local
   ```

   ```env
   NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
   ```

4. **Database setup**

   Open the **SQL Editor** in your Supabase dashboard and run the scripts inside the `database/` directory:
   - Execute `database/schema.sql` to create the `public.aspirasi` and `public.admin_profiles` tables, triggers, column grants, and RLS policies.
   - Create an admin user in **Authentication → Users**, then adapt and run `database/seed.sql` to register the user in `public.admin_profiles`.
   - Ensure the `public.kategori` table (`id`, `nama`, `created_at`) is provisioned with read access for `anon`/`authenticated` and write access restricted to verified admins.

5. **Run the development server**

   ```bash
   npm run dev
   ```

   The application will be available at `http://localhost:3000`:
   - Public Form & Overview: `/`
   - Public Feed: `/aspirasi`
   - Admin Portal Login: `/admin/login`

---

## Project Structure

```text
ASIK-UTY/
├── database/
│   ├── API.md                  # PostgREST contract and security rules
│   ├── schema.sql              # Tables, triggers, column grants, and RLS policies
│   └── seed.sql                # Admin profile provisioning template
├── src/
│   ├── app/
│   │   ├── page.tsx            # Public submission form and feed preview
│   │   ├── aspirasi/page.tsx   # Anonymized public feed of resolved items
│   │   ├── globals.css         # Tailwind layers and print rules
│   │   ├── layout.tsx          # Root HTML layout
│   │   └── admin/              # Protected moderation dashboard routes
│   ├── components/
│   │   ├── LayoutShell.tsx     # Public vs. admin shell layout wrapper
│   │   └── Navigation.tsx      # Public header navigation
│   └── lib/
│       └── supabase.ts         # Supabase client instances and shared types
├── .env.example                # Environment variable placeholders
└── .gitignore                  # Excludes .env.local, node_modules, and .next
```

---

Maintained by **HIMATIKA — Universitas Teknologi Yogyakarta**
