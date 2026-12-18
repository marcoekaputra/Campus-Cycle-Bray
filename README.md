# CampusCycle Untirta

Platform **Circular Marketplace Pre-Loved & Rekening Bersama (Escrow)** khusus Civitas Akademika Universitas Sultan Ageng Tirtayasa (Untirta).

Dikembangkan oleh Mahasiswa Informatika Fakultas Teknik Untirta:
- **Marco Eka Putra** (`3337240067`)
- **Aqil Mahtuf Maulana** (`3337240029`)
- **Maisan Latief** (`3337240005`)

---

## Fitur Utama
- **Verifikasi Identitas Mahasiswa Untirta:** Validasi format NIM otomatis beserta pemetaan fakultas, angkatan, dan zona kampus (`Cilegon`, `Sindangsari`, `Ciwaru`, `Pakupatan`).
- **Dynamic Nego Engine:** Penawaran harga langsung antara calon pembeli dan penjual sebelum proses checkout.
- **Logistik Multi-Ekspedisi & COD Kampus:** Mendukung J&T Express, JNE Express, SiCepat, Kurir Kilat Untirta, serta COD di titik temu kampus.
- **Pembayaran Cashless & Midtrans:** Virtual Account (BCA, BRI, Mandiri), CampusWallet, dan Top-Up QRIS Dinamis via Midtrans Sandbox.
- **Rekening Bersama (Escrow) & Database Triggers:** Otomatisasi pembuatan dompet dan pencairan dana bersih ke penjual saat pesanan berstatus `completed`.
- **Faktur Digital Resmi & Sistem Komplain Return:** Cetak/unduh invoice PDF dan pengajuan return barang non-COD berjenjang.

---

## Panduan Setup Lokal

Pastikan **PHP (>= 8.2)**, **Composer**, dan **MySQL (Laragon/XAMPP/MySQL 8.0)** sudah terpasang di sistem Anda.

1. **Masuk ke direktori Laravel dan install dependensi PHP:**
   ```bash
   composer install
   ```

2. **Salin file konfigurasi `.env` dan generate application key:**
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```

3. **Konfigurasi database & key Midtrans di file `.env`:**
   Sesuaikan koneksi MySQL (`DB_DATABASE=db_campus_cycle`, `DB_USERNAME=root`, `DB_PASSWORD=`) dan isi credential Midtrans Sandbox milik Anda:
   ```env
   MIDTRANS_SERVER_KEY=your_midtrans_sandbox_server_key
   MIDTRANS_CLIENT_KEY=your_midtrans_sandbox_client_key
   MIDTRANS_IS_PRODUCTION=false
   ```

4. **Buat database MySQL lalu impor file SQL (beserta triggers):**
   Buat database `db_campus_cycle` terlebih dahulu, lalu jalankan perintah impor:
   ```bash
   mysql -u root -e "CREATE DATABASE IF NOT EXISTS db_campus_cycle;"
   mysql -u root db_campus_cycle < database/database_campuscycle.sql
   ```
   *(Tambahkan flag `-p` setelah `-u root` jika MySQL Anda menggunakan password.)*

5. **Buat symbolic link storage:**
   ```bash
   php artisan storage:link
   ```

6. **Jalankan server pengembangan lokal:**
   ```bash
   php artisan serve
   ```
   Buka browser dan akses `http://127.0.0.1:8000`.

---

## Pengujian Otomatis

Untuk menjalankan seluruh unit & feature test:
```bash
php artisan test
```
