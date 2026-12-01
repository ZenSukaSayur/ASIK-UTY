# Design Specification: ASIK (Aspirasi Mahasiswa)

## Design Read
Reading this as: student feedback and administrative moderation platform for UTY students and staff, in an institutional, clear, privacy-forward visual language. ENERGY 2 / RHYTHM 2 / MOTION 1. The reference's clear blue action color and status-coded moderation make work legible; restrained interaction motion supports task completion without competing with sensitive content.

## 1. Goal and scope
Translate the six latest SVG/PNG exports in `public/design-reference/` into a responsive Next.js UI while preserving existing submission, public-feed, authentication, moderation, and data behavior. The SVGs are the source of truth for geometry, color and text; paired `@3x.png` files are visual cross-checks. This is a UI specification only. Do not change database, Supabase, RLS, auth or API behavior.

### Evidence and assumptions
- Evidence: official desktop/mobile student compositions; admin dashboard, moderation, categories/reports and responsive admin views. SVG canvas sizes: student desktop 1440x2640, mobile 393x1770; admin desktop 1440x920; admin mobile 393x1350.
- Evidence: shared palette is ink/navy, UTY blue, neutral white/slate, green success, amber pending and red rejection/error.
- Assumption: screenshots' sample identities, counts, dates and records are illustrative only. Do not hardcode as real data or make unsupported service/SLA promises. Reuse actual project content and functionality.
- The admin categories/reports export contains category CRUD and report/export controls. These are visual references, not authorization to invent backend features; render only existing working capabilities.

## 2. Visual system
### Color tokens
Use exact SVG color values, not the former approximate purple/red brand palette.

| Role | Token | Hex | Use |
|---|---|---|---|
| Page ground | `background` | `#F8FAFC` | Main canvas |
| Surface | `surface` | `#FFFFFF` | Header, forms, cards, panels |
| Main ink | `ink` | `#0F172A` | Headlines, primary text, admin sidebar |
| Body ink | `body` | `#334155` | Paragraphs and table content |
| Secondary text | `muted` | `#64748B` | Explanatory text, metadata |
| Quiet text | `quiet` | `#94A3B8` | Placeholder and tertiary metadata only |
| Border | `border` | `#E2E8F0` | Card/input boundaries, separators |
| Subtle fill | `subtle` | `#F1F5F9` | Secondary surfaces, hover rows |
| Primary blue | `primary` | `#1D4ED8` | Main CTA, active nav, links, focus accent |
| Blue dark | `primary-strong` | `#1E40AF` | Pressed/strong blue text |
| Blue pale | `primary-soft` | `#EFF6FF` | Selection and informational surfaces |
| Blue border | `primary-border` | `#BFDBFE` | Blue selection boundary |
| Pending | `warning` | `#D97706` | Pending status, text on pale amber |
| Success | `success` | `#059669` | Completed status, success action |
| Success ink | `success-ink` | `#065F46` | Text on pale green |
| Error/rejected | `danger` | `#DC2626` | Destructive action and validation |

Status pairings use explicit text labels, never color alone. For backgrounds/status fills, retain SVG companion colors where present, e.g. `#ECFDF5` and `#A7F3D0` for green; `#FEF3C7` for warning. Run WCAG contrast checks on actual foreground/background pairs during implementation; muted and quiet colors are not automatically suitable for small text. Primary is blue, not red; red communicates destructive/error only.

### Typography and shape
- Match the SVG's clean sans-serif interface typography. Extracted vector paths do not declare a reliable font family; use the project's available sans family, choosing a neutral readable system sans if no existing font is defined. Do not claim a named font is specified by the artwork.
- Hierarchy: page title 24px/32 desktop, 20px/28 mobile; section title 18px/26; body 14-16px/22-24; metadata 12-14px. Keep body copy readable and avoid reducing essential content to tiny metadata.
- Compact, regular to semibold weights. Headings and labels sentence case. Numerals in metric summaries prominent, but only backed by live data.
- Radius: controls 6-8px; content cards/panels 8-10px; larger public form surface 10-12px; status chips may be fully rounded. Preserve distinction between controls, panels and status labels.
- Borders: thin neutral `#E2E8F0` boundaries define white surfaces. Shadow minimal or absent at rest; use elevation only for an overlay/drawer. No gradients or glass effects.
- Spacing: use a 4px base rhythm. Dense admin controls/table cells use 12-16px; card interior 16-24px; page sections 24-32px. Desktop admin content has 24-32px outer inset and 16-24px gaps. Student desktop uses a centered readable content width and generous section separation. These are implementation scale guidance, not exact pixel claims beyond shown canvas.

