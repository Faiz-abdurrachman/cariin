# FASE R0 — Remediation Plan & Validation

> **Tanggal:** 27 Juli 2026
> **Branch:** `main`
> **Commit HEAD:** `799bc10`
> **Audit baseline:** 0 Critical, 3 High, 3 Medium, 8 Low, 18 Info

---

## 1. BASELINE SAAT INI

| Metrik | Hasil |
|--------|:-----:|
| Branch | `main` |
| Commit | `799bc10` (berbeda dari `597c3f9` yang tercatat di CHECKPOINT.md) |
| TypeScript | `npx tsc --noEmit` — **0 error** ✅ |
| ESLint | `npm run lint` — **0 error, 0 warning** ✅ |
| Expo Doctor | Belum dijalankan ulang |

### ⚠️ MODIFIED FILES (belum di-commit)

| File | Status | Relevan ke |
|------|--------|-----------|
| `NEXT_STEPS.md` | Deleted (staged) | Tidak relevan |
| `src/screens/admin/AdminReviewScreen.tsx` | Modified (unstaged) | **NAV-001, NAV-002** |
| `src/screens/chat/NotificationsScreen.tsx` | Modified (unstaged) | Tidak terkait temuan |

**Perubahan user di `AdminReviewScreen.tsx`:**
- Mengganti `setTimeout(() => { ... }, 200)` → `InteractionManager.runAfterInteractions(() => { ... })`
- Menambahkan import `InteractionManager`
- Ini MENERAPKAN rekomendasi NAV-001 (fix ke-5 → InteractionManager)

**Catatan penting:** File `AdminReviewScreen.tsx` adalah target NAV-002 (`any` cast di `chatOwner()`), tapi file sudah dimodifikasi user. Remediasi NAV-002 harus dikoordinasikan dengan perubahan user yang ada.

---

## 2. VALIDASI TEMUAN

### 2.1 Verifikasi jumlah & severity

| Severity | Audit Report | Diverifikasi |
|:--------:|:-----------:|:------------:|
| Critical | 0 | ✅ 0 |
| High | 3 (AUTH-001, DB-001, NAV-001) | ✅ Cocok |
| Medium | 3 (AUTH-002, DB-002, NAV-002) | ✅ Cocok |
| Low | 8 | ✅ Terkonfirmasi dari laporan per-fase |
| Info | 18 | ✅ Terkonfirmasi |

### 2.2 Detail NAV-001 (tidak ditampilkan di ringkasan prompt)

**NAV-001 — ChatRoom Back Button** diberi label **High** tetapi **rekomendasi audit adalah MONITOR, bukan perbaiki kode.**

Rincian:
- Akar masalah: navigasi antar-tab dari `AdminReviewScreen` (DashboardTab) ke `ChatRoom` (ChatTab) melalui `parent.navigate()`. Empat pendekatan sebelumnya gagal (goBack, replace, reset, redirect).
- Fix saat ini: **InteractionManager.runAfterInteractions()** — dua tahap: (1) navigate ke Inbox di ChatTab, (2) after interactions selesai, push ChatRoom. Ini adalah pendekatan paling stabil dari 5 percobaan.
- **User SUDAH menerapkan fix ini** (commit `afb5330` sebelumnya pakai `setTimeout`, sekarang working tree sudah di-upgrade ke `InteractionManager`).
- **Risiko tersisa:** jika InboxScreen punya `useFocusEffect` yang memicu navigasi ulang, atau tab navigator mengganti screen sebelum InteractionManager callback dijalankan.
- **Rekomendasi audit stabilitas maksimal:** tambah `origin`/`returnRoute` param ke ChatRoute agar back behavior deterministic, atau gunakan `beforeRemove` listener di InboxScreen.

**Kesimpulan untuk R3:** Fase ini menjadi **verifikasi & dokumentasi**, bukan code change. Tandai sebagai "Monitor — fix saat ini memadai."

### 2.3 Dependensi antar-fase

```
R1 (AUTH-001)  ─── Independen ─── Tidak ada file overlap dengan fase lain
R2 (DB-001)    ─── Independen ─── Hanya supabase-schema.sql, butuh izin user untuk apply SQL
R3 (NAV-001)   ─── Independen ─── Verifikasi + dokumentasi, bukan code change
     │
     └── User SUDAH apply InteractionManager fix (di working tree)
R4 (DB-002)    ─── Independen ─── report.service.ts (+ upload.service.ts opsional)
R5 (NAV-002)   ─── BLOKIR ─── AdminReviewScreen.tsx punya modifikasi user
```

