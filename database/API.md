# ASIK Database & API Contract

This document details the backend storage, Row Level Security (RLS) enforcement, and Supabase PostgREST endpoints for the ASIK (Aspirasi Mahasiswa) platform.

---

## 1. Schema Specifications

### Table `public.aspirasi`
Holds all student feedback submissions and their moderation lifecycles.

```sql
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
```

### Table `public.admin_profiles`
Identifies authenticated users who are authorized campus administrators.

```sql
create table public.admin_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null unique,
  nama text,
  created_at timestamptz not null default now()
);
```

---

## 2. Security Model & Data Access Rules

Data access is restricted by Postgres Column Level Privileges and Row Level Security (RLS):

1. **Anonymous Role (`anon`)**:
   - `INSERT`: Allowed only on columns `(nama, npm, kategori, judul, isi)`. New submissions default to `status = 'baru'` and `tindak_lanjuti = null`.
   - `SELECT`: Restricted by RLS to rows with `status = 'ditindaklanjuti'`. Column grants limit reads exclusively to `(id, kategori, judul, isi, status, tindak_lanjuti, created_at)`. Student PII (`nama`, `npm`) is never accessible to unauthenticated callers.
   - `UPDATE` / `DELETE`: Completely revoked.

2. **Authenticated Admin Role (`authenticated`)**:
   - `SELECT` / `UPDATE` / `DELETE`: Permitted only if `auth.uid()` matches an active record in `public.admin_profiles`.
   - Admin `UPDATE` requests may write only `(status, tindak_lanjuti)`. The `updated_at` column grant exists solely so the `BEFORE UPDATE` trigger can set it; clients must not include it in the payload.

---

## 3. PostgREST Endpoint Contracts

### 3.1 Public Aspirasi Submission
- **Method**: `POST`
- **Path**: `/rest/v1/aspirasi`
- **Role**: `anon`
- **Headers**:
  - `apikey: <SUPABASE_ANON_KEY>`
  - `Content-Type: application/json`
  - `Prefer: return=minimal`
- **Payload**:
  ```json
  {
    "nama": "Jane Doe",
    "npm": "123456789",
    "kategori": "Fasilitas",
    "judul": "Perbaikan AC Ruang 302",
    "isi": "Mohon perbaikan pendingin ruangan di gedung utama ruang 302 karena mati sejak kemarin."
  }
  ```
- **Response**: `201 Created`

### 3.2 Public Feed (Acted-upon Aspirations)
- **Method**: `GET`
- **Path**: `/rest/v1/aspirasi?status=eq.ditindaklanjuti&select=id,kategori,judul,isi,status,tindak_lanjuti,created_at&order=created_at.desc`
- **Role**: `anon`
- **Headers**:
  - `apikey: <SUPABASE_ANON_KEY>`
- **Response**: `200 OK`
  ```json
  [
    {
      "id": "e4b6c310-8671-4a1b-9a10-2bbfdf071b78",
      "kategori": "Fasilitas",
      "judul": "Perbaikan AC Ruang 302",
      "isi": "Mohon perbaikan pendingin ruangan di gedung utama ruang 302 karena mati sejak kemarin.",
      "status": "ditindaklanjuti",
      "tindak_lanjuti": "Teknisi telah mengganti kompresor AC pada tanggal 28 November.",
      "created_at": "2026-11-28T08:00:00Z"
    }
  ]
  ```

### 3.3 Admin Fetch All Submissions
- **Method**: `GET`
- **Path**: `/rest/v1/aspirasi?select=*&order=created_at.desc`
- **Role**: `authenticated` (Admin JWT)
- **Headers**:
  - `apikey: <SUPABASE_ANON_KEY>`
  - `Authorization: Bearer <ADMIN_USER_JWT>`
- **Response**: `200 OK`
  ```json
  [
    {
      "id": "e4b6c310-8671-4a1b-9a10-2bbfdf071b78",
      "nama": "Jane Doe",
      "npm": "123456789",
      "kategori": "Fasilitas",
      "judul": "Perbaikan AC Ruang 302",
      "isi": "Mohon perbaikan pendingin ruangan di gedung utama ruang 302 karena mati sejak kemarin.",
      "status": "baru",
      "tindak_lanjuti": null,
      "created_at": "2026-11-28T08:00:00Z",
      "updated_at": "2026-11-28T08:00:00Z"
    }
  ]
  ```

### 3.4 Admin Update Status & Administrative Note
- **Method**: `PATCH`
- **Path**: `/rest/v1/aspirasi?id=eq.e4b6c310-8671-4a1b-9a10-2bbfdf071b78`
- **Role**: `authenticated` (Admin JWT)
- **Headers**:
  - `apikey: <SUPABASE_ANON_KEY>`
  - `Authorization: Bearer <ADMIN_USER_JWT>`
  - `Content-Type: application/json`
  - `Prefer: return=minimal`
- **Payload**:
  ```json
  {
    "status": "ditindaklanjuti",
    "tindak_lanjuti": "Teknisi telah mengganti kompresor AC pada tanggal 28 November."
  }
  ```
- **Response**: `204 No Content`
