# Script Demo — HP Mahasiswa

> **Akun:** `faiz@student.unu-jogja.ac.id` / `faizfaiz`

---

## Scene 1 — Login

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| SplashScreen logo Cari.In | Buka aplikasi |
| RoleSelection — 2 kartu (Mahasiswa / Admin) | Tap **"Mahasiswa"** |
| LoginScreen — aksen biru, badge "Mahasiswa" | Isi email: `faiz@student.unu-jogja.ac.id` |
| Field password | Isi password: `faizfaiz` |
| Tombol "Masuk" | Tap **"Masuk"** |
| **Feed HomeScreen** — muncul kartu laporan (Dompet Hitam, Kunci Motor, dll) | [PAUSE] — scroll bentar, tunjukin feed |

---

## Scene 2 — Create Laporan

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Bottom Tab — tombol FAB (+) di tengah | Tap **FAB (+)** |
| **CreateReportScreen** — form laporan | Pilih **HILANG** (aksen oranye) |
| Tombol upload foto | Tap icon kamera → galeri → **pilih foto** |
| Form: Judul, Kategori, Lokasi, Deskripsi, Jam Kejadian | Isi: "Dompet Hitam Eiger", Dompet/Tas, "Parkiran Barat", "Dompet hitam Eiger berisi KTP dan KTM", "14:30" |
| Tombol "Kirim Laporan" | Tap **"Kirim Laporan"** |
| **SuccessScreen** — centang hijau + "Laporan berhasil dikirim" | [PAUSE sebentar] |
| **MyPostsScreen** — laporan baru dengan status **"Menunggu Review"** | Tap **"Lihat Laporanku"** |
| Home | [PAUSE] — Kembali ke Home |

---

## Scene 3 — Laporan Di-approve

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Feed HomeScreen | Tunggu Admin approve |
| Feed di-pull ke bawah | **Pull-to-refresh** — tarik feed ke bawah |
| Laporan baru muncul di feed dengan status **Aktif** | Tap laporan |
| **DetailReportScreen** — foto, status "Aktif", lokasi, deskripsi | [PAUSE] — tunjukin detail |

---

## Scene 4 — Chat

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Detail laporan — tombol "Chat" | Tap **"Chat"** |
| **ChatRoomScreen** — layar kosong (belum ada pesan) | [Tunjukin] |
| Input text + tombol kirim | Ketik: *"Assalamualaikum, mau tanya soal laporan saya. Ada info baru?"* |
| Bubble pesan muncul di **KANAN** (warna biru) | Tap **kirim (➤)** |
| | Tunggu Admin balas |
| 💬 **Bubble abu-abu masuk di KIRI** — muncul otomatis! | **TUNJUKIN — ini realtime, gak perlu refresh!** |
| Input text | Ketik: *"Baik terima kasih"* → kirim |
| | [PAUSE] |

---

## Scene 5 — Notifikasi & Inbox

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| HomeScreen — icon Bell 🔔 di pojok kanan atas | Tap **Bell 🔔** |
| **NotificationsScreen** — list notif: "Pesan Baru", "Laporan Disetujui" | [Scroll — tunjukin] |
| | Kembali |
| Tab bar — icon Pesan/Chat | Tap **Tab "Pesan"** |
| **InboxScreen** — percakapan muncul dengan cuplikan pesan terakhir | [PAUSE — tunjukin Inbox] |

---

## Scene 6 — Logout

| 🖥️ Visual di Layar | 👆 Aksi |
|--------------------|---------|
| Tab bar — icon Profile (paling kanan) | Tap **Tab Profile** |
| ProfileScreen — nama, NIM, fakultas, foto | [Tunjukin sebentar] |
| Scroll | **Scroll ke bawah** |
| Tombol "Keluar" (warna merah) | Tap **"Keluar"** |
| Alert konfirmasi: "Keluar dari Cari.In?" | Tap **"Keluar"** (konfirmasi) |
| **Kembali ke RoleSelection** | [END RECORD] ✅ |