## 3. Routes and user flows
Retain repository routes and functionality. Existing functional contract in this document remains authoritative: `/` submit form; `/aspirasi` public feed; `/admin/login`; `/admin/aspirasi` moderation. Add no route unless already implemented.

### Student flow
1. Open `/`, understand the official UTY aspiration service and privacy promise.
2. Fill required name, NPM, category, title, body, consent. Validate inline.
3. Submit; show pending/loading, then success confirmation or actionable error. Prevent duplicate activation while submitting.
4. Read acted-upon public aspirations at `/aspirasi`; identity must never appear.

### Admin flow
1. Authenticate at `/admin/login` using existing auth.
2. Open moderation list, search/filter as already supported, inspect selected aspiration.
3. Review private identity only within admin context; change supported status and note; save.
4. Show save state/result and refreshed row. Status `ditindaklanjuti` remains the sole public visibility condition.

## 4. Screen and component specifications
### Public home `/`
- Desktop: light institutional header with campus/HIMATIKA marks and ASIK wordmark; navigation to form and public aspirations. Hero introduces service and confidentiality; dominant form surface paired with concise introduction. Continue below with aspiration-handling flow and acted-upon examples/feed as available.
- Mobile: compact header with the two marks/ASIK identity and labeled menu control. Stack introduction then full-width form. Keep important trust/privacy copy immediately adjacent to the form. Fields vertically stacked, full width; submit spans available width.
- Form fields: Nama Lengkap, NPM, Kategori Aspirasi, Judul Aspirasi, Isi Aspirasi Lengkap, consent. Labels remain visible independently of placeholders. Preserve existing field limits/validation and exact service copy already required by project.
- Primary action: blue filled `Kirim Aspirasi`/existing product copy. Provide character count and minimum-length instructions where applicable. Consent is explicit, required, and keyboard operable.
- Below form: show process explanation only if supported by actual workflow. Do not imply guaranteed timelines or institutional actions unless established by product source. Public examples must be real, approved, and identity-free.
- Footer: institutional identity and privacy notice; admin entry only if already part of current product navigation policy.

### Public listing `/aspirasi`
- Show only acted-upon records. Each item presents category, title, body, date and public admin response where available. No name, NPM, or private metadata in rendered content.
- Category/search controls only where currently supported. Empty results explain the condition; loading and fetch failure have visible text and retry where behavior exists.

### Admin shell
- Desktop: persistent dark navy left rail (reference ~260px at 1440 canvas), brand lockup at top, labeled destinations with blue active row, admin identity/session action at bottom. White/light gray content canvas, top title/subtitle region.
- Tablet: rail may compact only while labels/actions stay discoverable; otherwise convert to an accessible menu. Keep page content usable between phone and wide desktop.
- Mobile: dark compact top identity bar, summary tiles and search, aspiration cards, bottom navigation as shown. Reserve content padding for bottom nav and safe-area inset. Use only existing destinations and actions.

### Admin overview
- Page title and supporting context. Live status summary counts provide at-a-glance moderation queue; no fabricated sample totals or activity.
- Main region: prioritized pending/in-progress aspiration list/table and category distribution only if these data are already available. Activity is actual audit/event data only; omit if absent.
- Privacy reminder may appear as a distinct pale-blue informational panel, with plain language, only if it reflects actual access policy.

### Admin moderation `/admin/aspirasi`
- Desktop: title/subtitle, filter/search toolbar, list/table on the left and selected-record detail panel on the right. Table prioritizes category/title/status/action; mask NPM in list as existing privacy policy requires. Selected detail presents private identity only to authenticated admins.
- Selected row uses pale blue fill and blue boundary. Statuses use text plus restrained status color: pending amber, processing blue, acted-on green, rejected/hidden red or neutral as supported.
- Detail includes content, metadata, supported status control and admin note editor. Save/cancel actions are explicit. Confirm consequential publish/reject/hide transitions before committing if current functionality supports confirmation; never imply a save until it succeeds.
- Mobile: replace wide table with stacked record cards showing category, title, status and only admin-authorized information. Detail opens in an accessible full-screen panel or page; search and filters stack/wrap. Avoid page-level horizontal scroll.

