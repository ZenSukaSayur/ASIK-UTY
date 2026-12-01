import { createClient } from '@supabase/supabase-js';

const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
const anonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

// Admin/Session client: preserves admin JWT session for /admin/** routes
export const supabase = url && anonKey
  ? createClient(url, anonKey, {
      auth: {
        persistSession: true,
        autoRefreshToken: true,
        detectSessionInUrl: true,
      },
    })
  : null;

// Public client: strictly anonymous, never attaches admin user session tokens.
// This prevents 403 Forbidden errors when an admin user tests the public form on '/'.
export const supabasePublic = url && anonKey
  ? createClient(url, anonKey, {
      auth: {
        persistSession: false,
        autoRefreshToken: false,
        detectSessionInUrl: false,
      },
      global: {
        headers: {
          apikey: anonKey,
        },
      },
    })
  : null;

export const missingSupabaseMessage =
  'Supabase belum dikonfigurasi. Isi NEXT_PUBLIC_SUPABASE_URL dan NEXT_PUBLIC_SUPABASE_ANON_KEY.';

export const categories = ['Akademik', 'Fasilitas', 'Kemahasiswaan', 'Lainnya'] as const;

export type Kategori = {
  id: string;
  nama: string;
  created_at: string;
};
export const statuses = ['baru', 'diproses', 'ditindaklanjuti', 'ditolak', 'disembunyikan'] as const;
export type Status = (typeof statuses)[number];

export type Aspiration = {
  id: string;
  nama: string | null;
  npm: string | null;
  kategori: string;
  judul: string;
  isi: string;
  status: Status;
  tindak_lanjuti: string | null;
  created_at: string;
  updated_at: string;
};

export const statusLabels: Record<Status, string> = {
  baru: 'Baru',
  diproses: 'Diproses',
  ditindaklanjuti: 'Ditindaklanjuti',
  ditolak: 'Ditolak',
  disembunyikan: 'Disembunyikan',
};
