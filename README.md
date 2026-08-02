# Cari.In — Campus Lost & Found App

> **"Cariin barangmu di kampus."**
>
> Mobile application for UNU Yogyakarta campus—report lost items, browse found items, and connect safely via in-app chat. All reports are moderated by campus security (admin) before publication.

---

## Overview

**Cari.In** is a campus lost & found platform built with React Native and Supabase. Students report lost or found items through a moderated workflow. Admin (security personnel) reviews every submission before it appears on the public feed. Communication between finders and owners happens through an in-app chat system—no personal contact information is ever exposed.

| | |
|---|---|
| **Platform** | Android (iOS compatible) |
| **Package ID** | `id.cariin.app` |
| **Deep Link Scheme** | `cariin://` |
| **Repository** | `Faiz-abdurrachman/cariin` |
| **Supabase Project** | `kytsksnyoyffwbksotps` |

---

## Tech Stack

| Layer | Technology |
|---|---|
| **Framework** | React Native 0.81.5 |
| **Runtime** | Expo SDK 54 (Managed Workflow) |
| **Language** | TypeScript 5.9 — strict mode |
| **Navigation** | React Navigation v7 (Stack + Bottom Tabs + Drawer) |
| **State Management** | React Context API (auth, notifications) + Zustand v5 (feed, chat) |
| **Styling** | NativeWind v4 (Tailwind CSS) + inline StyleSheet |
| **Backend** | Supabase — Auth, PostgreSQL, Storage, Realtime |
| **Build & Submit** | EAS Build (Android APK) |
| **Linting** | ESLint v9 (flat config) |

---

## Features

### Student

| Feature | Description |
|---|---|
| **Campus Email Auth** | Register/login with `@student.unu-jogja.ac.id` email |
| **Report Lost Items** | Submit lost item report with photo, category, location, and event time |
| **Report Found Items** | Submit found item report with custody point for item pickup |
| **Public Feed** | Browse approved lost & found reports with category/type filter and keyword search |
| **Report Detail** | View full report—photo, location, status, description |
| **My Posts** | Manage own reports (edit, delete, mark as resolved) |
| **Chat** | Real-time 1-on-1 chat with other users via Supabase Realtime |
| **Notifications** | Polling-based notification for report approval/rejection and new messages |
| **Profile** | Edit name, faculty, program, avatar upload |
| **Settings** | Change password, help center |

### Admin (Campus Security)

| Feature | Description |
|---|---|
| **Dashboard** | Stats overview—pending, approved, resolved, total reports |
| **Report Moderation** | Review every submission—approve or reject with reason note |
| **All Reports** | Browse all reports with status filter and search |
| **Walk-in Report** | Create report on behalf of a student (admin-sourced) |
| **Full CRUD** | Edit any report field, change photo, resolve, delete |
| **Chat** | 1-on-1 chat with student reporters via Inbox |
| **Notifications** | Auto-generated notification to student on report status change |

---

## Architecture

```
┌──────────────────────────────────────────┐
│              Expo / React Native          │
│  ┌─────────┐ ┌────────┐ ┌─────────────┐  │
│  │ Screens │ │ Stores │ │ Context API  │  │
│  │ (40+)   │ │(Zustand│ │ (Auth+Notif) │  │
│  │         │ │  v5)   │ │              │  │
│  └────┬────┘ └───┬────┘ └──────┬──────┘  │
│       │          │             │          │
│  ┌────┴──────────┴─────────────┴────┐     │
│  │         Services Layer            │     │
│  │  (auth, report, chat, upload...)  │     │
│  └────────────────┬──────────────────┘     │
└───────────────────┼────────────────────────┘
                    │ supabase-js (anon key)
┌───────────────────┼────────────────────────┐
│               Supabase                      │
│  ┌─────────┐ ┌──────────┐ ┌─────────────┐  │
│  │  Auth   │ │PostgreSQL│ │  Storage    │  │
│  │         │ │ + 14 RPC │ │  3 buckets  │  │
│  └─────────┘ └──────────┘ └─────────────┘  │
│  ┌──────────────────────────────────────┐   │
│  │  Realtime (chat + notifications)     │   │
│  └──────────────────────────────────────┘   │
└─────────────────────────────────────────────┘
```

### Navigation Structure

