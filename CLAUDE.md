# CLAUDE.md — Cari.In Mobile

> Auto-read pas start sesi. **Target:** AI baru langsung paham tanpa briefing manual.

---

## 0. PROTOKOL RESUME

Saat start sesi:
1. **Baca AI_HANDOFF.md** — konteks lengkap
2. **Baca CHECKPOINT.md** — status terkini
3. **Audit:** `git status`, `npx tsc --noEmit`, `npm run lint`
4. **JANGAN** reset/commit/push tanpa izin eksplisit
5. **JANGAN** ubah file: CONTEXT.md, UI_AUDIT.md, LAPORAN-AKHIR.md

---

## 1. PROJECT

Cari.In — lost & found kampus UNU Yogyakarta.
- Expo SDK 54, RN 0.81.5, TypeScript strict
- Supabase (Auth + PostgreSQL + Storage + Realtime)
- React Navigation v7 (Stack + Tab + Drawer)
- Context API + Zustand v5
- Path alias `@/*` = `src/*`

---

## 2. PATTERN WAJIB

### 2.1 — Pressable: WAJIB children-as-function
```tsx
// ✅ BENAR
<Pressable onPress={...}>
  {({ pressed }) => (
    <View style={{ opacity: pressed ? 0.85 : 1 }}>...</View>
  )}
</Pressable>

// ❌ SALAH — sering broken di SDK 54
<Pressable style={({ pressed }) => ({ opacity: pressed ? 0.85 : 1 })}>
```

### 2.2 — Image: ukuran angka eksplisit
Jangan `width: '100%', height: '100%'` di dalam Pressable — parent bisa kolaps.

### 2.3 — Modal back: pakai parent navigator
```ts
const root = nav.getParent<StackNavigationProp<RootStackParamList>>();
if (root && root.canGoBack()) root.goBack();
```

### 2.4 — Header title: `pointerEvents="none"`
Title `position: absolute` bisa nutup tombol back.

### 2.5 — Supabase error
```ts
// PostgrestError bukan Error instance — bungkus
if (error) throw new Error(error.message);
```

### 2.6 — Time picker: WAJIB pakai TimePickerButton
```tsx
// ✅ BENAR — native picker (iOS modal spinner, Android dialog)
import { TimePickerButton } from '@/components/TimePickerButton';
const [eventTime, setEventTime] = useState<Date | null>(null);
// ...
<TimePickerButton value={eventTime} onChange={setEventTime} accentColor={COLORS.primary} />
// Kirim ke Supabase:
event_time: eventTime?.toISOString() ?? null,

// ❌ SALAH — TextInput manual untuk jam
<Input value={eventTime} onChangeText={setEventTime} placeholder="Cth: 14:30" keyboardType="..." />
```

---

## 3. AKUN TEST

| Role | Email | Password | UUID |
|------|-------|----------|------|
| admin | admin@cariin.app | admin123 | c80aa818-4803-42f0-9265-5bb52cc81e19 |
| mahasiswa | faiz@student.unu-jogja.ac.id | faizfaiz | 14719036-99a4-4b8d-9bf0-8dce43cee0e0 |

---

## 4. QUICK COMMANDS

```bash
npm start                          # Dev server
npx expo start --clear             # Cache clear
npx expo start --tunnel --clear    # Tunnel mode
npx tsc --noEmit                   # Type check
npm run lint                       # ESLint
npx expo-doctor                    # Health check (18/18)
eas build --platform android --profile production  # Build APK
```

---

## 5. BUG TERBUKA

**ChatRoom Back Button** — commit `bd50009`, fix ke-7 dengan InteractionManager.
Sudah verified stabil secara static. Belum diverifikasi di HP.
Kalau masih gagal: ubah arsitektur navigasi chat.

---

## 6. DB STATUS

✅ Fully restored setelah ketimpa project lain.
✅ 5 tables, 14 RLS policies, 10 RPC functions, 5 triggers.
✅ Data dummy: 8 reports, 1 conversation, 3 messages.
❌ Data lama (22 reports + chat history) — ilang permanent.

---

## 7. FILE JANGAN DI-COMMIT

- `fix_glass*.js`, `promt.md`, `references/`
- `uas-mopro/`
