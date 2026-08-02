# AI HANDOFF — Cari.In Mobile (Final v2)

> **Update:** 28 Juli 2026
> **Commit:** `db0e1ff` + uncommitted time picker enhancement
> **Branch:** `main`
> **Status:** 🟢 READY FOR INTERNAL APK

---

## CARA PAKAI

```
1. Baca file ini sampai habis
2. Baca CHECKPOINT.md — status terkini
3. Baca remediation/REMEDIATION_CHECKPOINT.md — status remediation
4. Baca remediation/FINAL-REGRESSION-REPORT.md — ringkasan final
5. Audit: git status, git diff --stat, npx tsc --noEmit, npm run lint
6. JANGAN reset/commit/push tanpa izin user
7. JANGAN ubah file: audit/, remediation/ (read-only)
```

---

## 1. PROJECT INFO

| Item | Detail |
|------|--------|
| **Nama** | Cari.In — Lost & Found Kampus UNU Yogyakarta |
| **Stack** | Expo SDK 54, React Native 0.81.5, TypeScript 5.9 strict |
| **Backend** | Supabase (kytsksnyoyffwbksotps) — Auth + PostgreSQL + Storage + Realtime |
| **Navigasi** | React Navigation v7 (Stack + Tab + Drawer) |
| **State** | Context API (Auth + Notif) + Zustand v5 (feed, chat) |
| **Styling** | NativeWind v4 (Tailwind) + inline styles |
| **Path alias** | `@/*` = `src/*` |

---

## 2. GIT STATUS

### HEAD: `db0e1ff`

```
db0e1ff docs: mark IND-001 and IND-002 as resolved
d19b87f chore(screens): remove unused AdminCreateLostScreen
ee8821c fix(auth): remove duplicate profile fetch on startup
e8fb160 docs: update handoff, checkpoint, add remediation reports
5545fd8 chore(db): sync Supabase schema snapshot with remote database
bd50009 fix(nav): type-safe admin chat navigation with InteractionManager
86f3793 fix(report): clean report photos from storage on delete
bad386d fix(auth): reset Zustand stores on logout and suppress invalid refresh token LogBox
799bc10 FASE 6: tambah AI_NEXT_PROMPT
e04fa92 FASE 6: update handoff — AI_HANDOFF, CHECKPOINT, CLAUDE.md final
```

### UNCOMMITTED CHANGES (time picker enhancement — 6 files, +166/-31 lines)

| File | Changes | Purpose |
|------|:-------:|---------|
| `package.json` | +1 | Add `@react-native-community/datetimepicker` |
| `app.json` | +3/-1 | Expo config plugin auto-registered |
| `src/components/TimePickerButton.tsx` | NEW +160 | Reusable native time picker (glassmorphism) |
| `src/screens/main/CreateReportScreen.tsx` | +4/-19 | TextInput→TimePickerButton, remove parseEventTime |
| `src/screens/admin/AdminCreateFoundScreen.tsx` | +5/-16 | TextInput→TimePickerButton, remove parseEventTime |

### JANGAN DI-COMMIT

```
fix_glass*.js, promt.md, references/, uas-mopro/
audit/ (read-only)
remediation/ (read-only)
```

---

## 3. DATABASE (Supabase — kytsksnyoyffwbksotps)

| Komponen | Remote | Local Schema |
|----------|:------:|:------------:|
| Tables | 5 | ✅ Synced |
| RLS Policies | 14 | ✅ Synced |
| Functions | 14 | ✅ Synced |
| SECURITY DEFINER | 13/14 | ✅ |
| `search_path = public` | 14/14 | ✅ (all consistent) |
| Triggers | 5 | ✅ Synced |
| Storage buckets | 3 | report-photos, avatars, chat-media |
| Data | 8 reports, 1 conv, 3 msgs | Dummy seeded |

⚠️ **Pernah ketimpa project lain** — sudah di-restore. Data lama hilang.
⚠️ **Schema remote ≠ schema lama di git** — sudah di-sync via R2A. Pakai yang terbaru.

---

