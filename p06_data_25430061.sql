-- Berkas: p06_data_25430061.sql
-- Proyek: Toko Daring Skincare (toko_061)
-- NIM: 25430061

USE toko_061;

-- 1. Mengisi Data Master Produk (minimal 5 baris)
INSERT INTO produk (kode_barcode, nama_produk, merek_produk, kategori_produk, harga_jual, stok_produk, stok_minimum) VALUES
('8991001000011', 'Glow Serum Niacinamide', 'BeautyGlow', 'Skincare', 120000.00, 50, 10),
('8991001000022', 'Gentle Cleansing Foam', 'PureSkin', 'Skincare', 85000.00, 40, 10),
('8991001000033', 'Hydrating Toner Rose', 'BeautyGlow', 'Skincare', 95000.00, 30, 5),
('8991001000044', 'Sunscreen SPF 50 PA++++', 'SunShield', 'Skincare', 110000.00, 60, 15),
('8991001000055', 'Moisturizer Ceramide Cream', 'PureSkin', 'Skincare', 135000.00, 25, 5);

-- 2. Mengisi Data Master Pegawai (minimal 5 baris)
INSERT INTO pegawai (kode_pegawai, nama_pegawai, peran_pegawai) VALUES
('P01', 'Anisa Rahma', 'kasir'),
('P02', 'Budi Santoso', 'kasir'),
('P03', 'Citra Dewi', 'gudang'),
('P04', 'Deni Pratama', 'admin'),
('P05', 'Eka Wijaya', 'admin');

-- 3. Mengisi Data Master Pelanggan (minimal 5 baris)
INSERT INTO pelanggan (nama_pelanggan, no_hp_pelanggan, alamat_pelanggan) VALUES
('Siti Nurhaliza', '081234567890', 'Jl. Merdeka No. 10'),
('Rina Rose', '082198765432', 'Jl. Mawar No. 5'),
('Dewi Persik', '085712344321', 'Jl. Melati No. 12'),
('Dian Sastro', '081311223344', 'Jl. Anggrek No. 8'),
('Ayu Tingting', '089655443322', 'Jl. Dahlia No. 3');

-- 4. Mengisi Data Kepala Penjualan (Tersebar pada 4 tanggal berbeda)
INSERT INTO penjualan (no_nota, tgl_penjualan, id_pegawai, id_pelanggan, jenis_pembayaran) VALUES
-- Tanggal 1: 2026-10-01
('NOTA-061-001', '2026-10-01 09:15:00', 1, 1, 'Tunai'),
('NOTA-061-002', '2026-10-01 10:30:00', 2, 2, 'QRIS'),
('NOTA-061-003', '2026-10-01 14:00:00', 1, NULL, 'Tunai'),
('NOTA-061-004', '2026-10-01 16:45:00', 2, 3, 'Transfer'),
('NOTA-061-005', '2026-10-01 19:20:00', 1, 4, 'QRIS'),

-- Tanggal 2: 2026-10-10
('NOTA-061-006', '2026-10-10 08:30:00', 2, 5, 'Tunai'),
('NOTA-061-007', '2026-10-10 11:00:00', 1, 1, 'Transfer'),
('NOTA-061-008', '2026-10-10 13:15:00', 2, NULL, 'Tunai'),
('NOTA-061-009', '2026-10-10 15:30:00', 1, 2, 'QRIS'),
('NOTA-061-010', '2026-10-10 18:00:00', 2, 3, 'Transfer'),

-- Tanggal 3: 2026-10-20
('NOTA-061-011', '2026-10-20 10:00:00', 1, 4, 'Tunai'),
('NOTA-061-012', '2026-10-20 12:45:00', 2, 5, 'QRIS'),
('NOTA-061-013', '2026-10-20 14:30:00', 1, 1, 'Transfer'),
('NOTA-061-014', '2026-10-20 17:10:00', 2, NULL, 'Tunai'),
('NOTA-061-015', '2026-10-20 20:00:00', 1, 2, 'QRIS'),

