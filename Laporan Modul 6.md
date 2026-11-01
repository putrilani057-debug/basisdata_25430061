# Laporan Praktikum Basis Data - Pertemuan 6
**Nama:** Putri Meilani
**NIM:** 25430061  
**Kelas:** C
**Tanggal:** 1 November 2026  

## 1. Tujuan Praktikum
Menambah, mengubah, dan menghapus data menggunakan perintah DML (`INSERT`, `UPDATE`, `DELETE`), menerapkan pengubahan data yang aman dengan mode `sql_safe_updates`, serta menyusun skenario pengujian positif dan negatif pada basis data `kopma_061` dan proyek `toko_061`.

## 2. Ringkasan Dasar Teori
Data Manipulation Language (DML) digunakan untuk mengelola isi data di dalam basis data. Urutan pengisian data harus memperhatikan dependensi Foreign Key (tabel induk diisi terlebih dahulu sebelum tabel anak). Penggunaan mode `sql_safe_updates = 1` mencegah terjadinya insiden terhapus atau terubahnya seluruh baris data akibat lupa menyertakan klausa `WHERE`. Pengujian basis data wajib mencakup uji positif (memastikan data yang benar diterima) dan uji negatif (memastikan aturan constraint menolak data yang salah dengan kode error yang tepat).

## 3. Hasil Langkah Percobaan
- Eksekusi skrip `p06_data_kopma_25430061.sql` berjalan sukses pada basis data `kopma_061`.
- Eksekusi pengujian mode aman `sql_safe_updates` berhasil memunculkan `ERROR 1175` saat `UPDATE` tanpa klausa `WHERE` kolom kunci dilakukan.

## 4. Jawaban Titik Analisis
1. **Titik Analisis 1:** Penggunaan `INSERT INTO ... SELECT` mengambil harga terkini langsung dari tabel `barang`, mencegah kesalahan pengetikan manual. Ketika harga barang naik minggu depan, harga pada nota lama `PJ-2609-0142` tidak akan berubah karena harganya sudah tersimpan pada kolom `harga_satuan_detail_penjualan` saat transaksi dicatat (memenuhi AB-04).
2. **Titik Analisis 2:** Menghapus nota akan menghapus detailnya secara otomatis karena relasi menggunakan `ON DELETE CASCADE`. Sedangkan menghapus petugas ditolak (`ERROR 1451`) untuk menjaga integritas sejarah transaksi. Jika petugas berhenti bekerja, status akun dikunci atau perannya dicabut tanpa menghapus baris data petugas tersebut.
3. **Titik Analisis 3:** Pengujian penjualan dengan `qty` melebihi stok yang ada akan menghasilkan status GAGAL jika hanya mengandalkan `CHECK` constraint per baris. Hal ini karena `CHECK (stok_barang >= 0)` hanya memeriksa nilai setelah dikurangi, tetapi tidak membandingkan transaksi antar-tabel secara dinamis saat `INSERT`. Aturan ini memerlukan kendali transaksi (Modul 14).

## 5. Hasil Latihan dan Modifikasi
Pengarsipan anggota nonaktif dilakukan menggunakan perintah `CREATE TABLE anggota_arsip LIKE anggota;` dilanjutkan `INSERT INTO anggota_arsip SELECT ...` dan penghapusan dari tabel utama bagi anggota yang tidak memiliki riwayat transaksi penjualan.

## 6. Tugas Mandiri: Milestone Proyek 6
- Membuat berkas data sampel `p06_data_25430061.sql` yang berisi data produk skincare, pegawai, pelanggan, serta 80 baris transaksi detail penjualan ($10 \times P, P = 8$).
- Menyusun berkas `p06_uji_25430061.md` berisi 10 skenario pengujian (5 uji positif dan 5 uji negatif).

## 7. Pembahasan dan Kendala
- **Kendala:** `ERROR 1175` saat melakukan pengujian pengubahan data.
- **Penyelesaian:** Kendala ini merupakan bagian dari pengujian mode aman. Untuk melakukan `UPDATE` yang sah, klausa `WHERE` wajib menyertakan kolom kunci (misalnya `id_produk > 0`).

## 8. Kesimpulan
Operasi DML berhasil diterapkan untuk memanipulasi data sampel. Seluruh constraint (`CHECK`, `FOREIGN KEY`, `UNIQUE`) serta mode aman server MariaDB mampu menjaga integritas data dengan menolak masukan yang menyalahi aturan bisnis.

## 9. Pernyataan Penggunaan AI
Menggunakan AI sebagai asisten pembimbing untuk memeriksa sintaks SQL, menghitung parameter $P$, serta merancang kerangka berkas pengujian DML.

## 10. Bukti Git
- Tautan Repositori: `https://github.com/[username]/basisdata-25430061`
- Hash Commit: `p06: data dan uji toko_061 serta kopma_061`

## Checklist
- [x] Berkas `p06_data_25430061.sql` & `p06_data_kopma_25430061.sql` di-commit
- [x] Berkas `p06_uji_25430061.md` & `p06_uji_kopma_25430061.md` di-commit
- [x] Laporan `laporan/p06_laporan_25430061.md` di-commit dan di-push