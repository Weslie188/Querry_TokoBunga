# Toko Bunga Nikita - SQL Database Project 🌸

Repository ini berisi sekumpulan query SQL yang digunakan untuk membangun dan mengelola sistem basis data relasional untuk sebuah toko bunga bernama **Toko Bunga**. Skrip ini (`Query_Simple_TokoBunga.sql`) mendemonstrasikan pemahaman komprehensif tentang perancangan *database*, manipulasi tabel, hingga penulisan query tingkat lanjut.

## 🗂️ Struktur Basis Data (Tabel)
Basis data `Bunga_Nikita` terdiri dari 4 tabel utama yang saling berelasi:
1. **`karyawan`** (sebelumnya `pegawai`): Menyimpan data staf toko (ID, nama, alamat, kontak, pendidikan).
2. **`pelanggan`**: Menyimpan data pelanggan (ID, nama, tanggal lahir, kontak).
3. **`bunga`**: Menyimpan katalog produk bunga (Kode, nama bunga, harga).
4. **`pesanan`**: Tabel transaksional yang menghubungkan pelanggan, bunga yang dibeli, dan karyawan yang melayani.

## 🚀 Fitur & Teknik SQL yang Digunakan
Skrip ini mencakup berbagai operasi SQL, mulai dari tingkat dasar hingga menengah-lanjut:

* **DDL (Data Definition Language):** * Pembuatan tabel (`CREATE TABLE`) beserta penentuan `PRIMARY KEY`.
  * Modifikasi skema tabel (`ALTER TABLE`) seperti menambah/menghapus kolom, merubah tipe data, mengubah nama tabel (`RENAME`), dan mendefinisikan `FOREIGN KEY` (dengan *update/delete cascade*).
* **DML (Data Manipulation Language):**
  * Memasukkan *dummy data* secara massal (`INSERT INTO`).
  * Memperbarui data transaksi spesifik (`UPDATE`).
* **DQL (Data Query Language) & Analisis:**
  * **Fungsi Agregasi:** Penggunaan `SUM`, `COUNT`, `MAX`, `MIN` untuk menghitung metrik penjualan dan data entitas.
  * **Pengelompokan (Grouping):** Penggunaan klausa `GROUP BY` dan `HAVING` untuk menyaring hasil agregasi (contoh: mencari pelanggan dengan total pesanan tertentu).
  * **Relasi Antar Tabel (JOIN):** Menggabungkan 2 hingga 4 tabel sekaligus (Pesanan, Pelanggan, Karyawan, Bunga) untuk mendapatkan laporan transaksi yang utuh.
  * **Manipulasi String & Tanggal:** Penggunaan `CONCAT`, `SUBSTR`, `MONTH()`, `YEAR()`, dan pembentukan format tanggal (`DATE_FORMAT`).
  * **Pencarian Pola (Pattern Matching):** Penggunaan klausa `LIKE` dan Regular Expressions (`REGEXP`) untuk mencari pola teks tertentu pada nama entitas.

## 🛠️ Cara Penggunaan
1. Pastikan Anda memiliki sistem manajemen basis data SQL (seperti MySQL atau MariaDB) yang sudah terinstal (misalnya melalui XAMPP, DBeaver, atau MySQL Workbench).
2. Buat file baru atau *query tab* di *client* SQL Anda.
3. Salin dan tempel (atau *import*) seluruh isi dari `Query_Simple_TokoBunga.sql`.
4. Jalankan (*execute*) *script* dari atas ke bawah untuk menginisialisasi database `Bunga_Nikita`, membuat tabel, memasukkan data, dan melihat hasil query analisisnya.
