-- =====================================================================
-- Nama      : Praktikum Basis Data Modul 10 (JOIN Operations)
-- Studi Kasus: Koperasi Mahasiswa Sejahtera (kopma_061)
-- NIM       : 25430061
-- =====================================================================

USE kopma_061;

-- Pastikan mode ketat aktif
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- ---------------------------------------------------------------------
-- 1. INNER JOIN Dua Tabel: Petugas dan Penjualan
-- ---------------------------------------------------------------------
SELECT pt.kode_petugas, pt.nama_petugas, p.no_nota_penjualan, p.tgl_penjualan
FROM petugas pt
JOIN penjualan p ON p.id_petugas = pt.id_petugas;

-- ---------------------------------------------------------------------
-- 2. INNER JOIN Tiga Tabel: Barang Terlaris (KI-02)
-- ---------------------------------------------------------------------
SELECT b.kode_barang, b.nama_barang, SUM(d.qty_detail_penjualan) AS terjual
FROM detail_penjualan d
JOIN barang b ON b.id_barang = d.id_barang
JOIN penjualan p ON p.id_penjualan = d.id_penjualan
GROUP BY b.id_barang, b.kode_barang, b.nama_barang
ORDER BY terjual DESC;

-- ---------------------------------------------------------------------
-- 3. INNER JOIN Tiga Tabel: Anggota dengan Belanja Terbesar (KI-04)
-- ---------------------------------------------------------------------
SELECT a.no_anggota, a.nama_anggota, 
       COUNT(DISTINCT p.id_penjualan) AS nota, 
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS belanja
FROM anggota a
JOIN penjualan p ON p.id_anggota = a.id_anggota
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
GROUP BY a.id_anggota, a.no_anggota, a.nama_anggota
ORDER BY belanja DESC;

-- ---------------------------------------------------------------------
-- 4. LEFT JOIN: Mencari Barang yang Belum Pernah Terjual
-- ---------------------------------------------------------------------
SELECT b.kode_barang, b.nama_barang, COUNT(d.id_barang) AS baris_terjual
FROM barang b
LEFT JOIN detail_penjualan d ON d.id_barang = b.id_barang
GROUP BY b.id_barang, b.kode_barang, b.nama_barang
HAVING COUNT(d.id_barang) = 0;