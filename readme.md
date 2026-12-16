# DBT Usage Guide

Panduan langkah demi langkah untuk menjalankan DBT pada project Brazilian E-Commerce menggunakan Docker Compose dan PostgreSQL.

## Tools yang Digunakan

- Docker Desktop
- PostgreSQL
- dbt Core
- Visual Studio Code
- Git

## 1. Cloning Repository

Clone repository project dari GitHub menggunakan perintah berikut:

```bash
git clone https://github.com/Muhrannn/dbt-Brazilian-E-Commerce.git
```

Masuk ke direktori project:

```bash
cd dbt-Brazilian-E-Commerce
```

Pastikan seluruh file project sudah berhasil diunduh dan struktur folder tersedia.

## 2. Menjalankan Docker

Pastikan Docker Desktop sudah berjalan sebelum menjalankan perintah Docker Compose.

Jalankan container PostgreSQL menggunakan perintah:

```bash
docker compose up -d postgres
```

Periksa status container:

```bash
docker compose ps
```

Pastikan container PostgreSQL berada dalam kondisi `running` atau `healthy`.

## 3. Menyiapkan Database dan Raw Data

Sebelum menjalankan DBT, pastikan database PostgreSQL sudah tersedia dan data mentah dari dataset Brazilian E-Commerce sudah dimuat ke dalam schema `raw`.

Data yang digunakan meliputi tabel customers, geolocation, order_items, order_payments, order_reviews, orders, products, dan sellers.

Pastikan nama tabel dan kolom sesuai dengan konfigurasi source DBT pada project.

## 4. Memeriksa Koneksi DBT

Jalankan perintah berikut untuk memeriksa konfigurasi DBT dan koneksi ke PostgreSQL:

```bash
docker compose --profile dbt run --rm --no-deps dbt debug
```

Jika koneksi berhasil, DBT akan menampilkan hasil pemeriksaan dengan status `All checks passed`.

## 5. Memeriksa Konfigurasi Project

Sebelum menjalankan model, lakukan pemeriksaan konfigurasi project menggunakan perintah:

```bash
docker compose --profile dbt run --rm --no-deps dbt parse
```

Perintah ini digunakan untuk memeriksa struktur project, konfigurasi model, source, dan file YAML.

Pastikan proses parsing berhasil tanpa error.

## 6. Menjalankan DBT Seed

Project ini menggunakan DBT Seed untuk memuat data referensi kategori produk dari file CSV.

Jalankan perintah:

```bash
docker compose --profile dbt run --rm --no-deps dbt seed
```

DBT akan membaca file CSV pada folder `seeds` dan memuatnya ke dalam database sesuai konfigurasi project.

## 7. Menjalankan Model DBT

Setelah seed berhasil dimuat, jalankan seluruh model DBT menggunakan perintah:

```bash
docker compose --profile dbt run --rm --no-deps dbt run
```

DBT akan menjalankan model secara berurutan berdasarkan dependency yang telah didefinisikan menggunakan `source()` dan `ref()`.

Model yang dijalankan mencakup beberapa tahapan:

- **Staging:** Membersihkan dan menyesuaikan struktur data dari raw source.
- **Intermediate:** Menggabungkan dan mengolah data dari beberapa staging model.
- **Mart:** Menghasilkan tabel fact dan dimension yang siap digunakan untuk analisis.

## 8. Menjalankan Data Quality Tests

Untuk memastikan kualitas data pada setiap model, jalankan:

```bash
docker compose --profile dbt run --rm --no-deps dbt test
```

DBT akan menjalankan pengujian yang telah didefinisikan pada file YAML dan folder `tests`.

Pengujian mencakup beberapa jenis validasi, seperti:

- `not_null` untuk memastikan kolom tidak memiliki nilai NULL.
- `unique` untuk memastikan nilai pada kolom bersifat unik.
- `relationships` untuk memeriksa hubungan antar-model.
- `accepted_values` untuk memastikan nilai sesuai dengan daftar yang ditentukan.
- Singular test untuk menjalankan validasi menggunakan query SQL khusus.

Pastikan seluruh pengujian berhasil atau tidak terdapat error yang belum ditangani.

## 9. Menjalankan DBT Build

Untuk menjalankan keseluruhan proses build, gunakan perintah:

```bash
docker compose --profile dbt run --rm --no-deps dbt build
```

Perintah `dbt build` menjalankan proses seed, model, dan test sesuai dependency project.

Gunakan perintah ini untuk memastikan keseluruhan pipeline DBT dapat dijalankan dengan baik.

## 10. Generate DBT Documentation

Setelah model dan pengujian berhasil dijalankan, generate dokumentasi DBT menggunakan:

```bash
docker compose --profile dbt run --rm --no-deps dbt docs generate
```

Perintah ini akan menghasilkan dokumentasi berdasarkan deskripsi model, kolom, konfigurasi, dan hasil metadata project.

## 11. Menjalankan DBT Documentation

Jalankan service dokumentasi DBT menggunakan Docker Compose:

```bash
docker compose --profile docs up -d --no-deps dbt-docs
```

Setelah container berjalan, buka dokumentasi melalui browser:

```text
http://localhost:8082
```

Pada halaman DBT Docs, pengguna dapat melihat dokumentasi setiap model, deskripsi kolom, informasi pengujian, serta hubungan antar-model melalui **Lineage Graph**.

Jika terdapat perubahan pada model atau dokumentasi, jalankan kembali `dbt docs generate` agar dokumentasi diperbarui.