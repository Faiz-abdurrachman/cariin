# AI HANDOFF — Cari.In Mobile (Final)

> **Update:** 27 Juli 2026
> **Commit:** `597c3f9`
> **Branch:** `main`

---

## CARA PAKAI

```
1. Baca file ini sampe abis
2. Baca CHECKPOINT.md — status terkini
3. Audit: git status, tsc --noEmit, npm run lint
4. JANGAN reset/commit/push tanpa izin user
```

---

## 1. PROJECT INFO

| Item | Detail |
|------|--------|
| **Nama** | Cari.In — Lost & Found Kampus |
| **Stack** | Expo SDK 54, React Native 0.81.5, TypeScript strict |
| **Backend** | Supabase (Auth + PostgreSQL + Storage + Realtime) |
| **Navigasi** | React Navigation v7 (Stack + Tab + Drawer) |
| **State** | Context API (Auth) + Zustand v5 (feed, chat) |
| **Akun test** | admin@cariin.app / admin123 — faiz@student.unu-jogja.ac.id / faizfaiz |

---

## 2. GIT STATUS

```bash
597c3f9 FASE 6: tambah narasi di script admin & mahasiswa
75afdc0 FASE 6: tambah visual di script admin & mahasiswa
8f674dc FASE 6: tambah naskah narasi demo
1c88f48 FASE 6: pisah script demo — admin & mahasiswa terpisah
e9770ce FASE 6: final — restore DB, seed data, HTML presentation
4d6dcbf docs: update handoff sesi 2026-07-21

# File jangan di-commit
fix_glass*.js, promt.md, references/, uas-mopro/diagrams.html
AdminCreateLostScreen.tsx (dead code)
```

---

## 3. DATABASE

| Komponen | Status |
|----------|--------|
| Tables | 5: profiles, reports, conversations, messages, notifications |
| RLS | ✅ 14 policies |
| RPC | ✅ 10 functions |
| Triggers | ✅ 5 |
| Storage | ✅ 3 buckets |
| Data | 8 reports, 1 conversation, 3 messages (dummy seeded) |

**⚠️ Pernah ketimpa project lain** — schema & data di-restore. Data lama ilang.

---

## 4. BUG STATUS

### ✅ Fixed
- SuccessScreen cropping, Walk-in Chat button, Admin CreateTab double page
- UserProfile crash, event_time validation, Audit hardening
- update_admin_report p_event_time (ditambahkan)
- admin_mark_report_resolved (dibuat)

### ⚠️ UNTESTED — ChatRoom Back Button
- Commit `afb5330` — fix ke-5, pakai setTimeout 200ms
- 4 pendekatan sebelumnya gagal (goBack, replace, reset, redirect)
- **Kalau masih gagal:** jangan ulangi replace/reset/redirect. Coba InteractionManager atau ubah arsitektur.

---

## 5. ARSITEKTUR NAVIGASI

```
RootNavigator
├── Loading → LoadingScreen
├── !auth → AuthNavigator (Stack)
├── admin → AdminDrawer (Drawer) → AdminTabs (Tab)
│     DashboardTab│ReportsTab│CreateTab│ChatTab│ProfileTab
└── mahasiswa → MainNavigator (Tab + Modal)
      HomeTab│ChatTab│CreateTab(FAB)│MyPostsTab│ProfileTab
```

---

## 6. PATTERN Wajib

- **Pressable**: children-as-function `{({pressed}) => <View>}` — jangan style function
- **Image**: ukuran angka eksplisit
- **Modal back**: `nav.getParent()` bukan `goBack()`
- **Header title**: `pointerEvents="none"`
- **Supabase error**: `PostgrestError` bukan `Error` — bungkus

---

## 7. AKUN TEST

| Role | Email | Password | UUID |
|------|-------|----------|------|
| admin | admin@cariin.app | admin123 | c80aa818-4803-42f0-9265-5bb52cc81e19 |
| mahasiswa | faiz@student.unu-jogja.ac.id | faizfaiz | 14719036-99a4-4b8d-9bf0-8dce43cee0e0 |

---

## 8. YANG BELUM

1. Test ChatRoom back button di HP
2. Demo video (script di uas-mopro/)
3. Rekaman & dokumentasi final
4. Push (user minta push — tapi tunggu izin)
