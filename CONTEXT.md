# CONTEXT.md — Preferensi Kerja untuk Proyek green_shop

Dokumen ini berisi preferensi & konvensi khusus proyek **green_shop**
(project Flutter baru, terpisah dari `mygudang`).

## Cara Pengiriman Update

- **Kirim hanya file yang berubah**, bukan zip proyek penuh, kecuali
  memang diminta zip lengkap (misal setup awal / clone baru). Ini
  preferensi umum berlaku di semua proyek, bukan hanya green_shop.
- Sebutkan file mana saja yang diubah + ringkasan perubahannya.

## Gaya & Struktur Kode (khusus green_shop — beda dari mygudang!)

- **Bahasa penamaan database:** green_shop pakai **Bahasa Inggris** penuh
  untuk nama tabel/kolom (`users`, `categories`, `products`, `name`,
  `price`, `category_id`, dst) — **bukan** Bahasa Indonesia seperti di
  `mygudang`. Ini keputusan sadar khusus project ini, jangan disamakan
  otomatis dengan proyek lain.
- **Label UI** tetap Bahasa Indonesia meski nama field-nya Inggris
  (mis. kolom `price` ditampilkan sebagai "Harga" dengan format Rupiah).
- **State management:** GetX, pola modular per-fitur di
  `lib/app/modules/<nama_modul>/` (`bindings/`, `controllers/`, `views/`).
- **Layering: 2 layer saja** — `Controller` → `DbHelper` langsung.
  **Tidak ada layer Repository terpisah.** Jangan tambahkan folder
  `repositories/` kalau tidak diminta eksplisit.
- **Database:** Full SQLite lokal (sqflite), tidak ada backend
  server/API. Semua logika data terpusat di
  `lib/app/data/providers/db_helper.dart`.
- **Auth:** Role admin nempel ke akun (kolom `is_admin` di tabel
  `users`), bukan flag lokal per-device. Toggle admin di halaman
  Pengaturan cukup konfirmasi Ya/Tidak tanpa PIN tambahan (tugas kuliah,
  bukan produksi). "Ingat saya" artinya sesi tetap aktif sampai logout
  manual, bukan re-login tiap buka app.
- **Password:** Selalu di-hash (SHA-256 via package `crypto`), tidak
  pernah disimpan plain text.
- **Gambar produk:** Lewat `image_picker`, validasi ekstensi
  (jpg/jpeg/png/webp) & ukuran maks 2MB, lalu **disalin ke folder
  permanen** (application documents directory) — jangan simpan path
  cache/temp langsung karena bisa hilang sewaktu-waktu.
- **Hapus kategori:** Jangan pakai `ON DELETE CASCADE` yang otomatis
  menghapus produk terkait. Selalu cek jumlah produk dulu
  (`countProductsByCategory`), tampilkan konfirmasi, dan arahkan admin
  ke halaman Produk (terfilter) untuk pembersihan manual jika kategori
  masih terisi.
- **Rating produk:** Mock, disimpan sebagai kolom (`rating`) supaya
  konsisten tiap dibuka — bukan angka acak yang di-generate ulang tiap
  render. Digenerate sekali saat produk dibuat, dipertahankan saat update.
- **Controller lintas-halaman wajib permanent.** `AuthController`,
  `CategoryController`, `ProductController` di-`Get.put(..., permanent:
  true)` di `main.dart`, **bukan** `lazyPut` dengan `fenix: true`.
  Alasan: controller ini disimpan sebagai field `final` di controller
  lain (mis. `HomeController` menyimpan `productController` sekali saat
  dibuat). Kalau didaftarkan lewat `fenix: true`, GetX bisa dispose
  instance lama saat halaman yang memakainya (`GetView`) ditutup, lalu
  membuat instance baru saat dibutuhkan lagi — sementara controller lain
  masih memegang referensi ke instance LAMA yang sudah disposed
  (termasuk `TextEditingController` di dalamnya) → crash "used after
  being disposed". Kalau nanti nambah controller baru yang dipakai
  lintas modul/disimpan sebagai field di controller lain, jadikan
  permanent juga, jangan pakai fenix.

## Hal yang Perlu Dihindari

- Jangan tambahkan dependency HTTP/API/backend server.
- Jangan tambahkan layer Repository tanpa diminta eksplisit.
- Jangan simpan password plain text.
- Jangan hapus kategori yang masih punya produk tanpa konfirmasi &
  pengecekan lebih dulu.
- Jangan simpan gambar produk di path cache/temp picker langsung.

## Riwayat Keputusan Penting

- **Migrasi mygudang (hybrid SQLite+MySQL) → full SQLite** menjadi
  referensi awal, tapi green_shop dibangun sebagai **proyek Flutter baru
  dari nol**, bukan lanjutan/fork dari mygudang — jadi konvensi
  penamaan & sebagian struktur sengaja berbeda (lihat di atas).
