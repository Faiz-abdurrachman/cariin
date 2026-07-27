# Script Rekam Demo Video — Cari.In

> **2 HP:** HP1 = **Admin** (`admin@cariin.app`), HP2 = **Mahasiswa** (`faiz@student.unu-jogja.ac.id`)
> **Durasi target:** 4-5 menit
> **Edit:** Split screen (Admin kiri, Mahasiswa kanan) — CapCut/InShot

---

## 🎙️ NASKAH NARASI (Yang Diucapkan Presenter)

> **Petunjuk:** Baca naskah ini sambil demo berjalan. Sesuaikan ritme dengan gerakan di layar.

### Pembukaan (0:00 - 0:15)

> *"Halo, perkenalkan kami dari tim Cari.In. Pada kesempatan kali ini, kami akan mendemonstrasikan aplikasi Cari.In — sebuah platform Lost & Found kampus berbasis mobile yang dikembangkan untuk mahasiswa dan admin di lingkungan UNU Yogyakarta."*

### Scene 1 — Login (0:15 - 0:45)

> *"Tampilan pertama yang muncul adalah SplashScreen dengan logo Cari.In, kemudian pengguna diminta memilih peran — apakah sebagai Mahasiswa atau Admin."*
>
> *"Di sini kita login sebagai Mahasiswa menggunakan email kampus @student.unu-jogja.ac.id. Setelah login, pengguna langsung masuk ke halaman utama berupa feed laporan yang sudah disetujui."*
>
> *"Sementara itu di perangkat kedua, Admin login dengan akun khusus yang memiliki akses ke Dashboard dan fitur moderasi."*

### Scene 2 — Mahasiswa: Create Report (0:45 - 1:30)

> *"Sekarang kita akan mendemonstrasikan pembuatan laporan. Mahasiswa menekan tombol FAB di tengah tab bar, kemudian memilih tipe laporan — apakah barang Hilang atau Ditemukan."*
>
> *"Pengguna dapat mengunggah foto dari galeri atau kamera, mengisi judul, kategori, lokasi, deskripsi, dan jam kejadian. Formulirnya sudah dilengkapi validasi sehingga data yang masuk terstruktur dengan baik."*
>
> *"Setelah submit, muncul SuccessScreen dan laporan masuk ke halaman Laporanku dengan status Pending — menunggu review dari Admin."*

### Scene 3 — Admin: Moderasi (1:30 - 2:15)

> *"Di sisi Admin, laporan yang masuk muncul di tab Pending pada Dashboard. Admin dapat melihat detail lengkap laporan termasuk foto yang diunggah."*
>
> *"Admin memutuskan untuk menyetujui laporan tersebut dengan menekan tombol Approve. Begitu di-approve, secara otomatis laporan tampil di feed publik dan mahasiswa pemilik laporan mendapat notifikasi."*
>
> *"Mahasiswa kemudian melakukan pull-to-refresh dan melihat laporannya sudah muncul di feed dengan status Aktif."*

### Scene 4 — Chat Realtime (2:15 - 3:15) ⭐

> *"Fitur unggulan berikutnya adalah Chat Realtime. Mahasiswa bisa memulai percakapan dari halaman detail laporan dengan menekan tombol Chat."*
>
> *"Mahasiswa mengirim pesan — *'Assalamualaikum, mau tanya soal laporan saya'* — dan pesan tersebut langsung muncul di layar."*
>
> *"Di sisi Admin, notifikasi masuk dan Admin dapat membalas langsung dari aplikasi. Yang menarik, pesan Admin masuk secara realtime ke perangkat Mahasiswa tanpa perlu refresh manual. Ini dimungkinkan berkat teknologi WebSocket dari Supabase Realtime."*
>
> *"Semua komunikasi terjadi di dalam aplikasi, sehingga nomor HP pribadi tidak perlu dipertukarkan — privasi pengguna tetap terjaga."*

### Scene 5 — Admin: Walk-in Report (3:15 - 3:50)

> *"Admin juga memiliki fitur Walk-in Report untuk membuat laporan atas nama mahasiswa yang datang langsung ke pos satpam."*
>
> *"Yang menarik, Admin bisa beralih antara tipe Hilang dan Menemukan tanpa berpindah halaman — field Titipan muncul otomatis saat memilih Menemukan."*
>
> *"Laporan Walk-in langsung berstatus Approved dan diberi badge 'Via Admin' sebagai penanda."*

### Scene 6 — Selesaikan Laporan + Drawer (3:50 - 4:30)