---

## 3. URUTAN FINAL REMEDIATION

| Fase | Finding | Severity | Effort | Tipe Perubahan | Blocker? |
|:----:|---------|:--------:|:------:|---------------|:--------:|
| **R1** | AUTH-001 — Zustand tidak di-reset saat logout | High | Kecil | TypeScript (2 store + AuthContext) | Tidak |
| **R2** | DB-001 — search_path tidak konsisten | High | Kecil | SQL (supabase-schema.sql) | Tidak (butuh izin untuk apply) |
| **R3** | NAV-001 — ChatRoom back button | High | — | Dokumentasi/verifikasi | Tidak (user sudah apply fix) |
| **R4** | DB-002 — Delete report tidak cleanup storage | Medium | Kecil | TypeScript (report.service.ts) | Tidak |
| **R5** | NAV-002 — chatOwner() `any` cast | Medium | Kecil | TypeScript (AdminReviewScreen.tsx) | ⚠️ File dimodifikasi user |

---

## 4. RENCANA PER FASE

### FASE R1 — AUTH-001: Zustand store reset saat logout

**File yang akan diubah:**
- `src/store/feedStore.ts` — tambah action `reset()`
- `src/store/chatStore.ts` — tambah action `reset()`
- `src/context/AuthContext.tsx` — panggil `reset()` dari `logout()`

**File yang TIDAK akan diubah:**
- `src/services/auth.service.ts` — sudah benar
- `src/services/supabase.ts` — SecureStore cleanup sudah di-handle oleh Supabase `signOut()`
- `src/screens/auth/*` — tidak terkait

**Rencana patch:**
1. Di `feedStore.ts`: tambah `reset()` yang mengembalikan state ke default (reports: [], loading: false, error: null, filter: DEFAULT_FILTER). Hapus AsyncStorage cache via `useFeedStore.persist.clearStorage()` atau set reports kosong.
2. Di `chatStore.ts`: tambah `reset()` yang mengembalikan conversations: [], messages: {}, unsubscribe channel, reset semua loading state.
3. Di `AuthContext.tsx` — fungsi `logout()`: panggil `useFeedStore.getState().reset()` dan `useChatStore.getState().reset()` setelah `setSession(null)`.

**Risiko regresi:**
- `feedStore` persist cache: perlu dipastikan `reset()` benar-benar membersihkan AsyncStorage, bukan hanya memory.
- `chatStore.unsubscribe()`: pastikan channel Realtime benar-benar terputus sebelum reset.
- Circular dependency: AuthContext import dari feedStore/chatStore — pastikan tidak ada import cycle.
- Timing: reset store sebelum/sesudah `setSession(null)`? Order: signOut → reset stores → setSession(null) → setUserProfile(null). Ini memastikan UI tidak sempat render dengan session null tapi store masih berisi data lama.

**Cara verifikasi:**
1. `npx tsc --noEmit` — harus 0 error
2. `npm run lint` — harus 0 error
3. Test manual: login user A → buka feed + chat → logout → login user B → pastikan feed + chat user B yang tampil

---

### FASE R2 — DB-001: search_path tidak konsisten

**Temuan detail:**
| Function | Line | search_path |
|----------|:----:|:-----------:|
| `set_updated_at` (trigger) | 134 | `public` |
| `handle_new_user` (trigger) | 178 | `public` |
| `update_conversation_last_message` (trigger) | 194 | `public` |
| `handle_new_notification` (trigger) | 231 | `public` |
| `is_admin()` | 251 | `public` |
| `get_my_profile()` | 266 | `public` |
| `mark_report_resolved()` | 279 | `public` |
| `update_report_status()` | 693 | `public` |
| `create_admin_report()` v1 | 770 | `public` |
| `create_admin_report()` v2 | 969 | `public` |
| **`update_admin_report()` v1** | **821** | **`''`** ❌ |
| **`update_admin_report()` v2** | **1018** | **`''`** ❌ |
| **`admin_mark_report_resolved()`** | **899** | **`''`** ❌ |