## 4. ARSITEKTUR NAVIGASI

```
RootNavigator
├── Loading → LoadingScreen
├── !auth → AuthNavigator (Stack)
│     Splash, RoleSelection, Login, Register, ForgotPassword
├── admin → AdminDrawer (Drawer) → AdminTabs (Tab)
│     DashboardTab│ReportsTab│CreateTab│ChatTab│AdminProfileTab
│     AdminChatStack: Inbox → ChatRoom → UserProfile
│     AdminDashboardStack: Dashboard → Review → EditReport
└── mahasiswa → MainNavigator (Tab + Modal)
      HomeTab│ChatTab│CreateTab(FAB)│MyPostsTab│ProfileTab
      HomeStack: Feed → DetailLost/Found → ChatRoom → UserProfile
```

---

## 5. PATTERN WAJIB

- **Pressable**: children-as-function `{({pressed}) => <View>}` — jangan style function
- **Image**: ukuran angka eksplisit
- **Modal back**: `nav.getParent()` bukan `goBack()`
- **Header title**: `pointerEvents="none"`
- **Supabase error**: `PostgrestError` bukan `Error` — bungkus `new Error(error.message)`
- **Navigation types**: `AdminTabParamList` untuk tab navigation, `ChatStackParamList` untuk stack
- **Zustand reset**: Panggil `useFeedStore.getState().reset()` + `useChatStore.getState().reset()` di logout
- **Time picker**: Gunakan `TimePickerButton` dari `@/components/TimePickerButton` — jangan TextInput manual. Props: `value: Date | null`, `onChange: (date: Date | null) => void`, `accentColor?: string`. Kirim ke Supabase via `eventTime?.toISOString() ?? null`.

---

## 6. AKUN TEST

| Role | Email | Password | UUID |
|------|-------|----------|------|
| admin | admin@cariin.app | admin123 | c80aa818-4803-42f0-9265-5bb52cc81e19 |
| mahasiswa | faiz@student.unu-jogja.ac.id | faizfaiz | 14719036-99a4-4b8d-9bf0-8dce43cee0e0 |

---

## 7. STATUS REMEDIATION (3 High + 3 Medium)

| Fase | Finding | Severity | Status | What Changed |
|:----:|---------|:--------:|:------:|-------------|
| R1 | AUTH-001 — Store tidak di-reset | High | ✅ | `reset()` di feedStore + chatStore, dipanggil di logout + SIGNED_OUT |
| R1A | Invalid Refresh Token LogBox | — | ✅ | `LogBox.ignoreLogs` + error handler di `loadInitial()` |
| R2 | DB-001 — search_path inkonsisten | High | ✅ Remote | Semua 14 remote function sudah `search_path=public` |
| R2A | Schema Sync | — | ✅ | `supabase-schema.sql` disinkronkan dengan remote via Management API |
| R2B | RPC Contract Verification | — | ✅ | 6 RPC TypeScript calls diverifikasi kompatibel dengan remote |
| R3 | NAV-001 — ChatRoom back button | High | ✅ Closed | InteractionManager fix (ke-7) stabil, tidak perlu code change |
| R4 | DB-002 — Storage cleanup | Medium | ✅ | `deleteReport()` hapus file dari `report-photos` sebelum delete DB |
| R4A | Delete Flow Design Review | — | ✅ | Desain A (Storage→DB, best-effort) verified optimal |
| R5 | NAV-002 — `as any` type cast | Medium | ✅ | `BottomTabNavigationProp<AdminTabParamList>` gantikan `any` |
| R6 | Final Regression | — | ✅ | 0 regresi, TSC 0, Lint 0, Expo 18/18 |
| R7 | Device & APK Test | — | 🔄 | Static selesai — menunggu device testing + APK build |

---

## 8. KNOWN ISSUES

