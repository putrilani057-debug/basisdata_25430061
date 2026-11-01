-- Berkas: p07_kueri_25430061.sql
-- Tugas Mandiri / Milestone Proyek 7: Kueri Satu Tabel Toko Skincare (toko_061)
-- NIM: 25430061

USE toko_061;

-- ====================================================
-- 10 KUERI SATU TABEL PENDUKUNG KEBUTUHAN INFORMASI PROYEK
-- ====================================================

-- Kueri 1 (KI-03): Produk dengan stok di bawah minimum
-- Pertanyaan: Produk skincare apa saja yang stoknya menipis dan perlu segera dipesan?
-- Hasil yang diharapkan: Daftar produk dengan stok_produk < stok_minimum diurutkan dari kekurangan terbesar.
SELECT kode_barcode, nama_produk, merek_produk, stok_produk, stok_minimum,
       (stok_minimum - stok_produk) AS kekurangan_stok
FROM produk
WHERE stok_produk < stok_minimum
ORDER BY kekurangan_stok DESC;

-- Kueri 2 (KI-05): Filter kategori produk dengan IN
-- Pertanyaan: Produk apa saja yang dikategorikan sebagai Skincare atau Bodycare?
-- Hasil yang diharapkan: Baris produk yang kategorinya ada di dalam daftar IN.
SELECT kode_barcode, nama_produk, kategori_produk, harga_jual
FROM produk
WHERE kategori_produk IN ('Skincare', 'Bodycare')
ORDER BY harga_jual ASC;

-- Kueri 3 (KI-06): Rentang harga produk dengan BETWEEN
-- Pertanyaan: Produk apa saja yang memiliki harga jual antara Rp50.000 dan Rp150.000?
-- Hasil yang diharapkan: Produk dengan harga jual di dalam rentang tersebut.
SELECT nama_produk, merek_produk, harga_jual
FROM produk
WHERE harga_jual BETWEEN 50000.00 AND 150000.00
ORDER BY harga_jual DESC;

-- Kueri 4 (KI-07): Pencarian pola nama produk dengan LIKE
-- Pertanyaan: Produk apa saja yang memiliki kata 'Essence' pada nama produknya?
-- Hasil yang diharapkan: Daftar produk yang mengandung string 'Essence'.
SELECT kode_barcode, nama_produk, merek_produk, harga_jual, stok_produk
FROM produk
WHERE nama_produk LIKE '%Essence%'
ORDER BY nama_produk ASC;

-- Kueri 5 (KI-08): Pelanggan tanpa nomor HP dengan IS NULL
-- Pertanyaan: Siapa saja pelanggan yang data nomor teleponnya belum diisi (NULL)?
-- Hasil yang diharapkan: Daftar pelanggan dengan kolom no_hp_pelanggan bernilai kosong.
SELECT id_pelanggan, nama_pelanggan, alamat_pelanggan
FROM pelanggan
WHERE no_hp_pelanggan IS NULL;

-- Kueri 6 (KI-09): Klasifikasi status stok produk menggunakan CASE
-- Pertanyaan: Bagaimana status ketersediaan masing-masing produk di gudang toko?
-- Hasil yang diharapkan: Kolom tambahan status ('Stok Menipis', 'Stok Aman', 'Stok Melimpah').
SELECT nama_produk, stok_produk,
       CASE 
           WHEN stok_produk <= stok_minimum THEN 'Stok Menipis (Segera Restock)'
           WHEN stok_produk BETWEEN stok_minimum + 1 AND 50 THEN 'Stok Aman'
           ELSE 'Stok Melimpah'
       END AS status_ketersediaan
FROM produk;

-- Kueri 7 (KI-10): Format teks string katalog resmi dengan UPPER dan CONCAT
-- Pertanyaan: Bagaimana format penamaan katalog produk jika digabungkan dalam huruf kapital?
-- Hasil yang diharapkan: Gabungan merek dan nama produk dalam bentuk huruf kapital.
SELECT CONCAT(UPPER(merek_produk), ' - ', UPPER(nama_produk)) AS katalog_resmi,
       FORMAT(harga_jual, 0) AS harga_format_idr,
       stok_produk
FROM produk;

-- Kueri 8 (KI-11): Penyaringan transaksi berdasarkan tanggal tertentu (Fungsi Tanggal)
-- Pertanyaan: Transaksi penjualan mana saja yang tercatat pada hari ini atau tanggal tertentu?
-- Hasil yang diharapkan: Daftar nota penjualan pada tanggal spesifik.
SELECT no_nota, tgl_penjualan, jenis_pembayaran
FROM penjualan
WHERE DATE(tgl_penjualan) = '2026-10-01'
ORDER BY tgl_penjualan ASC;

-- Kueri 9 (KI-12): Produk termahal dengan ORDER BY dan LIMIT
-- Pertanyaan: Apa 3 produk skincare dengan harga jual tertinggi di toko?
-- Hasil yang diharapkan: Tiga baris produk berharga paling mahal.
SELECT nama_produk, merek_produk, harga_jual
FROM produk
ORDER BY harga_jual DESC
LIMIT 3;

-- Kueri 10 (KI-13): Daftar pegawai kasir toko
-- Pertanyaan: Siapa saja pegawai yang bertugas dengan peran sebagai kasir?
-- Hasil yang diharapkan: Daftar pegawai yang memiliki peran 'kasir'.
SELECT kode_pegawai, nama_pegawai, peran_pegawai
FROM pegawai
WHERE peran_pegawai = 'kasir';