**File yang akan diubah:**
- `supabase-schema.sql` — ubah `set search_path = ''` → `set search_path = public` pada 3 function

**File yang TIDAK akan diubah:**
- Semua file TypeScript — tidak ada perubahan client-side

**Rencana patch:**
1. Ubah 3 function dari `set search_path = ''` → `set search_path = public`
2. Karena semua referensi di dalam function sudah fully qualified (`public.reports`, `public.is_admin()`, `auth.uid()`), tidak ada perubahan body function.
3. **TIDAK akan menjalankan SQL ke database remote tanpa izin user.**
4. Output: diff SQL + instruksi cara apply.

**Rasional keamanan `search_path = public`:**
- Supabase security best practice untuk `security definer` functions: `set search_path = pg_catalog, pg_temp` ATAU `set search_path = public`. `public` adalah schema aplikasi kita — semua object ada di sini.
- `search_path = ''` (kosong) lebih aman secara teori (tidak ada implicit resolution), tetapi inkonsisten dan rawan human error.
- Dengan `search_path = public`, semua referensi tetap fully qualified. Jika ada function baru yang lupa prefix, setidaknya masih resolve ke `public.*`.
- Supabase official docs merekomendasikan `search_path = ''` untuk `security definer` functions sebagai best practice ketat. Namun, karena project ini sudah konsisten menggunakan fully qualified names di SEMUA function, memilih `search_path = public` adalah trade-off yang reasonable untuk konsistensi.

**Risiko regresi:**
- Tidak ada. Body function tidak berubah, hanya search_path. Semua referensi sudah fully qualified.

**Cara verifikasi:**
1. Review diff SQL — pastikan hanya `set search_path = ''` yang berubah
2. Jalankan di Supabase SQL Editor (setelah izin user)
3. Test RPC dari aplikasi: approve, reject, update admin report, resolve — semua harus tetap berfungsi

---

### FASE R3 — NAV-001: ChatRoom Back Button (verifikasi & dokumentasi)

**INI BUKAN CODE CHANGE.** User sudah menerapkan InteractionManager fix di working tree.

**Yang akan dilakukan:**
1. Verifikasi bahwa perubahan user (`setTimeout` → `InteractionManager.runAfterInteractions`) sudah sesuai rekomendasi audit.
2. Catat status sebagai "Fix applied — monitor".
3. Tulis catatan risiko tersisa (useFocusEffect di InboxScreen, tab switching race).

**Tidak ada file yang diubah dalam fase ini.**

---

### FASE R4 — DB-002: Delete report tidak cleanup storage

**File yang akan diubah:**
- `src/services/report.service.ts` — fungsi `deleteReport()`
- Mungkin perlu helper di `upload.service.ts` atau gunakan utility path extraction

**File yang TIDAK akan diubah:**
- `supabase-schema.sql` — database cascade sudah benar
- `src/screens/admin/AdminReviewScreen.tsx` — delete admin menggunakan RPC, bukan `deleteReport()` langsung... perlu diverifikasi

**Analisis path storage:**
Path foto disimpan sebagai full URL publik, contoh: `https://<project>.supabase.co/storage/v1/object/public/report-photos/<user_id>/<timestamp>-<random>.<ext>`

Untuk menghapus dari storage, perlu mengekstrak path relatif dari URL: `/<user_id>/<timestamp>-<random>.<ext>`

**Rencana patch:**
1. Sebelum `delete()`, fetch `photo_url` dari report.
2. Jika `photo_url` ada, ekstrak path relatif dari URL publik.
3. Hapus file dari bucket `report-photos`.
4. Setelah storage delete berhasil (atau gagal — best-effort), lanjutkan delete database row.
5. Jika storage delete gagal, log error tapi JANGAN batalkan delete database (best-effort cleanup).

**Pilihan strategi:** **D. Best-effort cleanup dengan logging**
- Delete storage dulu, lalu database.
- Jika storage gagal (misal file sudah tidak ada), tetap lanjut delete database.
- Error storage dicatat ke console.warn — tidak memblokir user flow.
- Ini menghindari state tidak konsisten (database row hilang tapi storage masih ada → orphan file vs database row masih ada tapi storage hilang → UI menampilkan broken image).

