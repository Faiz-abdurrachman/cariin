# Script Demo — HP Mahasiswa

> **Akun:** `faiz@student.unu-jogja.ac.id` / `faizfaiz`

---

## Scene 1 — Login

| Waktu | 🖥️ Visual | 👆 Aksi | 🎙️ Narasi |
|-------|-----------|---------|-----------|
| 0:00 | SplashScreen logo Cari.In | Buka aplikasi | *"Kita mulai demo. Pertama mahasiswa login dulu."* |
| 0:05 | RoleSelection — 2 kartu | Tap **"Mahasiswa"** | |
| 0:10 | LoginScreen — aksen biru, badge Mahasiswa | Isi email: `faiz@student.unu-jogja.ac.id` | |
| 0:15 | Field password | Isi password: `faizfaiz` | |
| 0:20 | Tombol "Masuk" | Tap **"Masuk"** | *"Login menggunakan email kampus @student.unu-jogja.ac.id."* |
| 0:25 | **Feed HomeScreen** — kartu laporan (Dompet Hitam, Kunci Motor dll) | [PAUSE] scroll bentar | *"Setelah login masuk ke feed — laporan yang sudah disetujui tampil di sini."* |

---

## Scene 2 — Create Laporan

| Waktu | 🖥️ Visual | 👆 Aksi | 🎙️ Narasi |
|-------|-----------|---------|-----------|
| 0:45 | FAB (+) di tengah tab bar | Tap **FAB (+)** | *"Mahasiswa membuat laporan baru dengan menekan tombol + di tengah."* |
| 0:50 | **CreateReportScreen** — form | Pilih **HILANG** (oranye) | *"Pilih jenis laporan — Hilang atau Ditemukan."* |
| 0:55 | Tombol upload foto | Tap kamera → galeri → pilih foto | *"Unggah foto barang."* |
| 1:00 | Form: Judul, Kategori, Lokasi, Deskripsi, Jam | Isi: Dompet Hitam Eiger, Dompet/Tas, Parkiran Barat, "Dompet hitam Eiger berisi KTP", 14:30 | *"Isi detail laporan — judul, kategori, lokasi, deskripsi, dan jam kejadian."* |
| 1:15 | Tombol "Kirim Laporan" | Tap **"Kirim Laporan"** | *"Setelah diisi, submit laporan."* |
| 1:20 | **SuccessScreen** — centang hijau | [PAUSE] | *"Laporan berhasil dikirim dengan status Pending."* |
| 1:25 | Tap "Lihat Laporanku" | **MyPostsScreen** — status "Menunggu Review" | *"Laporan masuk ke Laporanku — menunggu review Admin."* |

---

## Scene 3 — Laporan Di-approve

| Waktu | 🖥️ Visual | 👆 Aksi | 🎙️ Narasi |
|-------|-----------|---------|-----------|
| 1:50 | Feed HomeScreen | **Pull-to-refresh** (tarik ke bawah) | *"Setelah Admin menyetujui, laporan muncul di feed."* |
| 1:55 | Laporan baru muncul — status **Aktif** | Tap laporan | *"Laporan sekarang berstatus Aktif dan bisa dilihat semua pengguna."* |
| 2:00 | **DetailReportScreen** — foto, status, lokasi | [PAUSE] tunjukin | *"Detail lengkap — foto, lokasi, deskripsi, informasi pelapor."* |

---

## Scene 4 — Chat ⭐

| Waktu | 🖥️ Visual | 👆 Aksi | 🎙️ Narasi |
|-------|-----------|---------|-----------|
| 2:15 | Detail — tombol "Chat" | Tap **"Chat"** | *"Fitur unggulan — Chat Realtime. Bisa langsung chat dari detail laporan."* |
| 2:20 | **ChatRoomScreen** — layar kosong | [Tunjukin] | |
| 2:25 | Input text | Ketik: *"Assalamualaikum, mau tanya soal laporan saya. Ada info baru?"* | *"Mahasiswa kirim pesan ke Admin."* |
| 2:30 | Tap kirim (➤) | **Bubble biru muncul di KANAN** | *"Pesan langsung muncul."* |
| 2:40 | | Tunggu Admin balas | *"Admin akan membalas dari HP satunya."* |
| 2:55 | 💬 **Bubble abu-abu masuk di KIRI** — otomatis! | **TUNJUKIN — realtime!** | *"Pesan Admin masuk secara realtime tanpa refresh! Ini pakai WebSocket dari Supabase."* |
| 3:05 | Input text | Ketik: *"Baik terima kasih"* → kirim | *"Nomor HP tidak perlu dipertukarkan — privasi terjaga."* |

---

## Scene 5 — Notifikasi & Inbox

| Waktu | 🖥️ Visual | 👆 Aksi | 🎙️ Narasi |
|-------|-----------|---------|-----------|
| 4:00 | Home — Bell 🔔 pojok kanan | Tap **Bell 🔔** | *"Notifikasi masuk untuk setiap perubahan status dan pesan baru."* |
| 4:05 | **NotificationsScreen** — list notif (Pesan Baru, Laporan Disetujui) | [Tunjukin] | |
| 4:10 | Kembali → Tab **"Pesan"** | **InboxScreen** — percakapan muncul | *"Tab Pesan menampilkan daftar percakapan dengan cuplikan pesan terakhir."* |

---

## Scene 6 — Logout

| Waktu | 🖥️ Visual | 👆 Aksi | 🎙️ Narasi |
|-------|-----------|---------|-----------|
| 4:25 | Tab **Profile** (paling kanan) | Tap Profile | *"Terakhir, logout dari aplikasi."* |
| 4:30 | **ProfileScreen** — nama, NIM, fakultas | [Tunjukin] | |
| 4:35 | Scroll ke bawah → "Keluar" (merah) | Tap **"Keluar"** | |
| 4:40 | Alert konfirmasi | Tap **"Keluar"** | |
| 4:45 | **Kembali ke RoleSelection** | ✅ SELESAI | |