### Categories and reports
- Reference shows category list/editor and report/reconciliation panel in a two-column desktop composition, stacked on narrow screens. Show only existing, functional category management and reporting features. Do not add export, deactivate, period aggregation, metrics or CRUD operations from artwork alone.

### Login `/admin/login`
- Reuse admin visual identity and neutral surface. Center a compact login panel with institutional identity, email/password labels, submit, loading/error feedback. No public student sign-up or unsupported authentication control.

## 5. Interaction and states
- Forms: untouched, focused, invalid, submitting, success and server-error. Inline errors identify field and correction; preserve entered values on failure. Disable/relabel submit while pending; prevent duplicate requests.
- Data views: loading with contextual text/skeleton, populated, empty (distinguish no records from no filter matches), error with retry when feasible.
- Filters/search: selected values visibly named; reset restores defaults. Keyboard-operable dropdowns and removable filters.
- Admin moderation: selection, dirty note/status, saving, saved, failure. Preserve unsaved edits on error. Destructive/publishing action requires clear action labels and confirmation where the existing app provides it.
- Menus/drawers/dialogs: open/closed; Escape closes overlays, focus remains managed and returns to trigger. Touch actions match hover feedback.
- No mock functional status database chip, “sync” or “guide” button unless actual behavior exists.
- Reduced motion: hover/focus/pressed transitions only; honor `prefers-reduced-motion`.

## 6. Responsive behavior
- Mobile reference is 393 CSS px. Design mobile-first; allow content-driven breakpoints, with practical transition around 640px and full admin rail/layout only when content fits (roughly 1024px+). Verify continuously through tablet widths.
- Student form/feed: single-column at narrow widths; cap desktop reading measure, avoid fixed-width panels. Header menu collapses; label menu button.
- Admin: sidebar becomes compact/menu or mobile top plus bottom nav; stat cards form a two-column grid when readable, one column at smallest widths. Search full-width. Detail and filters reflow vertically.
- Never shrink admin table columns until unreadable; switch to cards on phone. If a table remains at intermediate widths, contain scrolling within the table region and make the affordance explicit, not on the page itself.
- No clipped text at 200% zoom. Controls at least 44x44px on touch screens, with spacing between adjacent targets. Respect safe-area insets for bottom navigation.

## 7. Accessibility
- Semantic landmarks, heading hierarchy, buttons for actions and links for navigation. Skip link for long admin shell.
- Explicit labels and associated helper/error text; required fields announced; `aria-invalid` and `aria-describedby` on invalid controls. Status changes and submission results announced via live region.
- Keyboard tab order follows reading order. Visible `:focus-visible` ring with at least 3:1 non-text contrast; all menus, dialogs, filters and status controls operable without pointer. Dialogs label title, contain/restore focus, and close on Escape.
- Do not communicate status or validation by color alone. Ensure WCAG AA text contrast (4.5:1 normal, 3:1 large) and 3:1 component boundaries/focus indicators. Verify exact SVG color combinations before implementation; `#94A3B8` and `#64748B` on white may fail normal-text contrast and should not be used for small essential copy without a darker approved token.
- Images/logos have appropriate text alternatives; decorative marks are hidden from assistive technology. Do not expose student PII in public DOM, accessible names, or hidden content.

## 8. Acceptance criteria
- Public and admin screens follow the latest exports' white/slate surfaces, navy admin rail, UTY blue action color, compact sans hierarchy, restrained borders and status semantics.
- Colors originate from exact SVG hex values; no reuse of previous indigo/red approximations as primary palette.
- Desktop and mobile each use their shown compositions; admin table becomes cards on phone, with no page horizontal overflow.
- Existing routes, submissions, validation, public privacy boundary, authentication and admin status/note updates remain functional and unchanged in data contract.
- No fabricated dashboard values, records, activity, response times, category/report behavior or backend features.
- Every interactive control has real existing behavior; loading/empty/error/success and keyboard/focus states are implemented.
- `DESIGN.md` is the only requested file change. Build verification belongs to the main task owner.
---

