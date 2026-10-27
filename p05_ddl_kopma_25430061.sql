-- ============================================================
-- DDL Proyek: Toko Kosmetik GlowUp Beauty (NIM: 25430061)
-- ============================================================

USE toko_061;

DROP TABLE IF EXISTS detail_pembelian;
DROP TABLE IF EXISTS pembelian;
DROP TABLE IF EXISTS detail_penjualan;
DROP TABLE IF EXISTS penjualan;
DROP TABLE IF EXISTS detail_batch;
DROP TABLE IF EXISTS produk;
DROP TABLE IF EXISTS distributor;
DROP TABLE IF EXISTS pegawai;
DROP TABLE IF EXISTS pelanggan;

CREATE TABLE pelanggan (
    id_pelanggan INT NOT NULL AUTO_INCREMENT,
    no_member CHAR(8) NOT NULL,
    nama_pelanggan VARCHAR(100) NOT NULL,
    no_hp_pelanggan VARCHAR(15) NULL,
    tgl_lahir DATE NULL,
    poin_member INT NOT NULL DEFAULT 0,
    tgl_daftar DATE NOT NULL,
    PRIMARY KEY (id_pelanggan),
    CONSTRAINT uq_pelanggan_member UNIQUE (no_member)
) ENGINE=InnoDB;

CREATE TABLE pegawai (
    id_pegawai SMALLINT NOT NULL AUTO_INCREMENT,
    kode_pegawai CHAR(4) NOT NULL,
    nama_pegawai VARCHAR(100) NOT NULL,
    peran_pegawai ENUM('kasir', 'gudang', 'admin') NOT NULL,
    PRIMARY KEY (id_pegawai),
    CONSTRAINT uq_pegawai_kode UNIQUE (kode_pegawai)
) ENGINE=InnoDB;

CREATE TABLE produk (
    id_produk INT NOT NULL AUTO_INCREMENT,
    kode_barcode VARCHAR(15) NOT NULL,
    nama_produk VARCHAR(100) NOT NULL,
    merek_produk VARCHAR(50) NOT NULL,
    kategori_produk ENUM('Skincare', 'Makeup', 'Bodycare') NOT NULL,
    harga_jual DECIMAL(12,2) NOT NULL,
    stok_produk INT NOT NULL DEFAULT 0,
    stok_minimum INT NOT NULL DEFAULT 5,
    PRIMARY KEY (id_produk),
    CONSTRAINT uq_produk_barcode UNIQUE (kode_barcode),
    CONSTRAINT ck_produk_stok CHECK (stok_produk >= 0),
    CONSTRAINT ck_produk_harga CHECK (harga_jual >= 0)
) ENGINE=InnoDB;

CREATE TABLE detail_batch (
    id_batch INT NOT NULL AUTO_INCREMENT,
    id_produk INT NOT NULL,
    no_lot VARCHAR(20) NOT NULL,
    tgl_kadaluarsa DATE NOT NULL,
    stok_batch INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id_batch),
    CONSTRAINT fk_batch_produk FOREIGN KEY (id_produk) REFERENCES produk (id_produk),
    CONSTRAINT ck_batch_stok CHECK (stok_batch >= 0)
) ENGINE=InnoDB;

CREATE TABLE distributor (
    id_distributor INT NOT NULL AUTO_INCREMENT,
    nama_distributor VARCHAR(100) NOT NULL,
    telepon_distributor VARCHAR(15) NULL,
    alamat_distributor VARCHAR(200) NULL,
    PRIMARY KEY (id_distributor)
) ENGINE=InnoDB;

CREATE TABLE penjualan (
    id_penjualan INT NOT NULL AUTO_INCREMENT,
    no_nota VARCHAR(15) NOT NULL,
    tgl_penjualan DATETIME NOT NULL,
    id_pegawai SMALLINT NOT NULL,
    id_pelanggan INT NULL,
    jenis_pembayaran ENUM('Tunai', 'QRIS', 'Transfer') NOT NULL,
    PRIMARY KEY (id_penjualan),
    CONSTRAINT uq_penjualan_nota UNIQUE (no_nota),
    CONSTRAINT fk_penjualan_pegawai FOREIGN KEY (id_pegawai) REFERENCES pegawai (id_pegawai),
    CONSTRAINT fk_penjualan_pelanggan FOREIGN KEY (id_pelanggan) REFERENCES pelanggan (id_pelanggan)
) ENGINE=InnoDB;

CREATE TABLE detail_penjualan (
    id_penjualan INT NOT NULL,
    id_produk INT NOT NULL,
    qty_jual SMALLINT NOT NULL,
    harga_satuan DECIMAL(12,2) NOT NULL,
    diskon_item DECIMAL(12,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (id_penjualan, id_produk),
    CONSTRAINT fk_dpenjualan_penjualan FOREIGN KEY (id_penjualan) REFERENCES penjualan (id_penjualan) ON DELETE CASCADE,
    CONSTRAINT fk_dpenjualan_produk FOREIGN KEY (id_produk) REFERENCES produk (id_produk),
    -- Constraint CHECK berdasarkan Parameter P (P+2 = 10 item per baris detail)
    CONSTRAINT ck_dpenjualan_qty CHECK (qty_jual > 0 AND qty_jual <= 10)
) ENGINE=InnoDB;

CREATE TABLE pembelian (
    id_pembelian INT NOT NULL AUTO_INCREMENT,
    no_faktur VARCHAR(20) NOT NULL,
    tgl_pembelian DATE NOT NULL,
    id_distributor INT NOT NULL,
    status_pembelian ENUM('dipesan', 'diterima') NOT NULL DEFAULT 'dipesan',
    PRIMARY KEY (id_pembelian),
    CONSTRAINT fk_pembelian_distributor FOREIGN KEY (id_distributor) REFERENCES distributor (id_distributor)
) ENGINE=InnoDB;

CREATE TABLE detail_pembelian (
    id_pembelian INT NOT NULL,
    id_produk INT NOT NULL,
    qty_beli INT NOT NULL,
    harga_beli_satuan DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (id_pembelian, id_produk),
    CONSTRAINT fk_dpembelian_pembelian FOREIGN KEY (id_pembelian) REFERENCES pembelian (id_pembelian) ON DELETE CASCADE,
    CONSTRAINT fk_dpembelian_produk FOREIGN KEY (id_produk) REFERENCES produk (id_produk),
    CONSTRAINT ck_dpembelian_qty CHECK (qty_beli > 0)
) ENGINE=InnoDB;