-- Tanggal 4: 2026-10-25
('NOTA-061-016', '2026-10-25 09:40:00', 2, 3, 'Transfer'),
('NOTA-061-017', '2026-10-25 11:20:00', 1, 4, 'Tunai'),
('NOTA-061-018', '2026-10-25 15:00:00', 2, 5, 'QRIS'),
('NOTA-061-019', '2026-10-25 16:30:00', 1, NULL, 'Tunai'),
('NOTA-061-020', '2026-10-25 19:15:00', 2, 1, 'Transfer');

-- 5. Mengisi Detail Penjualan (Total 80 baris data transaksi = 20 nota x 4 item)
INSERT INTO detail_penjualan (id_penjualan, id_produk, qty_detail_penjualan, harga_satuan_detail_penjualan) VALUES
-- NOTA 1 s.d 5
(1, 1, 2, 120000.00), (1, 2, 1, 85000.00), (1, 3, 1, 95000.00), (1, 4, 1, 110000.00),
(2, 2, 1, 85000.00), (2, 4, 2, 110000.00), (2, 5, 1, 135000.00), (2, 1, 1, 120000.00),
(3, 3, 3, 95000.00), (3, 1, 1, 120000.00), (3, 5, 1, 135000.00), (3, 2, 2, 85000.00),
(4, 4, 1, 110000.00), (4, 5, 2, 135000.00), (4, 1, 1, 120000.00), (4, 3, 1, 95000.00),
(5, 1, 2, 120000.00), (5, 3, 2, 95000.00), (5, 2, 1, 85000.00), (5, 4, 1, 110000.00),

-- NOTA 6 s.d 10
(6, 2, 2, 85000.00), (6, 3, 1, 95000.00), (6, 4, 1, 110000.00), (6, 5, 1, 135000.00),
(7, 1, 1, 120000.00), (7, 4, 3, 110000.00), (7, 2, 1, 85000.00), (7, 3, 1, 95000.00),
(8, 3, 2, 95000.00), (8, 5, 1, 135000.00), (8, 1, 1, 120000.00), (8, 4, 2, 110000.00),
(9, 4, 2, 110000.00), (9, 1, 1, 120000.00), (9, 3, 1, 95000.00), (9, 2, 1, 85000.00),
(10, 5, 1, 135000.00), (10, 2, 2, 85000.00), (10, 4, 1, 110000.00), (10, 1, 1, 120000.00),

-- NOTA 11 s.d 15
(11, 1, 1, 120000.00), (11, 2, 1, 85000.00), (11, 3, 2, 95000.00), (11, 5, 1, 135000.00),
(12, 2, 3, 85000.00), (12, 4, 1, 110000.00), (12, 1, 1, 120000.00), (12, 3, 1, 95000.00),
(13, 3, 1, 95000.00), (13, 5, 2, 135000.00), (13, 2, 1, 85000.00), (13, 4, 1, 110000.00),
(14, 4, 2, 110000.00), (14, 1, 1, 120000.00), (14, 3, 1, 95000.00), (14, 5, 1, 135000.00),
(15, 5, 1, 135000.00), (15, 3, 2, 95000.00), (15, 1, 1, 120000.00), (15, 2, 1, 85000.00),

-- NOTA 16 s.d 20
(16, 1, 2, 120000.00), (16, 4, 1, 110000.00), (16, 2, 1, 85000.00), (16, 3, 1, 95000.00),
(17, 2, 1, 85000.00), (17, 5, 1, 135000.00), (17, 3, 2, 95000.00), (17, 1, 1, 120000.00),
(18, 3, 1, 95000.00), (18, 1, 2, 120000.00), (18, 4, 1, 110000.00), (18, 2, 1, 85000.00),
(19, 4, 3, 110000.00), (19, 2, 1, 85000.00), (19, 5, 1, 135000.00), (19, 3, 1, 95000.00),
(20, 5, 1, 135000.00), (20, 3, 1, 95000.00), (20, 1, 1, 120000.00), (20, 4, 2, 110000.00);