## 1. Product Goal & Problem Statement

### Product Goal
ASIK (Aspirasi Mahasiswa) is a web platform designed to facilitate student feedback submission to university administration while strictly protecting student privacy. Students submit aspirations without creating an account; sensitive identifiers (Name, NPM) are visible only to verified administrators. Publicly visible aspirations are limited strictly to those reviewed and marked as acted upon (`status = 'ditindaklanjuti'`), stripped of all PII.

### Problem Statement
Students often hesitate to convey feedback or grievances due to privacy concerns or fear of reprisal. Simultaneously, university administrators lack a centralized, structured portal to collect, categorize, search, track, and update the status of student feedback. ASIK bridges this gap by offering anonymous-by-default public submission and authenticated administrative workflow management.

### Target Users
1. **Students (Mahasiswa)**: Submit aspirations anonymously without login/account creation; view public records of acted-upon university aspirations.
2. **Administrators (Admin)**: Authenticated campus officials who inspect submitted aspirations, view submitter identity for internal verification/follow-up, modify statuses, record administrative notes, and hide inappropriate or PII-exposing entries.

---

## 2. User Flows

### Student Flow (Submit & View Public Aspirations)
```
[Halaman Utama /]
       │
       ├─► 1. Isi Formulir (Nama*, NPM*, Kategori*, Judul*, Isi*, Checkbox Persetujuan*)
       │      ├─► Validasi Frontend (Required, Format NPM, Max Length)
       │      └─► Submit → [CEK RATE LIMIT / BOT PROTECTION]
       │             ├─► Gagal: Tampilkan pesan error inline
       │             └─► Sukses: Tampilkan Konfirmasi Submit Modal/Banner + Clear Form
       │
       └─► 2. Navigasi ke [/aspirasi] (Daftar Aspirasi Publik)
              └─► Fetch Data via Supabase Anon Client (RLS filtering: status = 'ditindaklanjuti')
                     └─► Render Feed Aspirasi (Kategori, Judul, Isi, Tanggal, Status Publik)
                            * NAMA & NPM TIDAK DIPANGGIL / TIDAK DITAMPILKAN
```

### Admin Flow (Auth & Moderation Workflow)
```
[/admin/login]
       │
       ├─► Input Email & Password Admin
       │      ├─► Authenticate via Supabase Auth (`auth.users`)
       │      ├─► Verify Role in `admin_profiles` (FK `auth.users.id`)
       │      └─► Redirect ke [/admin/aspirasi]
       │
[/admin/aspirasi] (Dashboard Moderation)
       │
       ├─► View All Aspirations (Baru, Diproses, Ditindaklanjuti, Ditolak, Disembunyikan)
       ├─► Filter by Status / Kategori & Search by Judul / Isi / NPM / Nama
       ├─► Inspect Detail Drawer / Modal:
       │      ├─► View PII: Nama Mahasiswa & NPM (Admin Only)
       │      ├─► View Metadata: Created At, Updated At
       │      ├─► Update Status: [Baru] ──► [Diproses] ──► [Ditindaklanjuti] OR [Ditolak] OR [Disembunyikan]
       │      ├─► Add / Edit Catatan Admin (`tindak_lanjuti`)
       │      └─► Action: Save Changes → RLS Authorized Update in Supabase
       └─► Auto-refreshes list & updates public visibility status
```

---

## 3. Screen Inventory & Route Specifications

| Route | Page Name | User Role | Primary Purpose & Key Features |
|---|---|---|---|
| `/` | Form Aspirasi | Public (Anon) | Submit student aspiration form, validation, submission confirmation, link to public list. |
| `/aspirasi` | Daftar Aspirasi Publik | Public (Anon) | View public feed of acted-upon aspirations (`status = 'ditindaklanjuti'`), filter by category/search. |
| `/admin/login` | Login Admin | Public / Admin | Authenticate admin users via Supabase Auth (`email` & `password`). |
| `/admin/aspirasi` | Dashboard Admin | Authenticated Admin | View complete submission list with PII, search/filter, update status, write notes, hide entries. |

---

## 4. Layout & UI Components

