# Script Demo — HP Admin

> **Akun:** `admin@cariin.app` / `admin123`

---

## Scene 1 — Login

```
[START RECORD]

1. Buka aplikasi Cari.In
   → Tunggu SplashScreen

2. RoleSelection — Tap "Admin"
   → LoginScreen (aksen indigo, badge "Portal Admin")

3. Isi email    : admin@cariin.app
   Isi password : admin123

4. Tap "Masuk"
   → Dashboard muncul

5. Tunjukin Dashboard:
   - Stat cards: Pending / Aktif / Selesai / Total
   - Tab filter: Pending — Aktif — Selesai

[PAUSE]
```

---

## Scene 2 — Approve Laporan

```
6. Tab "Pending"
   → List laporan pending

7. Tap laporan → AdminReviewScreen
   → Detail + foto laporan

8. Tap "Setujui" (Approve)
   → Laporan jadi Approved

[PAUSE — HP Mahasiswa akan pull-to-refresh & lihat]
```

---

## Scene 3 — Balas Chat

```
9. Tab Chat/Pesan (ke-4 dari kiri)
   → InboxScreen — percakapan baru

10. Tap percakapan
    → ChatRoom — liat pesan mahasiswa

11. Ketik:
    "Waalaikumsalam. Untuk saat ini belum ada yang menyerahkan. Akan kami update."

12. Tap kirim (➤)
    → Pesan terkirim

[PAUSE — HP Mahasiswa bakal nerima realtime]
```

---

## Scene 4 — Walk-in Report

```
13. Tab "Buat" (+ di tengah)
    → AdminCreateReportScreen

14. Isi:
    - Jenis        : HILANG
    - Nama Pelapor : "Rizky Hidayat"
    - NIM          : "241111030"
    - Fakultas     : "FTI"
    - Judul        : "Kacamata Hitam Oakley"
    - Kategori     : Aksesoris
    - Lokasi       : "Lapangan Basket"
    - Deskripsi    : "Kacamata hitam merk Oakley"

15. Switch ke "MENEMUKAN"
    → Field "Titik Penitipan" muncul
    → Tunjukin gak pindah halaman

16. Switch balik ke "HILANG"
    → Titipan hilang

17. Submit
    → Langsung approved, badge "Via Admin"

[PAUSE]
```

---

## Scene 5 — Selesaikan Laporan

```
18. Tab "Laporan" (tab ke-2)
    → Semua laporan

19. Filter "Aktif"
    → Pilih laporan → tap

20. Tap "Selesaikan"
    → Status jadi "Selesai"

21. Kembali ke Dashboard
    → Stat cards berubah

[PAUSE]
```

---

## Scene 6 — Drawer & Logout

```
22. Tap ☰ (pojok kiri atas)
    → Drawer terbuka dari kiri

23. Tunjukin isi Drawer:
    - Beranda
    - Tentang Cari.In
    - Keluar

24. Tap "Tentang Cari.In"
    → Info app (versi, package, stack)

25. Kembali → tap ☰ lagi
    → Drawer masih bisa dibuka

26. Tap "Keluar"
    → Konfirmasi → logout
    → Balik ke RoleSelection

[END RECORD]
```