> *"Admin juga bisa menyelesaikan laporan yang sudah tertangani melalui tombol Selesaikan, yang mengubah status menjadi Resolved."*
>
> *"Navigasi Admin menggunakan Drawer yang bisa dibuka dengan menekan ikon ☰ di pojok kiri atau dengan gesture swipe dari tepi layar. Di dalam Drawer terdapat menu Beranda, Tentang Cari.In, dan Keluar."*

### Scene 7 — Notifikasi, Inbox & Logout (4:30 - 5:00)

> *"Mahasiswa mendapat notifikasi in-app untuk setiap perubahan status laporan dan pesan baru. Semua notifikasi bisa dilihat di NotificationsScreen."*
>
> *"Tab Pesan menampilkan daftar percakapan aktif beserta cuplikan pesan terakhir."*
>
> *"Terakhir, pengguna bisa logout melalui halaman Profil dengan menekan tombol Keluar, yang akan mengembalikan ke halaman pemilihan peran."*

### Penutup (5:00 - 5:15)

> *"Itulah demonstrasi singkat aplikasi Cari.In — platform Lost & Found kampus yang terintegrasi, aman, dan mudah digunakan. Cariin barangmu di kampus. Terima kasih."*

---

---

## 📱 SCRIPT HP MAHASISWA

```
╔══════════════════════════════════════════════════╗
║            SCRIPT REKAM — HP MAHASISWA           ║
║              faiz@student.unu-jogja.ac.id        ║
╚══════════════════════════════════════════════════╝

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 1 — LOGIN
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[START RECORD]

1. Buka aplikasi Cari.In
   → Tunggu SplashScreen, animasi fade-in
   
2. RoleSelection — Tap "Mahasiswa"
   → Masuk halaman Login (aksen biru, badge Mahasiswa)

3. Isi email     : faiz@student.unu-jogja.ac.id
   Isi password  : faizfaiz

4. Tap "Masuk"
   → Feed HomeScreen muncul

5. [PAUSE] — Tunjukin feed sebentar
   → Liat data dummy: Dompet Hitam, Kunci Motor, dll

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 2 — CREATE LAPORAN
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

6. Tap FAB (+) — tombol tengah
   → Modal CreateReport terbuka

7. Pilih: HILANG
   → Aksen berubah oranye

8. Upload foto — tap icon kamera
   → Pilih dari galeri (siapin foto dummy)
   → Foto tampil

9. Isi form:
   - Judul         : "Dompet Hitam Eiger"
   - Kategori      : Dompet/Tas
   - Lokasi        : "Parkiran Barat"
   - Deskripsi     : "Dompet hitam merk Eiger berisi KTP dan KTM"
   - Jam Kejadian  : "14:30"

10. Tap "Kirim Laporan"
    → SuccessScreen muncul

11. Tap "Lihat Laporanku"
    → MyPosts — laporan baru status "Menunggu Review" (pending)

12. [PAUSE sejenak]
    → Kembali ke Home

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 3 — LAPORAN DIAPPROVE (TUNGGU ADMIN)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

13. [TUNGGU ADMIN APPROVE]
    → Biarin HP-nya di feed

14. Begitu admin approve:
    Pull-to-refresh (tarik feed ke bawah)
    → Laporan baru muncul di feed

15. Tap laporan yang baru diapprove
    → Detail — status "Aktif"
    
16. Liat badge "Via Admin" di walk-in report (kalo ada)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 4 — KIRIM CHAT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

17. Dari detail laporan → tap "Chat"

18. ChatRoom terbuka
    → Tunjukin layar kosong (belum ada pesan)

19. Ketik:
    "Assalamualaikum, mau tanya soal laporan saya. Ada info baru?"
    
20. Tap kirim (➤)
    → Bubble muncul di KANAN (biru)

21. [TUNGGU ADMIN BALAS]

22. Begitu admin balas:
    → Bubble baru masuk di KIRI (abu-abu)
    → INI REALTIME — tunjukin gak perlu refresh!

23. Ketik balasan:
    "Baik terima kasih"

24. [PAUSE]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 5 — NOTIFIKASI & INBOX
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

25. Tap icon Bell 🔔 (pojok kanan atas Home)
    → NotificationsScreen
    → Liat notif: "Pesan Baru" + "Laporan Disetujui"

26. Kembali — Tab "Pesan" (Chat)
    → InboxScreen — percakapan muncul
    → Liat "Re: Dompet Hitam"

27. [PAUSE]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 6 — LOGOUT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

28. Tab Profile (paling kanan)
    → Data profil: nama, NIM, fakultas

29. Scroll ke bawah
    → Tap "Keluar" (tombol merah)

30. Konfirmasi "Keluar" → Yes
    → Balik ke RoleSelection

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[END RECORD — HP MAHASISWA SELESAI]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## 📱 SCRIPT HP ADMIN

```
╔══════════════════════════════════════════════════╗
║            SCRIPT REKAM — HP ADMIN               ║
║              admin@cariin.app                    ║
╚══════════════════════════════════════════════════╝

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 1 — LOGIN
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[START RECORD]