**Risiko regresi:**
- URL parsing: pastikan regex/parsing path bekerja untuk semua format URL Supabase.
- Permission storage: policy `report-photos` menggunakan `(storage.foldername(name))[1] = auth.uid()::text`. Pastikan user yang menghapus adalah pemilik file. Untuk admin delete, ini BLOKIR — admin tidak bisa menghapus file milik user lain dari client.
- **Admin delete scenario:** AdminReviewScreen menggunakan RPC (`resolveReportAsAdmin`, lalu UI delete menggunakan `deleteReport()`?). Perlu diperiksa flow delete admin — apakah admin menghapus lewat `deleteReport()` atau melalui mekanisme lain.

**⚠️ ISSUE DITEMUKAN:** Storage policy `report-photos` membatasi delete ke `auth.uid()` saja. Jika admin menghapus laporan mahasiswa dari UI, `supabase.storage.from('report-photos').remove()` akan gagal karena admin bukan pemilik file. Solusi: perlu storage policy tambahan yang mengizinkan admin, atau delete via server-side.

**Cara verifikasi:**
1. `npx tsc --noEmit` — 0 error
2. `npm run lint` — 0 error
3. Test manual: buat report dengan foto → delete report → cek Supabase Storage dashboard — pastikan file terhapus

---

### FASE R5 — NAV-002: chatOwner() `any` cast

**⚠️ FILE DIMODIFIKASI USER.** `AdminReviewScreen.tsx` memiliki perubahan unstaged.

**File yang akan diubah (dengan koordinasi):**
- `src/screens/admin/AdminReviewScreen.tsx:236` — ganti `const parent: any` → typed
- `src/navigation/types.ts` — mungkin perlu export tambahan

**Rencana patch:**
```ts
// Sebelum:
// eslint-disable-next-line @typescript-eslint/no-explicit-any
const parent: any = nav.getParent();
parent?.navigate('ChatTab', { screen: 'Inbox' });

// Sesudah:
import type { BottomTabNavigationProp } from '@react-navigation/bottom-tabs';
const parent = nav.getParent<BottomTabNavigationProp<AdminTabParamList>>();
parent?.navigate('ChatTab', { screen: 'Inbox' });
```

**Risiko regresi:**
- `BottomTabNavigationProp` harus tersedia dari `@react-navigation/bottom-tabs` (React Navigation v7)
- Type `AdminTabParamList` harus di-import
- Navigasi harus tetap berfungsi (runtime behavior tidak berubah, hanya type annotation)

**Cara verifikasi:**
1. `npx tsc --noEmit` — 0 error, tidak ada `as any` tersisa
2. `npm run lint` — 0 error, ESLint rule `no-explicit-any` tidak trigger

---

## 5. FILE OVERLAP & KONFLIK

| File | Fase | Konflik? |
|------|:----:|:--------:|
| `src/store/feedStore.ts` | R1 | Tidak — hanya R1 |
| `src/store/chatStore.ts` | R1 | Tidak — hanya R1 |
| `src/context/AuthContext.tsx` | R1 | Tidak — hanya R1 |
| `supabase-schema.sql` | R2 | Tidak — hanya R2 |
| `src/services/report.service.ts` | R4 | Tidak — hanya R4 |
| `src/screens/admin/AdminReviewScreen.tsx` | R5 | ⚠️ User modified — perlu izin |

---

## 6. RISIKO TERBUKA

1. **R4 admin delete storage permission**: Storage policy saat ini mengunci delete ke `auth.uid()`. Admin tidak bisa menghapus file milik user lain dari client tanpa policy tambahan.
2. **R5 file conflict**: `AdminReviewScreen.tsx` dimodifikasi user. Perubahan R5 harus diapply setelah memahami perubahan user.
3. **R1 circular dependency**: Import `useFeedStore`/`useChatStore` dari dalam `AuthContext` harus aman (Zustand store adalah module-level singleton).

---

## 7. LANGKAH BERIKUTNYA

1. **User review R0 plan ini.**
2. **User beri izin untuk memulai R1.**
3. Saya jalankan R1 → R2 → R3 → R4 → R5 secara berurutan, satu per satu, dengan konfirmasi antar fase.

**Status: FASE R0 selesai. Menunggu izin user untuk memulai FASE R1 — AUTH-001.**
