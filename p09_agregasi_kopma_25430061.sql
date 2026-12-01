-- ============================================================================
-- Modul 9: Meringkas Data dengan Fungsi Agregat dan GROUP BY (Kasus Kopma)
-- NIM / Database: 25430061 / kopma_061
-- ============================================================================

USE kopma_061;

-- ----------------------------------------------------------------------------
-- 1. Menyiapkan Mode Ketat Pengelompokan (ONLY_FULL_GROUP_BY)
-- ----------------------------------------------------------------------------
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- Periksa jumlah data transaksi yang dimuat (Harapan: 75 nota)
SELECT COUNT(*) AS nota, 
       MIN(tgl_penjualan) AS awal, 
       MAX(tgl_penjualan) AS akhir 
FROM penjualan;

-- ----------------------------------------------------------------------------
-- 2. D.2 Total Nilai Satu Nota Tertentu
-- ----------------------------------------------------------------------------
SELECT p.no_nota_penjualan, 
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS jumlah_total
FROM penjualan p 
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
WHERE p.no_nota_penjualan = 'PJ-2609-0001'
GROUP BY p.id_penjualan, p.no_nota_penjualan;

-- ----------------------------------------------------------------------------
-- 3. D.3 Laporan Omzet Harian Minggu Pertama September dengan WITH ROLLUP (KI-01)
-- ----------------------------------------------------------------------------
SELECT DATE(p.tgl_penjualan) AS tanggal,
       COUNT(DISTINCT p.id_penjualan) AS jumlah_nota,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS omzet_harian
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
WHERE p.tgl_penjualan >= '2026-09-01' AND p.tgl_penjualan < '2026-09-08'
GROUP BY DATE(p.tgl_penjualan) WITH ROLLUP;

-- ----------------------------------------------------------------------------
-- 3b. Laporan Omzet Bulanan (KI-01)
-- ----------------------------------------------------------------------------
SELECT DATE_FORMAT(p.tgl_penjualan, '%Y-%m') AS bulan,
       COUNT(DISTINCT p.id_penjualan) AS jumlah_nota,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS omzet_bulanan
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
GROUP BY DATE_FORMAT(p.tgl_penjualan, '%Y-%m') WITH ROLLUP;

-- ----------------------------------------------------------------------------
-- 4. D.4 Menyaring Kelompok dengan HAVING
-- ----------------------------------------------------------------------------
-- Kasir yang melayani lebih dari 20 nota
SELECT pt.kode_petugas, 
       pt.nama_petugas, 
       COUNT(*) AS total_nota_dilayani
FROM penjualan p 
JOIN petugas pt ON pt.id_petugas = p.id_petugas
GROUP BY pt.id_petugas, pt.kode_petugas, pt.nama_petugas
HAVING COUNT(*) > 20;

-- Barang yang total kuantitas terjualnya kurang dari 10 unit
SELECT b.kode_barang, 
       b.nama_barang, 
       SUM(d.qty_detail_penjualan) AS total_terjual
FROM barang b
JOIN detail_penjualan d ON d.id_barang = b.id_barang
GROUP BY b.id_barang, b.kode_barang, b.nama_barang
HAVING SUM(d.qty_detail_penjualan) < 10;

-- ----------------------------------------------------------------------------
-- 5. Titik Analisis 3: Rata-rata Belanja per Nota untuk Anggota Saja
-- ----------------------------------------------------------------------------
SELECT ROUND(AVG(t.total_nota), 0) AS rata_belanja_anggota
FROM (
    SELECT p.id_penjualan, 
           SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS total_nota
    FROM penjualan p
    JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
    WHERE p.id_anggota IS NOT NULL
    GROUP BY p.id_penjualan
) AS t;

-- ----------------------------------------------------------------------------
-- 6. E. Latihan dan Modifikasi
-- ----------------------------------------------------------------------------
-- Latihan 1: Total nota dengan diskon 5% untuk anggota aktif dan kembalian > Rp4.000
SELECT p.no_nota_penjualan,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS subtotal,
       CASE WHEN a.status_anggota = 'aktif' 
            THEN ROUND(SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) * 0.95, 0)
            ELSE SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) 
       END AS total_akhir,
       p.bayar_penjualan,
       (p.bayar_penjualan - CASE WHEN a.status_anggota = 'aktif' 
            THEN ROUND(SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) * 0.95, 0)
            ELSE SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) 
       END) AS kembalian
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
LEFT JOIN anggota a ON a.id_anggota = p.id_anggota
GROUP BY p.id_penjualan, p.no_nota_penjualan, p.bayar_penjualan, a.status_anggota
HAVING kembalian > 4000;

-- Latihan 2: Omzet per kategori barang per bulan dengan WITH ROLLUP
SELECT DATE_FORMAT(p.tgl_penjualan, '%Y-%m') AS bulan,
       b.kategori_barang,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS omzet
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
JOIN barang b ON b.id_barang = d.id_barang
GROUP BY DATE_FORMAT(p.tgl_penjualan, '%Y-%m'), b.kategori_barang WITH ROLLUP;