# Panduan Setup Aplikasi Manajemen Produk

## Aplikasi CRUD Product dengan React + Vite + PHP + MySQL

### Fitur yang Sudah Diperbaiki:
1. ✅ Membersihkan kode yang tidak terpakai di App.jsx
2. ✅ Menambahkan file backend API (api.php)
3. ✅ Menambahkan styling CSS profesional
4. ✅ Konfigurasi Vite proxy untuk API
5. ✅ Format harga dalam Rupiah
6. ✅ UI/UX yang lebih menarik dengan gradient dan animasi

---

## Cara Menjalankan Aplikasi:

### 1. Setup Database MySQL
Jalankan file `public/database.sql` di MySQL:

```bash
# Masuk ke MySQL
mysql -u root -p

# Atau jalankan file SQL langsung
mysql -u root -p < public/database.sql
```

Atau buka phpMyAdmin dan import file `public/database.sql`

### 2. Setup Backend PHP
Pastikan PHP sudah terinstall. Jalankan server PHP di folder `public`:

```bash
cd public
php -S localhost:8080
```

Server PHP akan berjalan di: http://localhost:8080

### 3. Setup Frontend React
Buka terminal baru, jalankan development server Vite:

```bash
npm run dev
```

Aplikasi React akan berjalan di: http://localhost:5173

---

## Struktur File:

```
praktik-13/
├── public/
│   ├── api.php           # Backend REST API
│   └── database.sql      # Script database
├── src/
│   ├── App.jsx           # Komponen utama
│   ├── ProductApp.jsx    # Komponen manajemen produk
│   ├── ProductApp.css    # Styling
│   └── main.jsx
├── package.json
└── vite.config.js        # Konfigurasi Vite + Proxy
```

---

## Konfigurasi Database (api.php):

```php
$host = 'localhost';
$dbname = 'product_db';
$username = 'root';
$password = '';
```

Sesuaikan kredensial database jika berbeda.

---

## Fitur Aplikasi:

### ✨ CRUD Operations:
- **CREATE**: Tambah produk baru
- **READ**: Lihat daftar semua produk
- **UPDATE**: Edit produk yang sudah ada
- **DELETE**: Hapus produk

### 🎨 UI Features:
- Gradient background ungu
- Card design modern
- Button dengan animasi hover
- Tabel responsif
- Format harga Rupiah
- Error handling yang jelas
- Form validation

---

## Testing API Langsung:

### GET - Ambil semua produk:
```bash
curl http://localhost:8080/api.php
```

### POST - Tambah produk:
```bash
curl -X POST http://localhost:8080/api.php \
  -H "Content-Type: application/json" \
  -d '{"name":"Test Product","price":100000}'
```

### PUT - Update produk (ID=1):
```bash
curl -X PUT "http://localhost:8080/api.php?id=1" \
  -H "Content-Type: application/json" \
  -d '{"name":"Updated Product","price":200000}'
```

### DELETE - Hapus produk (ID=1):
```bash
curl -X DELETE "http://localhost:8080/api.php?id=1"
```

---

## Troubleshooting:

### Jika API tidak bisa diakses:
1. Pastikan server PHP berjalan di port 8080
2. Cek CORS di api.php sudah diaktifkan
3. Cek kredensial database benar

### Jika database error:
1. Pastikan MySQL berjalan
2. Cek database `product_db` sudah dibuat
3. Cek tabel `products` sudah ada

### Jika frontend error:
1. Jalankan `npm install` terlebih dahulu
2. Pastikan React dan Vite dependencies terinstall
3. Restart dev server

---

## Teknologi yang Digunakan:

- **Frontend**: React 19 + Vite
- **Backend**: PHP 8+ dengan PDO
- **Database**: MySQL
- **Styling**: Custom CSS dengan gradient
- **API**: RESTful API dengan JSON

---

Selamat mencoba! 🚀
