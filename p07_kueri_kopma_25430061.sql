-- Berkas: p07_kueri_kopma_25430061.sql
-- Praktikum Modul 7: SELECT dan Fungsi Skalar (Kopma)
-- NIM: 25430061

USE kopma_061;

-- ----------------------------------------------------
-- A. PROYEKSI DAN PENYARINGAN (Langkah Percobaan D.1)
-- ----------------------------------------------------

-- KI-03: Barang di bawah stok minimum (perlu dipesan ulang)
SELECT kode_barang, nama_barang, stok_barang, stok_min_barang,
       (stok_min_barang - stok_barang) AS kurang
FROM barang
WHERE stok_barang < stok_min_barang
ORDER BY kurang DESC;

-- Penyaringan dengan IN (Kategori ATK atau minuman)
SELECT kode_barang, nama_barang, kategori_barang, harga_jual_barang
FROM barang
WHERE kategori_barang IN ('ATK', 'minuman')
ORDER BY kategori_barang ASC;

-- Penyaringan dengan BETWEEN (Rentang harga barang)
SELECT nama_barang, kategori_barang, harga_jual_barang
FROM barang
WHERE harga_jual_barang BETWEEN 4000.00 AND 7000.00
ORDER BY harga_jual_barang ASC;

-- Penyaringan dengan IS NULL (Anggota tanpa nomor HP)
SELECT no_anggota, nim_anggota, nama_anggota
FROM anggota
WHERE no_hp_anggota IS NULL;


-- ----------------------------------------------------
-- B. POLA TEKS DAN NILAI KOSONG (Langkah Percobaan D.2)
-- ----------------------------------------------------

-- Format teks string, tanggal, fungsi kondisional CASE, dan LIKE
SELECT CONCAT(nama_anggota, ' (', no_anggota, ')') AS anggota,
       DATE_FORMAT(tgl_daftar_anggota, '%d-%m-%Y') AS tgl_daftar,
       IFNULL(no_hp_anggota, '-') AS hp,
       CASE status_anggota 
           WHEN 'aktif' THEN 'Diskon 5%'
           ELSE 'Tanpa diskon' 
       END AS keterangan
FROM anggota
WHERE nama_anggota LIKE '%a%'
ORDER BY tgl_daftar_anggota DESC
LIMIT 5;


-- ----------------------------------------------------
-- C. TANGGAL DAN PERHITUNGAN PER BARIS (Langkah Percobaan D.3)
-- ----------------------------------------------------

-- Perhitungan masa keanggotaan dalam hari
SELECT no_anggota, nama_anggota, tgl_daftar_anggota,
       DATEDIFF(CURDATE(), tgl_daftar_anggota) AS umur_keanggotaan_hari
FROM anggota
ORDER BY umur_keanggotaan_hari DESC;

-- Perhitungan subtotal per baris pada detail penjualan nota pertama
SELECT id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan,
       (qty_detail_penjualan * harga_satuan_detail_penjualan) AS subtotal
FROM detail_penjualan
WHERE id_penjualan = 1;