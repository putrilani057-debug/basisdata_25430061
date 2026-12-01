-- =====================================================================
-- Nama      : Praktikum Basis Data Modul 10 (JOIN Operations)
-- Proyek    : Toko Skincare (skincare_061)
-- NIM       : 25430061
-- =====================================================================

USE skincare_061;

-- Pastikan mode ketat aktif
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- ---------------------------------------------------------------------
-- 1. INNER JOIN Dua Tabel: Menampilkan Penjualan dan Petugas Kasir
-- ---------------------------------------------------------------------
SELECT p.no_nota_penjualan, p.tgl_penjualan, pt.nama_petugas, p.bayar_penjualan
FROM penjualan p
JOIN petugas pt ON pt.id_petugas = p.id_petugas;

-- ---------------------------------------------------------------------
-- 2. INNER JOIN Tiga Tabel: Laporan Produk Terlaris (KI-02)
-- ---------------------------------------------------------------------
SELECT b.kode_barang, b.nama_barang, SUM(d.qty_detail_penjualan) AS total_terjual
FROM detail_penjualan d
JOIN barang b ON b.id_barang = d.id_barang
JOIN penjualan p ON p.id_penjualan = d.id_penjualan
GROUP BY b.id_barang, b.kode_barang, b.nama_barang
ORDER BY total_terjual DESC;

-- ---------------------------------------------------------------------
-- 3. INNER JOIN Lintas Tabel: Analisis Anggota dengan Belanja Terbesar (KI-04)
-- ---------------------------------------------------------------------
SELECT a.no_anggota, a.nama_anggota, 
       COUNT(DISTINCT p.id_penjualan) AS jumlah_nota, 
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS total_belanja
FROM anggota a
JOIN penjualan p ON p.id_anggota = a.id_anggota
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
GROUP BY a.id_anggota, a.no_anggota, a.nama_anggota
ORDER BY total_belanja DESC;

-- ---------------------------------------------------------------------
-- 4. LEFT JOIN: Mencari Produk yang Belum Pernah Terjual Sama Sekali
-- ---------------------------------------------------------------------
SELECT b.kode_barang, b.nama_barang
FROM barang b
LEFT JOIN detail_penjualan d ON d.id_barang = b.id_barang
GROUP BY b.id_barang, b.kode_barang, b.nama_barang
HAVING COUNT(d.id_barang) = 0;