1. Buka aplikasi Cari.In
   → Tunggu SplashScreen

2. RoleSelection — Tap "Admin"
   → Masuk halaman Login (aksen indigo, badge "Portal Admin")

3. Isi email     : admin@cariin.app
   Isi password  : admin123

4. Tap "Masuk"
   → Dashboard admin muncul

5. [PAUSE] — Tunjukin Dashboard
   → Stat cards: Pending / Aktif / Selesai / Total
   → Tab filter: Pending — Aktif — Selesai

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 2 — APPROVE LAPORAN
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

6. Tab "Pending"
   → List laporan pending (ada laporan baru dari mahasiswa)

7. Tap laporan pending
   → AdminReviewScreen — detail + foto

8. Liat detail laporan, foto
   
9. Tap "Setujui" (Approve)
   → Laporan jadi approved

10. [PAUSE sejenak]
    → HP mahasiswa akan pull-to-refresh & liat laporannya muncul

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 3 — BALAS CHAT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

11. Tab Chat/Pesan (ke-4 dari kiri)
    → InboxScreen — liat percakapan baru

12. Tap percakapan
    → ChatRoom — liat pesan dari mahasiswa

13. Ketik balasan:
    "Waalaikumsalam. Untuk saat ini belum ada yang menyerahkan. Akan kami update."

14. Tap kirim (➤)

15. [PAUSE sejenak]
    → HP mahasiswa bakal nerima pesan realtime

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 4 — WALK-IN REPORT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

16. Tab "Buat" (+ di tengah)
    → AdminCreateReportScreen

17. Isi:
    - Jenis         : HILANG (oranye)
    - Nama Pelapor  : "Rizky Hidayat"
    - NIM           : "241111030"
    - Fakultas      : "FTI"
    - Judul         : "Kacamata Hitam Oakley"
    - Kategori      : Aksesoris
    - Lokasi        : "Lapangan Basket"
    - Deskripsi     : "Kacamata hitam merk Oakley"

18. Switch ke "MENEMUKAN"
    → Tunjukin gak pindah halaman
    → Field "Titik Penitipan" muncul

19. Isi Titipan: "Satpam Lobby"

20. Switch balik ke HILANG
    → Titipan hilang (karena bukan Found)

21. Submit
    → Langsung approved — badge "Via Admin"

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 5 — SELESAIKAN LAPORAN
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

22. Tab "Laporan" (tab ke-2)
    → Semua laporan — filter status

23. Filter "Aktif"
    → Pilih laporan → tap

24. Tap "Selesaikan"
    → Status jadi "Selesai" (resolved)

25. Kembali ke Dashboard
    → Stat cards berubah

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SCENE 6 — DRAWER & LOGOUT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

26. Tap ☰ (pojok kiri atas)
    → Drawer terbuka dari kiri

27. Tunjukin isi Drawer:
    - Beranda
    - Tentang Cari.In
    - Keluar

28. Tap "Tentang Cari.In"
    → Info app: Versi 1.0.0, package, stack

29. Kembali — tap ☰ lagi
    → Drawer masih bisa dibuka

30. Tap "Keluar"
    → Konfirmasi → logout
    → Balik ke RoleSelection

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[END RECORD — HP ADMIN SELESAI]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## ⏱️ TIMELINE SINKRONISASI (buat edit video split screen)

| Waktu | HP Admin | HP Mahasiswa |
|-------|----------|--------------|
| 0:00 | Login → Dashboard | Login → Feed |
| 0:30 | (nunggu) | Create Laporan → pending |
| 1:10 | Approve laporan | Pull-to-refresh → liat approved |
| 1:50 | Chat: balas pesan | Chat: kirim pesan |
| 2:40 | Walk-in report | (diam) |
| 3:20 | Selesaikan laporan | (diam) |
| 3:50 | Drawer + Logout | Notifikasi + Inbox |
| 4:20 | (diam) | Profile + Logout |
| 4:40 | **END** | **END** |

---

## 🎬 URUTAN EDIT CAPCUT / InShot

1. Import 2 video (Admin + Mahasiswa)
2. Sync timeline berdasarkan waktu di atas
3. Split screen: Admin di kiri, Mahasiswa di kanan
4. Tambah **teks transisi** tiap scene: "1. Auth & Login", "2. Create Report", dll
5. Tambah **background music** instrumental pelan
6. Export 1080p
