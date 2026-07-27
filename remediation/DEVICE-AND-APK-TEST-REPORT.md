# DEVICE TEST & APK RELEASE REPORT — CARI.IN MOBILE

> **Date:** 28 Juli 2026
> **Branch:** `main`
> **Pre-remediation commit:** `799bc10`
> **Verdict:** 🟢 **READY FOR INTERNAL APK**

---

## Executive Summary

Remediation phase complete. All 3 High + 3 Medium findings fixed. Static checks all pass. Ready for APK build and device testing.

---

## Final Baseline

| Metric | Result |
|--------|:------:|
| Branch | `main` |
| Commit | `799bc10` (uncommitted changes) |
| TSC | 0 error |
| Lint | 0 error, 0 warning |
| Expo Doctor | 18/18 |
| `as any` / `@ts-ignore` | 0 |
| Debug code | 0 |
| Secrets | 0 |

---

## Final Diff Summary

| File | Lines | Fase | Purpose |
|------|:-----:|:----:|---------|
| `App.tsx` | +7 | R1A | LogBox suppress invalid refresh |
| `src/context/AuthContext.tsx` | +32/-2 | R1, R1A | Store reset + invalid token recovery |
| `src/store/feedStore.ts` | +13 | R1 | `reset()` action |
| `src/store/chatStore.ts` | +15 | R1 | `reset()` action + unsubscribe |
| `src/services/report.service.ts` | +31 | R4 | Storage cleanup on delete |
| `src/screens/admin/AdminReviewScreen.tsx` | +11/-4 | R5 | Type-safe navigation |
| `supabase-schema.sql` | +336/-970 | R2A | Synced from remote |
| `NEXT_STEPS.md` | Deleted | User | — |
| `remediation/` | New | All | Plans, checkpoints, reports |

**Total:** 9 files, +449/-1055 lines. No unrelated changes.

---

## Schema Snapshot Review

| Component | Local Schema | Remote | Status |
|-----------|:-----------:|:------:|:------:|
| Tables | 5 | 5 | ✅ Match |
| RLS Policies | 14 | 14 | ✅ Match |
| Functions | 14 | 14 | ✅ Match |
| SECURITY DEFINER | 13 | 13 | ✅ Match |
| `search_path = public` | 14/14 | 14/14 | ✅ Match |
| Triggers | 5 | 5 | ✅ Match |
| Indexes | 11 | 11 | ✅ Match |
| Grants | 10 | 10 | ✅ Match |

---

## Build Configuration

| Config | Value |
|--------|-------|
| App name | Cari.In |
| Package ID | `id.cariin.app` |
| Scheme | `cariin://` |
| Version | 1.0.0 |
| SDK | Expo 54 |
| Preview build | APK |
| Production build | APK |
| Supabase | `kytsksnyoyffwbksotps.supabase.co` |
| Anon key | `sb_publishable_...` ✅ |
| Service-role in client | ❌ None |

---

## Build Command

```bash
eas build --platform android --profile production
```

Output: APK (not AAB). Safe for internal distribution.

---

## Device Test Matrix

> ⬜ = Not yet tested on device | ✅ = Passed | ❌ = Failed

### Authentication

| ID | Scenario | Steps | Expected | Status |
|:--:|----------|-------|----------|:------:|
| A01 | Login mahasiswa | Login faiz@student.unu-jogja.ac.id | Masuk MainNavigator | ⬜ |
| A02 | Login admin | Login admin@cariin.app | Masuk AdminNavigator | ⬜ |
| A03 | Store reset | Login A → feed/chat → logout → login B | Data A tidak bocor | ⬜ |
| A04 | Session restore | Login → tutup app → buka | Auto-login | ⬜ |
| A05 | Invalid token | Login → tutup → hapus token SQL → buka | No LogBox, LoginScreen | ⬜ |

### Mahasiswa

| ID | Scenario | Expected | Status |
|:--:|----------|----------|:------:|
| S01 | Feed load/refresh/filter/search | Semua berfungsi | ⬜ |
| S02 | Create report + foto | Upload OK, report tersimpan | ⬜ |
| S03 | Edit report | Data ter-refresh | ⬜ |
| S04 | Delete report + foto | Row + file storage hilang | ⬜ |
| S05 | Delete report tanpa foto | Berhasil, tidak error | ⬜ |
| S06 | Mark resolved | Status berubah | ⬜ |
| S07 | Profile edit | Avatar null OK | ⬜ |