### 1. Global Header / Navigation Bar (`/`, `/aspirasi`, `/admin/*`)
- **Brand placement**: Header left displays both uploaded brand identities (`public/images` assets: Campus logo & HIMATIKA logo lockup) alongside text `ASIK (Aspirasi Mahasiswa)`.
- **Public navigation**: Links strictly to `Form Aspirasi` (`/`) and `Aspirasi Publik` (`/aspirasi`). Remove any public header `Login Admin` link.
- **Admin gateway**: Direct URL at `/admin/login`. A subtle, low-emphasis `Admin` link is placed in the footer.

### 2. Form Aspirasi Screen (`/`)
- **Layout**: Modern split-screen layout on desktop / stacked card layout on mobile. Left/Top showcases institutional identity and introductory context; Right/Bottom houses the aspiration form.
- **Required service copy**: Render verbatim near introduction: `Layanan ini merupakan sarana menyampaikan pendapat, masukan, saran dan kritik kepada pihak kampus.`
- **Form Controls**: Nama, NPM, Kategori, Judul, Isi, Persetujuan Data, and Primary CTA (`Kirim Aspirasi`).

### 3. Public Aspirations Screen (`/aspirasi`)
- Feed of acted-upon aspirations (`status = 'ditindaklanjuti'`), category/search filter, date badge, title, body, admin response box. NO student name/NPM rendered.

### 4. Admin Login Screen (`/admin/login`)
- **Layout**: Premium centered card layout featuring both uploaded logos (Campus Seal & HIMATIKA logo) to reflect official institutional portal status.
- **Form Fields**: Email input, Password input, Submit CTA (`Masuk Dashboard`).

### 5. Admin Dashboard Screen (`/admin/aspirasi`)
- Stats counters, toolbar, global search, status/category filter, moderation table, detail drawer, status updates (`baru`, `diproses`, `ditindaklanjuti`, `ditolak`, `disembunyikan`), and admin notes (`tindak_lanjuti`).
## 5. Interaction & Component State Requirements

| State | Form Aspirasi (`/`) | Public Feed (`/aspirasi`) | Admin Dashboard (`/admin/aspirasi`) |
|---|---|---|---|
| **Initial / Default** | Clean input fields, submit button enabled, character counters at 0. | Paginated / lazy-loaded list of `status = 'ditindaklanjuti'` cards. | Tabulated list sorted by `created_at DESC`. |
| **Loading** | Submit CTA disabled with loading spinner indicator. | Skeleton cards for feed items. | Table skeleton rows with pulsating text lines. |
| **Empty State** | N/A | Icon + text "Belum ada aspirasi yang ditindaklanjuti." | Icon + text "Tidak ada aspirasi ditemukan." |
| **Error State** | Form validation highlights (red borders, helper text below inputs); submission API error banner. | "Gagal memuat aspirasi. Silakan coba lagi." + Retry button. | Toast alert "Gagal memperbarui status aspirasi." |
| **Success State** | Form reset + Confirmation modal: "Aspirasi Anda berhasil terkirim!". | Feed rendered correctly. | Toast alert "Status aspirasi berhasil diperbarui." |

---

## 6. Accessibility & Responsive Requirements

### Responsive Design (antislop-layoutmobile)
- **Fluid Layout**: Continuous responsive adaptation across Mobile (<640px), Tablet (640px–1024px), and Desktop (>1024px).
- **Mobile Navigation**: Collapsible menu bar on mobile viewport; touch target dimensions strictly minimum `44px x 44px`.
- **Form Controls**: Full-width inputs on mobile viewports; mobile numeric keypad keyboard hint for NPM input (`inputmode="numeric"`).
- **Admin Table**: Card-list fallback on mobile screens to prevent wide horizontal scrolling; proper viewport overflow containment.

### Accessibility (WCAG 2.1 AA Compliance)
- **Contrast**: Text elements strictly maintain >= 4.5:1 contrast ratio against background colors.
- **Keyboard Navigation**: Complete focus management; logical tab ordering (`Tab`, `Shift+Tab`, `Enter`, `Escape` for drawers/modals). Visible focus rings (`focus-visible`).
- **Form Semantics**: Explicit `<label>` associations for every input field (`for`/`id`); `aria-invalid`, `aria-describedby` for validation errors.
## 7A. Branding Redesign Specification (Visual-Based Palette & Logo Integration)