```
RootNavigator
├── LoadingScreen
├── AuthNavigator (Stack)
│   ├── Splash → RoleSelection → Login → Register
│   └── ForgotPassword → ResetPassword
├── AdminNavigator (Drawer → Tabs)
│   ├── Dashboard → Review → EditReport
│   ├── Reports (all, filterable)
│   ├── Create (walk-in lost/found)
│   ├── Chat (Inbox → ChatRoom → UserProfile)
│   └── Profile
└── MainNavigator (Student — Tabs + Modal)
    ├── Home (Feed → DetailLost/Found → ChatRoom → UserProfile)
    ├── Chat (Inbox → ChatRoom → UserProfile)
    ├── Create (FAB modal → Lost/Found form)
    ├── My Posts (Edit → EditPost)
    └── Profile (Settings, Help)
```

---

## Project Structure

```
src/
├── screens/
│   ├── auth/         Login, Register, ForgotPassword, ResetPassword,
│   │                 RoleSelection, Splash
│   ├── main/         HomeScreen (feed), DetailReportScreen,
│   │                 CreateReportScreen, SuccessScreen
│   ├── chat/         InboxScreen, ChatRoomScreen, NotificationsScreen
│   ├── profile/      ProfileScreen, MyPostsScreen, EditPostScreen,
│   │                 SettingsScreen, HelpScreen, UserProfileScreen
│   ├── admin/        Dashboard, Review, Reports, EditReport,
│   │                 CreateFound (walk-in), CreateReport, ChangePassword
│   └── LoadingScreen.tsx
├── components/       16 reusable UI components
│   ├── TimePickerButton   Native time picker with glassmorphism
│   ├── ReportCard         Feed/dashboard card
│   ├── ConfirmModal       Confirm/cancel dialog
│   ├── CategoryGrid       Category selector grid
│   └── ...                (AuthInput, EmptyState, FabButton, etc.)
├── services/         Supabase API abstraction
│   ├── auth.service.ts        Login, register, logout, password reset
│   ├── report.service.ts      CRUD + admin RPC calls + storage cleanup
│   ├── chat.service.ts        Conversations, messages, realtime
│   ├── notification.service.ts Polling-based unread count
│   ├── profile.service.ts     User profile fetch/update
│   ├── upload.service.ts      Image picker + Supabase Storage upload
│   └── supabase.ts            Supabase client (SecureStore chunking)
├── store/            Zustand v5 state
│   ├── feedStore.ts           Feed cache + filter + pagination (persist)
│   └── chatStore.ts           Conversations + messages + realtime subs
├── context/          React Context API
│   ├── AuthContext.tsx         Auth state, logout, store reset, recovery
│   └── NotifContext.tsx        Notification polling interval
├── navigation/       React Navigation v7
│   ├── types.ts               Full param list types
│   ├── index.tsx              Root navigator
│   ├── AuthNavigator.tsx
│   ├── MainNavigator.tsx
│   └── AdminNavigator.tsx
├── models/           Domain models
│   ├── User.ts, Report.ts, Admin.ts, Mahasiswa.ts
│   └── index.ts
├── utils/            Shared utilities
│   ├── constants.ts           COLORS, CATEGORIES, FACULTIES, RADIUS, SPACING
│   ├── formatters.ts          formatDateTime, formatRelativeTime, categoryLabel
│   └── validators.ts          Email, NIM, campus email validation
└── hooks/
    └── useKeyboardHeight.ts

App.tsx               Entry point, LogBox config
app.json              Expo config (scheme, plugins, permissions)
supabase-schema.sql   Full database schema (5 tables, 14 RPC, 14 RLS policies)
```

---

## Database

### Tables

| Table | Description | RLS Policies |
|---|---|---|
| `profiles` | User profiles — name, NIM, faculty, role, avatar | Select own, Update own |
| `reports` | Lost & found reports — type, status, category, location, photo | 6 policies: public approved, admin, own |
| `conversations` | Chat conversations — links two users per report | Participant-only select/insert |
| `messages` | Chat messages — content, read status | Via conversation participation |
| `notifications` | User notifications — type, title, body, read status | Select/update own |

### RPC Functions (14)

| Function | Role | Purpose |
|---|---|---|
| `is_admin()` | Helper | Check admin role |
| `get_my_profile()` | Student | Fetch own profile (bypass column grant) |
| `mark_report_resolved()` | Student | Mark own report as resolved |
| `approve_report()` | Admin | Approve + send notification |
| `reject_report()` | Admin | Reject + send notification |
| `update_report_status()` | Admin | Generic approve/reject (legacy) |
| `create_admin_report()` | Admin | Walk-in report creation |
| `update_admin_report()` | Admin | Edit any report field |
| `admin_mark_report_resolved()` | Admin | Mark any report resolved |

