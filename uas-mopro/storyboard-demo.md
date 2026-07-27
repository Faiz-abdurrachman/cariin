# Storyboard Demo Video — Cari.In

> **Format:** Tabel Visual + Narasi — tinggal baca & ikutin
> **2 HP:** HP Admin kiri, HP Mahasiswa kanan (split screen)
> **Durasi:** ~5 menit

---

| Waktu | 🖥️ Visual (Layar) | 🎙️ Narasi (Presenter) |
|-------|-------------------|----------------------|
| **0:00** | **HP Admin:** Login Screen (indigo)<br>**HP Mhs:** Login Screen (biru) | *"Halo, perkenalkan kami dari tim Cari.In. Pada kesempatan kali ini kami akan mendemonstrasikan aplikasi Cari.In — platform Lost & Found kampus berbasis mobile untuk mahasiswa dan admin di UNU Yogyakarta."* |
| **0:15** | **HP Mhs:** Isi email `faiz@student.unu-jogja.ac.id`, password `faizfaiz` → tap Masuk → Feed muncul | |
| **0:25** | **HP Admin:** Isi email `admin@cariin.app`, password `admin123` → tap Masuk → Dashboard muncul | *"Kita mulai dengan login. Mahasiswa login menggunakan email kampus, Admin login ke dashboard dengan statistik laporan."* |
| **0:35** | **HP Mhs:** Tunjukin feed — search, filter, scroll bentar | |
| | **💡 TRANSISI: "2. CREATE LAPORAN"** | |
| **0:45** | **HP Mhs:** Tap FAB (+) → CreateReport → pilih HILANG → upload foto → isi form: Dompet Hitam Eiger, Parkiran Barat | *"Mahasiswa membuat laporan barang hilang — mengunggah foto, mengisi judul, kategori, lokasi, dan jam kejadian."* |
| **1:05** | **HP Mhs:** Tap "Kirim Laporan" → SuccessScreen → "Lihat Laporanku" → status Pending | *"Setelah disubmit, laporan masuk dengan status Pending — menunggu review Admin."* |
| **1:15** | **HP Mhs:** Kembali ke Home | |
| | **💡 TRANSISI: "3. MODERASI ADMIN"** | |
| **1:20** | **HP Admin:** Tab Pending → tap laporan baru → ReviewScreen (detail + foto) | *"Di sisi Admin, laporan yang masuk muncul di tab Pending. Admin bisa melihat detail lengkap termasuk foto."* |
| **1:40** | **HP Admin:** Tap "Setujui" → status Approved | *"Admin menyetujui laporan dengan menekan tombol Approve."* |
| **1:50** | **HP Mhs:** Pull-to-refresh → laporan muncul di feed | *"Begitu di-approve, laporan langsung tampil di feed publik mahasiswa."* |
| **2:00** | **HP Mhs:** Tap laporan → Detail → status "Aktif" | *"Status laporan berubah menjadi Aktif dan bisa dilihat oleh seluruh pengguna."* |
| | **💡 TRANSISI: "4. CHAT REALTIME"** ⭐ | |
| **2:15** | **HP Mhs:** Detail laporan → tap "Chat" → ChatRoom terbuka | *"Fitur unggulan berikutnya adalah Chat Realtime. Mahasiswa bisa memulai percakapan langsung dari halaman detail laporan."* |
| **2:25** | **HP Mhs:** Ketik *"Assalamualaikum, mau tanya soal laporan saya"* → kirim → bubble biru muncul di kanan | *"Pesan yang dikirim muncul secara instan di layar."* |
| **2:40** | **HP Admin:** Tab Chat → Inbox → tap percakapan → baca pesan mahasiswa | *"Admin mendapat notifikasi dan bisa melihat percakapan di Inbox."* |
| **2:55** | **HP Admin:** Ketik *"Waalaikumsalam, belum ada yang menyerahkan. Akan kami update."* → kirim | |
| **3:05** | **HP Mhs:** 💬 **Pesan Admin masuk otomatis!** Tunjukin bubble abu-abu di kiri — gak perlu refresh! | *"Yang menarik, pesan Admin masuk secara realtime ke perangkat Mahasiswa tanpa perlu refresh manual. Ini menggunakan WebSocket dari Supabase Realtime."* |
| **3:15** | **HP Mhs:** Ketik *"Baik terima kasih"* → kirim | *"Semua komunikasi terjadi di dalam aplikasi — nomor HP pribadi tidak perlu dipertukarkan, privasi tetap terjaga."* |
| | **💡 TRANSISI: "5. WALK-IN REPORT"** | |
| **3:30** | **HP Admin:** Tab Buat (+) → AdminCreate → isi HILANG: Kacamata Oakley, Lapangan Basket | *"Admin juga bisa membuat laporan walk-in untuk mahasiswa yang datang ke pos satpam."* |
| **3:45** | **HP Admin:** Switch ke MENEMUKAN → field "Titik Penitipan" muncul | *"Yang menarik, Admin bisa beralih antara Hilang dan Menemukan tanpa berpindah halaman — field Titipan muncul otomatis."* |
| **3:55** | **HP Admin:** Submit → langsung Approved, badge "Via Admin" | *"Laporan walk-in langsung berstatus Approved dengan badge Via Admin."* |
| | **💡 TRANSISI: "6. SELESAIKAN LAPORAN"** | |
| **4:05** | **HP Admin:** Tab Laporan → filter Aktif → pilih laporan → tap "Selesaikan" → status Resolved | *"Admin bisa menyelesaikan laporan yang sudah tertangani. Status berubah menjadi Selesai."* |
| **4:20** | **HP Admin:** Kembali ke Dashboard — stat cards berubah | |
| | **💡 TRANSISI: "7. DRAWER & LOGOUT"** | |
| **4:25** | **HP Admin:** Tap ☰ → Drawer terbuka → tunjukin: Beranda, Tentang, Keluar | *"Navigasi Admin menggunakan Drawer yang bisa dibuka dengan ikon ☰ atau gesture swipe."* |
| **4:35** | **HP Mhs:** Tab Profile → lihat data diri → scroll ke bawah → tap "Keluar" → logout | |
| **4:40** | **HP Admin:** Tap "Keluar" → konfirmasi → logout | *"Terakhir, kita logout dari kedua akun. Mahasiswa dan Admin kembali ke halaman pemilihan peran."* |
| **4:50** | **Kedua HP:** Kembali ke RoleSelection | |
| | **💡 TRANSISI: "PENUTUP"** | |
| **5:00** | **Teks overlay:** "Cari.In — Cariin barangmu di kampus." | *"Itulah demonstrasi singkat aplikasi Cari.In — platform Lost & Found kampus yang terintegrasi, aman, dan mudah digunakan. Cariin barangmu di kampus. Terima kasih."* |

---

## ⏱️ Timeline Cepet (buat referensi)

| Scene | Waktu | Durasi |
|-------|-------|--------|
| 1. Login | 0:00 - 0:35 | 35 detik |
| 2. Create Report | 0:45 - 1:15 | 30 detik |
| 3. Moderasi Admin | 1:20 - 2:00 | 40 detik |
| 4. Chat Realtime ⭐ | 2:15 - 3:15 | 60 detik |
| 5. Walk-in Report | 3:30 - 3:55 | 25 detik |
| 6. Selesaikan | 4:05 - 4:20 | 15 detik |
| 7. Drawer & Logout | 4:25 - 4:50 | 25 detik |
| Penutup | 5:00 - 5:10 | 10 detik |
| **Total** | | **~5 menit** |

## 🎬 Tips Edit

1. **Import** 2 video (Admin + Mhs) ke CapCut/InShot
2. **Sync** berdasarkan timeline di atas
3. **Split screen:** Admin kiri, Mhs kanan
4. Tambah **teks transisi** tiap ganti scene
5. **Background music** instrumental pelan
6. Export **1080p 30fps**
