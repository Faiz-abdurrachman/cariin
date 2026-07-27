# Script Demo — HP Admin

> **Akun:** `admin@cariin.app` / `admin123`

---

## Scene 1 — Login

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| SplashScreen logo Cari.In | Buka aplikasi |
| RoleSelection — 2 kartu (Mahasiswa / Admin) | Tap **"Admin"** |
| LoginScreen — aksen indigo, badge "Portal Admin" | Isi email: `admin@cariin.app` |
| Field password | Isi password: `admin123` |
| Tombol "Masuk" | Tap **"Masuk"** |
| **DashboardScreen** — stat cards: Pending / Aktif / Selesai / Total | [PAUSE] — tunjukin Dashboard + tab filter |

---

## Scene 2 — Approve Laporan

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Dashboard — tab "Pending" | Tap **tab Pending** |
| List laporan pending (ada laporan baru dari mahasiswa) | Tap laporan |
| **AdminReviewScreen** — detail laporan + foto | [Scroll — liat detail] |
| Tombol "Setujui" (Approve) | Tap **"Setujui"** |
| Laporan berubah status jadi **Approved** | [PAUSE] — HP Mahasiswa pull-to-refresh & lihat |

---

## Scene 3 — Balas Chat

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Tab bar — icon Pesan/Chat (ke-4 dari kiri) | Tap **Tab Chat** |
| **InboxScreen** — percakapan baru muncul | Tap percakapan |
| **ChatRoomScreen** — liat pesan dari mahasiswa | [Baca pesan] |
| Input text | Ketik: *"Waalaikumsalam. Untuk saat ini belum ada yang menyerahkan. Akan kami update."* |
| Tombol kirim | Tap **kirim (➤)** |
| Pesan terkirim | [PAUSE] — HP Mahasiswa bakal nerima realtime |

---

## Scene 4 — Walk-in Report

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Tab bar — tombol Buat (+) di tengah | Tap **Buat (+)** |
| **AdminCreateReportScreen** — form | Pilih **HILANG** (oranye) |
| Field Nama Pelapor | Isi: "Rizky Hidayat" |
| Field NIM | Isi: "241111030" |
| Field Fakultas | Isi: "FTI" |
| Field Judul | Isi: "Kacamata Hitam Oakley" |
| Field Kategori | Pilih: Aksesoris |
| Field Lokasi | Isi: "Lapangan Basket" |
| Field Deskripsi | Isi: "Kacamata hitam merk Oakley" |
| Switch jenis laporan | **Geser ke "MENEMUKAN"** |
| 💡 **Field "Titik Penitipan" muncul otomatis!** | **TUNJUKIN — gak pindah halaman!** |
| Field Titipan | Isi: "Satpam Lobby" |
| Switch balik | **Geser ke "HILANG"** — Titipan hilang |
| Tombol Submit | Tap **Submit** |
| **Laporan langsung Approved — badge "Via Admin"** | [PAUSE] |

---

## Scene 5 — Selesaikan Laporan

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Tab bar — icon Laporan (tab ke-2) | Tap **Tab "Laporan"** |
| **AdminReportsScreen** — semua laporan | Filter **"Aktif"** |
| List laporan aktif | Pilih laporan → tap |
| Tombol "Selesaikan" | Tap **"Selesaikan"** |
| Status berubah jadi **"Selesai"** | Kembali ke Dashboard |
| **Dashboard — stat cards berubah** | [PAUSE] |

---

## Scene 6 — Drawer & Logout

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Dashboard — icon ☰ (pojok kiri atas) | Tap **☰** |
| **Drawer terbuka dari kiri** — menu: Beranda, Tentang Cari.In, Keluar | [Tunjukin isi Drawer] |
| Menu "Tentang Cari.In" | Tap **"Tentang Cari.In"** |
| **AboutScreen** — info app: Versi 1.0.0, package, stack | [Tunjukin] |
| Icon ☰ | Tap **☰** lagi — Drawer masih bisa dibuka |
| Menu "Beranda" | Tap **"Beranda"** — balik ke Dashboard |
| Icon ☰ | Tap **☰** |
| Menu "Keluar" | Tap **"Keluar"** |
| Alert konfirmasi | Tap **"Keluar"** (konfirmasi) |
| **Kembali ke RoleSelection** | [END RECORD] ✅ |