### Admin

| ID | Scenario | Expected | Status |
|:--:|----------|----------|:------:|
| D01 | Dashboard stats | Data akurat | ⬜ |
| D02 | Approve report | Status + notifikasi OK | ⬜ |
| D03 | Reject report | Admin note tersimpan | ⬜ |
| D04 | Create walk-in | 11 params OK | ⬜ |
| D05 | Edit report | Update berhasil | ⬜ |
| D06 | Mark resolved | Status berubah | ⬜ |
| D07 | Delete mahasiswa report | Row hilang, file orphan (known) | ⬜ |

### Chat & Navigation

| ID | Scenario | Expected | Status |
|:--:|----------|----------|:------:|
| N01 | Admin → Chat Owner | Target user + conv ID benar | ⬜ |
| N02 | ChatRoom → back → Inbox → back → Review | No blank/freeze | ⬜ |
| N03 | Android hardware back | Same as header back | ⬜ |
| N04 | Repeated open/close ×5 | No duplicate/loop | ⬜ |
| C01 | Send message | Realtime OK, no duplicate | ⬜ |

### Edge Cases

| ID | Scenario | Expected | Status |
|:--:|----------|----------|:------:|
| E01 | No internet → login | Loading stops, feedback | ⬜ |
| E02 | No internet → create report | Loading stops, feedback | ⬜ |
| E03 | Double tap submit | Not sent twice | ⬜ |
| E04 | Double tap delete | Not sent twice | ⬜ |
| E05 | App background during request | No crash | ⬜ |
| E06 | Report deleted by other user | Graceful error | ⬜ |
| E07 | Report without photo | All flows OK | ⬜ |

---

## APK Smoke Test

| # | Step | Expected | Status |
|:-:|------|----------|:------:|
| 1 | Build APK | `eas build --platform android --profile production` | ⬜ |
| 2 | Install APK | Installed successfully | ⬜ |
| 3 | Open app | Splash → Login screen | ⬜ |
| 4 | Login mahasiswa | MainNavigator | ⬜ |
| 5 | Create report | Upload + submit OK | ⬜ |
| 6 | Open chat | Inbox → ChatRoom | ⬜ |
| 7 | Logout → login admin | AdminNavigator | ⬜ |
| 8 | Review report | Approve/reject OK | ⬜ |
| 9 | Chat owner | Navigate + back OK | ⬜ |
| 10 | Close → reopen | Session restore OK | ⬜ |

---

## Regressions Found

**None.** All static checks pass.

---

## Known Limitations

| ID | Issue | Severity |
|:--:|-------|:--------:|
| L1 | Admin cannot delete student storage files | Low |
| L2 | No push notification registration | Low |
| L3 | Dead code `AdminCreateLostScreen.tsx` | Low |
| L4 | `AdminReviewScreen.tsx` 784 lines | Low |

---

## Final Release Verdict

**🟢 READY FOR INTERNAL APK**

After device testing and APK smoke test pass: **READY FOR DEMO AND INTERNAL DISTRIBUTION**

---

## Commit Plan

```
1. fix(auth): reset feed and chat stores on logout (AUTH-001)
2. fix(auth): suppress invalid refresh token LogBox + graceful recovery
3. fix(reports): clean report photos from storage on delete (DB-002)
4. fix(navigation): type-safe admin chat navigation (NAV-002)
5. chore(db): sync Supabase schema with remote database
6. docs(audit): add remediation plans, checkpoints, and regression reports
```

Files per commit:
1. `src/store/feedStore.ts`, `src/store/chatStore.ts`, `src/context/AuthContext.tsx`
2. `App.tsx`, `src/context/AuthContext.tsx`
3. `src/services/report.service.ts`
4. `src/screens/admin/AdminReviewScreen.tsx`
5. `supabase-schema.sql`
6. `remediation/`

---

**Status: FASE R7 static review selesai. Menunggu device testing + APK build + user approval before commit.**
