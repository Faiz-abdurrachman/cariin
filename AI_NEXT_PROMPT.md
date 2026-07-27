Lu melanjutkan project **Cari.In Mobile** di:

/home/faiz/Semester 4/Mobile Programming/cariin/cariin-mobile

## WAJIB baca BERURUTAN sebelum coding:
1. CLAUDE.md — pattern wajib + gotcha
2. AI_HANDOFF.md — konteks lengkap
3. CHECKPOINT.md — status terkini

## Audit wajib:
```bash
git status --short
npx tsc --noEmit
npm run lint
```

## Kondisi penting:
- Worktree ada untracked files (fix_glass*.js, promt.md, references/) — JANGAN di-commit
- JANGAN reset/checkout/clean/push tanpa izin user
- Supabase project kytsksnyoyffwbksotps — ACTIVE_HEALTHY, schema udah di-restore
- DB PERNAH KETIMPA project lain — data lama ilang, dummy udah di-seed ulang
- ChatRoom back button (commit afb5330) — BELUM DIVERIFIKASI di HP, fix ke-5
- TSC 0 error, Lint 0 error, Expo Doctor 18/18

## Akun test:
| Role | Email | Password |
|------|-------|----------|
| Admin | admin@cariin.app | admin123 |
| Mahasiswa | faiz@student.unu-jogja.ac.id | faizfaiz |

## Kalau error refresh token:
Clear data Expo Go / uninstall → install ulang → login ulang. Session lama gak valid karena DB pernah di-restore.