### Visual-Based Palette (Approximate Color System)
- **Primary Campus Blue**: Deep royal/dark blue reflecting official campus identity (approx. `#1E3A8A` deep institutional blue surface/header).
- **Secondary HIMATIKA Indigo**: Deep indigo/purple field reflecting HIMATIKA identity (approx. `#312E81` rich indigo accent).
- **Red Institutional Accent**: Crimson/red central motif and accent (approx. `#DC2626` for primary CTAs, active states, and focus rings).
- **Gold Minimal Accent**: Minimal gold/yellow globe accent (approx. `#D97706` for secondary highlights).
- **Neutral Surfaces**: Clean white (`#FFFFFF`) and light gray (`#F3F4F6`) backgrounds ensuring WCAG 2.1 AA contrast compliance (>= 4.5:1 text contrast).

### Logo Placement & Layout Redesign
- **Header Left**: Campus seal and HIMATIKA logo lockup placed in the header alongside `ASIK (Aspirasi Mahasiswa)` title.
- **Home Form Layout**: Modern split-screen / card layout on desktop, responsive single-column on mobile.
- **Admin Login Layout**: Premium admin login screen featuring both official uploaded logos prominently at the top of the authentication card.
- **Footer**: Subtle direct `/admin/login` link in the footer; no public header admin link.
- **Mobile-First**: Fully responsive across mobile, tablet, and desktop viewports with touch targets >= 44px.

### Asset Status & Binary Limitations
- Uploaded image binaries (`public/images`) are visually inspected in chat (HIMATIKA logo: deep indigo/purple field, red central symbol, white background; campus seal: dark/royal blue field, red atom motif, gold globe accent, white/light gray ring). Exact RGB/hex sampling and file copy are approximated visually without direct filesystem binary access. Implementation uses the specified approximate palette and assets correctly positioned.
## 7. Authentication, Database Schema & API Specifications

### Auth Architecture
- **Mahasiswa (Public)**: No authentication required (`anon` role).
- **Admin**: Authenticated via Supabase Auth (`auth.users`). Admin privileges verified by existence of matching row in `admin_profiles` where `id = auth.uid()`.

### Database Schema (Supabase / Postgres)

#### 1. Table `aspirasi`
```sql
CREATE TABLE public.aspirasi (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nama TEXT NULL,
    npm TEXT NULL,
    kategori TEXT NOT NULL,
    judul TEXT NOT NULL,
    isi TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'baru',
    tindak_lanjuti TEXT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT status_check CHECK (status IN ('baru', 'diproses', 'ditindaklanjuti', 'ditolak', 'disembunyikan'))
);
```

