# green_shop

Aplikasi mobile katalog produk berbasis Flutter (GetX) dengan database
lokal **SQLite (sqflite)**. Mendukung dua peran pengguna dalam satu akun:
**Pelanggan** (lihat katalog, cari, filter) dan **Admin** (kelola kategori
& produk), dengan sistem login/register sendiri.

## Fitur

- **Autentikasi** — Register, Login (dengan "Ingat saya"), Logout manual.
- **Guest Browsing** — Katalog produk bisa di-scroll tanpa login. Aksi
  lain (cari, filter kategori, buka detail produk) memicu dialog login.
- **Mode Admin** — Toggle "Anda adalah Admin?" di halaman Pengaturan
  (dengan konfirmasi), tersimpan di akun (kolom `is_admin` pada tabel
  `users`), bukan sekadar flag lokal perangkat.
- **Kelola Kategori** (Admin) — CRUD kategori. Hapus kategori yang masih
  punya produk akan ditolak dan diarahkan ke halaman Produk (sudah
  terfilter) untuk pembersihan manual terlebih dahulu.
- **Kelola Produk** (Admin) — CRUD produk lengkap dengan upload gambar
  (galeri, format JPG/JPEG/PNG/WEBP, maks 2MB), harga, stok, deskripsi,
  dan kategori.
- **Detail Produk** — Gambar, harga (format Rupiah), rating (mock,
  disimpan per produk), deskripsi, stok.

## Arsitektur

- **State management:** GetX (`GetxController`, `Obx`, `GetMaterialApp`).
- **Struktur:** 2 layer — `Controller` memanggil `DbHelper` langsung
  (tanpa layer repository terpisah).
- **Database:** `lib/app/data/providers/db_helper.dart` — satu-satunya
  sumber data, berisi skema tabel & seluruh operasi CRUD.
- **Model:** `lib/app/data/models/` — `UserModel`, `CategoryModel`,
  `ProductModel`.
- **Konvensi penamaan:** tabel & kolom database pakai **Bahasa
  Inggris** (`users`, `categories`, `products`, `category_id`, dst),
  sedangkan label UI tetap **Bahasa Indonesia**.

## Skema Database

```
users
├── id         INTEGER PK AUTOINCREMENT
├── username   TEXT NOT NULL UNIQUE
├── password   TEXT NOT NULL   (hash SHA-256)
└── is_admin   INTEGER NOT NULL DEFAULT 0

categories
├── id     INTEGER PK AUTOINCREMENT
└── name   TEXT NOT NULL

products
├── id            INTEGER PK AUTOINCREMENT
├── name          TEXT NOT NULL
├── price         REAL NOT NULL
├── stock         INTEGER NOT NULL DEFAULT 0
├── description   TEXT
├── image         TEXT   (path file lokal, bukan URL)
├── rating        REAL NOT NULL DEFAULT 0   (mock, digenerate sekali saat dibuat)
└── category_id   INTEGER NOT NULL -> FK ke categories.id
```

Database (`green_shop.db`) dan folder gambar produk (`product_images/`)
disimpan di application documents directory perangkat.

## Alur Akses

- Katalog (scroll) → bebas diakses tanpa login.
- Cari / filter kategori / buka detail produk → wajib login.
- Kelola Kategori & Kelola Produk → wajib login **dan** mode Admin aktif.
- Login dengan "Ingat saya" dicentang → sesi tetap aktif walau app
  ditutup-buka lagi, sampai user logout manual.

## Menjalankan Proyek

```bash
flutter pub get
flutter run
```

## Preferensi Kerja & Konvensi

Lihat [`CONTEXT.md`](./CONTEXT.md) untuk preferensi coding style,
konvensi proyek, dan cara meminta perubahan/update ke Claude.
