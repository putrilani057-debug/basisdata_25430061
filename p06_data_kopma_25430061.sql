-- Berkas: p06_data_kopma_25430061.sql
-- Basis Data Praktik Kopma (kopma_061)

USE kopma_061;

-- 1. Mengisi Data Induk Petugas
INSERT INTO petugas (kode_petugas, nama_petugas, peran_petugas) VALUES
('K01', 'Dimas', 'kasir'),
('K02', 'Sari', 'kasir'),
('K03', 'Rina', 'kasir'),
('G01', 'Joko', 'gudang'),
('P01', 'Ketua Kopma', 'ketua');

-- 2. Mengisi Data Induk Barang
INSERT INTO barang (kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang, stok_min_barang) VALUES
('ATK-001', 'Pulpen Gel 0.5', 'ATK', 4000.00, 120, 20),
('ATK-002', 'Buku Tulis 58', 'ATK', 6500.00, 80, 20),
('MNM-001', 'Air Mineral 600', 'minuman', 4000.00, 48, 24),
('MKN-001', 'Roti Cokelat', 'makanan', 5000.00, 6, 10);

-- 3. Mengisi Data Induk Anggota
INSERT INTO anggota (no_anggota, nim_anggota, nama_anggota, prodi_anggota, no_hp_anggota, status_anggota, tgl_daftar_anggota) VALUES
('A-0457', '2543006101', 'Budi Santoso', 'Ilmu Komputer', '081234567891', 'aktif', '2026-01-10'),
('A-0458', '2543006102', 'Siti Rahma', 'Sistem Informasi', '081234567892', 'aktif', '2026-01-15'),
('A-0459', '2543006103', 'Ahmad Dani', 'Teknik Informatika', NULL, 'nonaktif', '2024-05-20');

-- 4. Mengisi Data Induk Pemasok
INSERT INTO pemasok (nama_pemasok, telepon_pemasok, alamat_pemasok) VALUES
('CV Sumber ATK', '0215551234', 'Jl. Industri No. 45 Jakarta'),
('UD Segar Makmur', '0215555678', 'Jl. Raya Bogor No. 12');

-- 5. Mencatat Nota Penjualan Contoh
INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan)
VALUES ('PJ-2609-0142', '2026-09-24 10:15:00', 3, 1, 30000.00);

INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT 1, id_barang, 3, harga_jual_barang FROM barang WHERE kode_barang = 'ATK-001';