### Storage Buckets

| Bucket | Access | Purpose |
|---|---|---|
| `report-photos` | Public read, auth write | Report images |
| `avatars` | Public read, auth write | Profile avatars |
| `chat-media` | Private | Chat attachments |

### Triggers

| Trigger | Event | Action |
|---|---|---|
| `on_auth_user_created` | New auth user | Auto-create profile row |
| `on_new_message` | New message | Update conversation last_message |
| `on_report_approved` | Report approved | Notify reporter |
| `on_report_rejected` | Report rejected | Notify reporter |
| `handle_updated_at` | Row update | Set `updated_at = now()` |

---

## Setup

### Prerequisites

- Node.js 18+
- npm 9+
- Expo Go (iOS/Android) or development build
- Supabase project (see below)

### 1. Clone

```bash
git clone https://github.com/Faiz-abdurrachman/cariin.git
cd cariin/cariin-mobile
npm install
```

### 2. Environment Variables

```bash
cp .env.example .env
```

Edit `.env`:

```env
EXPO_PUBLIC_SUPABASE_URL=https://<your-project>.supabase.co
EXPO_PUBLIC_SUPABASE_ANON_KEY=sb_publishable_...
EXPO_PUBLIC_ALLOWED_EMAIL_DOMAIN=student.unu-jogja.ac.id
EXPO_PUBLIC_APP_NAME=Cari.In
EXPO_PUBLIC_APP_ENV=development
```

> ⚠️ Use the **anon/publishable key** (`sb_publishable_...`), **NOT** the `service_role` secret key.

### 3. Database

Run the full schema on your Supabase project:

1. Supabase Dashboard → SQL Editor → New Query
2. Paste entire `supabase-schema.sql`
3. Click **Run**

Schema is idempotent — safe to run multiple times. Creates all tables, RLS policies, RPC functions, triggers, and storage buckets.

### 4. Auth Redirect

Supabase Dashboard → Authentication → URL Configuration:
- Add: `cariin://reset-password`

### 5. Seed Test Accounts

```sql
SELECT create_user('admin@cariin.app', 'admin123', 'admin');
SELECT create_user('faiz@student.unu-jogja.ac.id', 'faizfaiz', 'mahasiswa');
```

### 6. Run

```bash
npx expo start
```

Scan QR code with Expo Go.

Additional modes:
```bash
npx expo start --tunnel      # Remote access via ngrok
npx expo start --clear       # Clear Metro cache
```

---

## Verification

```bash
npx tsc --noEmit    # TypeScript check
npm run lint         # ESLint
npx expo-doctor      # Expo health check
```

All three must return **0 errors** before claiming a successful setup.

---

## Build (APK)

```bash
npm install -g eas-cli
eas login
eas build --platform android --profile production
```

---

## Test Accounts

| Role | Email | Password |
|---|---|---|
| Admin | `admin@cariin.app` | `admin123` |
| Student | `faiz@student.unu-jogja.ac.id` | `faizfaiz` |

---

## Key Design Decisions

- **Pressable pattern**: Always use children-as-function `{({ pressed }) => <View>}` — never style-as-function
- **Time input**: Use `<TimePickerButton>` component (native picker), never manual `<TextInput>` for time
- **Modal navigation**: Use `navigation.getParent()` for modal back navigation
- **Supabase errors**: `PostgrestError` is not an `Error` instance — always wrap with `new Error(error.message)`
- **Store reset on logout**: `feedStore.reset()` + `chatStore.reset()` + `feedStore.persist.clearStorage()`
- **Storage cleanup on delete**: Report photo is removed from bucket before DB row deletion (best-effort)
- **Invalid refresh token**: Suppressed via `LogBox.ignoreLogs` + proper error handling in `loadInitial()`
- **Archive not yet implemented**: Mobile currently uses 4 statuses (`pending`, `approved`, `rejected`, `resolved`)

---

## Current Status

```
TypeScript:    0 error
ESLint:        0 error, 0 warning
Expo Doctor:   18/18 checks passed
Branch:        main
Last APK:      Not yet rebuilt with latest changes
```

---

## Submission Info

| | |
|---|---|
| **Course** | Mobile Programming |
| **Institution** | UNU Yogyakarta |
| **Semester** | 4 (Even 2025/2026) |
| **Lecturer** | Yana Hendriana |