#### 2. Table `admin_profiles`
```sql
CREATE TABLE public.admin_profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT UNIQUE NOT NULL,
    nama TEXT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

### Row Level Security (RLS) Policies

#### Table `aspirasi` Policies:
1. **Public Insert (Anon)**:
   - `CREATE POLICY "Public insert aspirasi" ON public.aspirasi FOR INSERT TO anon WITH CHECK (true);`
2. **Public Select (Anon - Approved Only)**:
   - `CREATE POLICY "Public select acted-upon aspirasi" ON public.aspirasi FOR SELECT TO anon USING (status = 'ditindaklanjuti');`
   - *Security Note*: Column-level masking or explicit API select query (`SELECT id, kategori, judul, isi, status, tindak_lanjuti, created_at`) ensures `nama` and `npm` are NEVER returned to anonymous public requests.
3. **Admin Full Access (Authenticated Admin)**:
   - `CREATE POLICY "Admin full access aspirasi" ON public.aspirasi FOR ALL TO authenticated USING (EXISTS (SELECT 1 FROM public.admin_profiles WHERE id = auth.uid())) WITH CHECK (EXISTS (SELECT 1 FROM public.admin_profiles WHERE id = auth.uid()));`

#### Table `admin_profiles` Policies:
1. **Admin Read Self Profile**:
   - `CREATE POLICY "Admin read own profile" ON public.admin_profiles FOR SELECT TO authenticated USING (id = auth.uid());`

### API & Data Contract Requirements
- **`POST /rest/v1/aspirasi` (Anon)**:
  - Payload: `{ nama, npm, kategori, judul, isi }`
  - Default DB trigger/column sets `status = 'baru'`.
- **`GET /rest/v1/aspirasi?status=eq.ditindaklanjuti` (Anon)**:
  - Select fields: `id, kategori, judul, isi, status, tindak_lanjuti, created_at`.
- **`GET /rest/v1/aspirasi` (Admin)**:
  - Select fields: `*` (Includes `nama`, `npm`).
- **`PATCH /rest/v1/aspirasi?id=eq.{id}` (Admin)**:
  - Payload: `{ status, tindak_lanjuti, updated_at: now() }`

---

## 8. Requirements Traceability & Open Questions Analysis

### Explicit PRD Requirements (Verified Facts)
1. Mahasiswa submits without account (`anon`).
2. PII fields (`nama`, `npm`) stored in `aspirasi` table, accessible ONLY by admin (`admin_profiles`).
3. Public listing displays ONLY entries with `status = 'ditindaklanjuti'`.
4. Admin status options strictly: `baru`, `diproses`, `ditindaklanjuti`, `ditolak`, `disembunyikan`.
5. Frontend validation required for obligatory fields, NPM format, text length limits, and prevention of duplicate/empty submissions.
6. Supabase Postgres DB & RLS policy enforcement.
7. Admin login dashboard at `/admin/login` and `/admin/aspirasi`.
8. Non-goals explicitly exclude student auth, email/push notifications, and mobile apps.

### Approved Decisions (2026-11-28)

| Feature | Decision | Implementation requirement |
|---|---|---|
| **Student Tracking** | Skip for MVP. | Do not expose or implement tracking IDs or tracking screens. |
| **Category List** | Use fixed categories from the design. | `Akademik`, `Fasilitas`, `Kemahasiswaan`, `Lainnya`. |
| **NPM Format Validation** | `^[0-9]{8,10}$`. | Accept only numeric NPM values with 8 to 10 digits. |
| **Rate Limit / Anti-Spam** | Frontend honeypot + time gate. | Hidden honeypot must remain empty; reject submit when elapsed time is less than 3 seconds. No external CAPTCHA for MVP. |
| **Admin Provisioning** | Manual SQL seed file. | Create `database/seed.sql` for first admin insertion into `auth.users` and `admin_profiles`. Never expose service-role credentials in frontend. |
| **Privacy Consent Text** | Retain consent requirement. | Submission requires explicit consent for confidential follow-up use of name and NPM. |
| **Public Fields Selection** | Return no student identity. | Public reads select only non-PII columns; never return `nama` or `npm`. |

Student tracking is explicitly out of MVP scope. The approved NPM regex and anti-spam behavior supersede prior examples and recommendations.

### Remaining Open Questions

1. Exact production Supabase project credentials and deployment environment are not present in the repository.
2. The SQL format for the initial admin password must follow the deployment's Supabase Auth provisioning process; plaintext passwords must not be committed.

---

## 9. QA Acceptance Criteria

### A. Student Submission (`/`)
- [ ] AC-1.1: Student can load `/` without login or prompt for credentials.
- [ ] AC-1.2: Submitting empty form blocks request and displays field-level validation errors.
- [ ] AC-1.3: Invalid NPM format displays clear helper error text.
- [ ] AC-1.4: Unchecking data consent checkbox prevents form submission.
- [ ] AC-1.5: Successful submit displays confirmation modal/message and clears form fields.
- [ ] AC-1.6: Submitted row created in Supabase `aspirasi` table with status `baru`.

### B. Public Feed (`/aspirasi`)
- [ ] AC-2.1: Public feed lists ONLY entries where `status = 'ditindaklanjuti'`.
- [ ] AC-2.2: Public feed items display `kategori`, `judul`, `isi`, `created_at`, and `tindak_lanjuti` note if present.
- [ ] AC-2.3: `nama` and `npm` are NEVER rendered in DOM or present in API response payload for anonymous users.
- [ ] AC-2.4: Aspirations with status `baru`, `diproses`, `ditolak`, or `disembunyikan` do NOT appear on public page.

### C. Admin Auth & Moderation (`/admin/login` & `/admin/aspirasi`)
- [ ] AC-3.1: Unauthenticated access to `/admin/aspirasi` redirects to `/admin/login`.
- [ ] AC-3.2: Login with invalid credentials displays authentication error alert.
- [ ] AC-3.3: Login with valid admin account redirects to `/admin/aspirasi`.
- [ ] AC-3.4: Admin dashboard lists all aspirations across all statuses (`baru`, `diproses`, `ditindaklanjuti`, `ditolak`, `disembunyikan`).
- [ ] AC-3.5: Admin can inspect detail drawer/modal and view student `nama` and `npm`.
- [ ] AC-3.6: Admin can change status (e.g. `baru` -> `diproses` -> `ditindaklanjuti`) and save administrative notes.
- [ ] AC-3.7: Admin changing status to `ditindaklanjuti` causes entry to immediately appear on public feed (`/aspirasi`).
- [ ] AC-3.8: Admin changing status to `disembunyikan` or `ditolak` ensures entry is hidden from public view.

### D. Security & RLS Compliance
- [ ] AC-4.1: Direct REST API query by anonymous user for `status = 'baru'` returns empty array (enforced by RLS).
- [ ] AC-4.2: Direct REST API update/delete attempt by anonymous user returns HTTP 401/403.
- [ ] AC-4.3: RLS policy restricts table modifications exclusively to authenticated users present in `admin_profiles`.

---

## 10. Delivery Gate Verification Checklist

### Block 1: Hard Gate (Absolute)
- [x] Em dash check: No illegal em dashes in copy.
- [x] Overflow check: Mobile responsive reflow designed for zero horizontal overflow.
- [x] No fake claims / fake testimonials / fake metrics.
- [x] Contrast check: WCAG AA (>= 4.5:1 text contrast) specified.
- [x] Keyboard navigation & focus states specified.
- [x] States check: Complete specifications for Default, Loading, Empty, Error, Success.
- [x] Design Read declared: ENERGY 2 / RHYTHM 2 / MOTION 1.
### Block 3: Liveliness
- [x] Focal point: Form CTA on `/`, Feed items on `/aspirasi`, Moderation Table on `/admin/aspirasi`.
- [x] Explicit dials set and maintained.

### Block 4: Craftsmanship & Quality Locks
- [x] C-1 Intentionality: Every design element mapped directly to PRD requirement.
- [x] C-2 Functional Completeness: Complete user flows for student submit & admin moderation.
- [x] C-3 Content-Driven: Built around student privacy & university feedback needs.
- [x] C-4 Resilience: Complete mobile & accessible specifications.
- [x] C-5 Evidence Over Claims: Grounded strictly in `PRD.md` source evidence.

---

## 11. Handoff

- **Goal**: Rebrand public ASIK surfaces around approved campus and HIMATIKA identity while preserving anonymous submission, PII protection, public-only acted-on entries, admin moderation, validation, consent, and anti-spam safeguards.
- **Files Affected**: `DESIGN.md` only.
- **Decisions**:
  1. Campus/ASIK mark anchors header left; HIMATIKA mark may appear in the hero only after public-use approval; campus mark repeats in footer.
  2. Public header contains only `Form Aspirasi` and `Aspirasi Publik`; `Login Admin` is removed. Admin reaches `/admin/login` directly or through a small footer `Admin` link.
  3. Form introduction must use this exact copy: `Layanan ini merupakan sarana menyampaikan pendapat, masukan, saran dan kritik kepada pihak kampus.`
  4. Palette uses measured logo dominant colors after asset access. Until then, no hexadecimal palette, asset filename, or extracted color claim is authorized.
  5. Brand application preserves source proportions, uses neutral reading surfaces, one restrained action/focus accent, and retains all existing loading, empty, error, success, privacy, consent, validation, NPM, honeypot, and time-gate requirements.
- **Open Questions**:
  1. Provide accessible campus-logo and HIMATIKA-logo binaries or paths, intended public-use approval, and any official clear-space/minimum-size guidance.
  2. Confirm whether the HIMATIKA mark is required in the public hero or optional as specified.
  3. Production Supabase environment and secure first-admin provisioning remain unresolved.
- **Verification**:
  - Updated only `DESIGN.md`; no source, style, asset, or configuration files changed.
  - Workspace contains no accessible uploaded logo binary/path; palette extraction intentionally blocked rather than inferred.
  - Existing functional/privacy/accessibility/anti-spam requirements retained in this specification.
- **Blockers**: Exact palette and final logo asset implementation are blocked by unavailable image binaries. All non-color branding and navigation requirements are implementation-ready.
