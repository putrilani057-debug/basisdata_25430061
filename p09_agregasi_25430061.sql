-- ============================================================================
-- Modul 9: Agregasi dan GROUP BY - Proyek Toko Skincare
-- NIM / Database: 25430061 / skincare_061
-- ============================================================================

USE skincare_061;

-- Aktifkan mode ketat pengelompokan sesuai standar Modul 9
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- ----------------------------------------------------------------------------
-- 1. Laporan KI-01: Ringkasan Omzet dan Jumlah Transaksi Harian + Total (ROLLUP)
-- Tujuan: Mengetahui jumlah nota penjualan dan total omzet harian toko skincare
-- ----------------------------------------------------------------------------
SELECT DATE(p.tgl_penjualan) AS tanggal_transaksi,
       COUNT(DISTINCT p.id_penjualan) AS total_nota,
       SUM(d.qty_detail_penjualan) AS total_item_terjual,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS total_omzet_harian
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
GROUP BY DATE(p.tgl_penjualan) WITH ROLLUP;

-- ----------------------------------------------------------------------------
-- 2. Laporan KI-02: Ringkasan Penjualan per Kategori Produk Skincare
-- Tujuan: Mengetahui kontribusi omzet dari setiap kategori (misal: Serum, Toner, Cream)
-- ----------------------------------------------------------------------------
SELECT b.kategori_barang AS kategori_skincare,
       COUNT(DISTINCT b.id_barang) AS variasi_produk,
       SUM(d.qty_detail_penjualan) AS total_terjual,
       ROUND(AVG(d.harga_satuan_detail_penjualan), 0) AS rata_rata_harga,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS omzet_kategori
FROM barang b
JOIN detail_penjualan d ON d.id_barang = b.id_barang
GROUP BY b.kategori_barang
ORDER BY omzet_kategori DESC;

-- ----------------------------------------------------------------------------
-- 3. Laporan KI-03: Produk Skincare Terlaris dengan Penyaringan HAVING
-- Tujuan: Menyaring produk skincare yang kuantitas terjualnya >= 5 unit
-- ----------------------------------------------------------------------------
SELECT b.kode_barang,
       b.nama_barang,
       b.kategori_barang,
       b.stok_barang AS sisa_stok_toko,
       SUM(d.qty_detail_penjualan) AS total_terjual
FROM barang b
JOIN detail_penjualan d ON d.id_barang = b.id_barang
GROUP BY b.id_barang, b.kode_barang, b.nama_barang, b.kategori_barang, b.stok_barang
HAVING SUM(d.qty_detail_penjualan) >= 5
ORDER BY total_terjual DESC;

-- ----------------------------------------------------------------------------
-- 4. Laporan KI-04: Analisis Pelanggan Member dengan Belanja Terbesar
-- Tujuan: Mengetahui member toko skincare yang paling aktif berbelanja
-- ----------------------------------------------------------------------------
SELECT a.no_anggota AS id_member,
       a.nama_anggota AS nama_pelanggan,
       COUNT(DISTINCT p.id_penjualan) AS jumlah_transaksi,
       SUM(d.qty_detail_penjualan) AS total_produk_dibeli,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS total_belanja
FROM anggota a
JOIN penjualan p ON p.id_anggota = a.id_anggota
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
WHERE a.status_anggota = 'aktif'
GROUP BY a.id_anggota, a.no_anggota, a.nama_anggota
ORDER BY total_belanja DESC
LIMIT 5;

-- ----------------------------------------------------------------------------
-- 5. Laporan KI-05: Kinerja Pelayanan Kasir / Admin Toko Skincare
-- Tujuan: Mengetahui berapa banyak transaksi dan total omzet yang dicatat kasir
-- ----------------------------------------------------------------------------
SELECT pt.kode_petugas,
       pt.nama_petugas,
       COUNT(DISTINCT p.id_penjualan) AS nota_dilayani,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS total_omzet_kasir
FROM petugas pt
JOIN penjualan p ON p.id_petugas = pt.id_petugas
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
GROUP BY pt.id_petugas, pt.kode_petugas, pt.nama_petugas
ORDER BY total_omzet_kasir DESC;