| ID | Issue | Severity | Action |
|----|-------|:--------:|--------|
| IND-001 | Double profile fetch on startup (loadInitial + onAuthStateChange) | Medium | ✅ Fixed — skip fetch in loadInitial |
| IND-002 | Dead code `AdminCreateLostScreen.tsx` 17KB | Medium | ✅ Fixed — file deleted |
| IND-005 | `update_admin_report` remote body doesn't update `event_time` | Low | Add to SQL SET clause |
| IND-007 | Duplicate `admin_resolve_report` function on remote | Info | Drop redundant function |
| L1 | Admin cannot delete student storage files (policy gap) | Low | Add admin storage policy |
| L2 | No push notification token registration | Low | Implement `getExpoPushTokenAsync` |
| L3 | `getAdminStats()` full table scan | Low | Replace with RPC aggregate |
| L4 | `AdminReviewScreen.tsx` 784 lines | Low | Extract sub-components |

---

## 9. FILE KRITIS

| File | Fungsi | Catatan |
|------|--------|--------|
| `src/context/AuthContext.tsx` | Auth state, logout, store reset | 235 lines |
| `src/services/supabase.ts` | Supabase client, SecureStore chunking | 95 lines |
| `src/services/report.service.ts` | CRUD reports, RPC calls, storage cleanup | 337 lines |
| `src/store/feedStore.ts` | Feed cache + filter (Zustand persist) | 122 lines |
| `src/store/chatStore.ts` | Chat state + realtime (Zustand) | 103 lines |
| `src/navigation/types.ts` | All navigation param types | 130 lines |
| `src/components/TimePickerButton.tsx` | Reusable native time picker (glassmorphism) | 160 lines |
| `src/screens/admin/AdminReviewScreen.tsx` | Admin moderation screen | 784 lines |
| `src/screens/admin/AdminCreateFoundScreen.tsx` | Admin walk-in form (pake TimePickerButton) | 535 lines |
| `src/screens/chat/ChatRoomScreen.tsx` | Chat UI + realtime | 377 lines |
| `supabase-schema.sql` | Full DB schema (synced from remote) | 467 lines |
| `App.tsx` | Entry point, LogBox config | 37 lines |

---

## 10. QUICK COMMANDS

```bash
npx tsc --noEmit               # Type check
npm run lint                    # ESLint
npx expo-doctor                # Health check
npm start                      # Dev server
npx expo start --clear         # Clear cache
eas build --platform android --profile production  # Build APK
```

---

## 11. REMEDIATION REPORTS (READ-ONLY)

```
remediation/
├── 00-REMEDIATION-PLAN.md           # Rencana awal
├── REMEDIATION_CHECKPOINT.md        # Status per fase
├── FINAL-REGRESSION-REPORT.md       # Ringkasan final
├── COMPREHENSIVE-AUDIT-REPORT.md    # Audit post-remediation
├── INDEPENDENT-AUDIT-REPORT.md      # Audit independen (fresh eyes)
├── DEVICE-AND-APK-TEST-REPORT.md    # Test matrix untuk device
└── sql/
    ├── R2-DB-001-APPLY.sql          # Tidak diperlukan (remote sudah fix)
    └── R2-DB-001-ROLLBACK.sql       # Tidak diperlukan
```

---

## 12. YANG BELUM

1. ⬜ Device testing — 27 scenarios + time picker UX test
2. ⬜ APK build — `eas build --platform android --profile production`
3. ⬜ APK smoke test — 10 steps documented
4. ⬜ Demo video + rekaman (script di `uas-mopro/`)
5. ⬜ Commit time picker changes (1 commit ready)
6. ⬜ Push
7. ✅ IND-001 fix (double profile fetch)
8. ✅ IND-002 (delete dead code)
9. ⬜ IND-005 + IND-007 (remote SQL, butuh izin)
10. ⬜ UXR-001: Time picker native — ganti manual input jadi native picker (uncommitted)

---

## 13. LARANGAN

- JANGAN commit/push/reset/checkout/clean tanpa izin user
- JANGAN ubah file di `audit/` dan `remediation/`
- JANGAN apply SQL ke remote tanpa izin
- JANGAN deploy ke Play Store
- JANGAN gunakan service-role key di client
- JANGAN hapus perubahan user yang belum di-commit
