-- Database Sistem Informasi Perpustakaan
-- Tugas Individu ke-2 - Java Web Programming (JSP) & MySQL

CREATE DATABASE IF NOT EXISTS `db_perpustakaan`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE `db_perpustakaan`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `peminjaman`;
DROP TABLE IF EXISTS `buku`;
DROP TABLE IF EXISTS `anggota`;
SET FOREIGN_KEY_CHECKS = 1;

-- --------------------------------------------------------
-- Master Data Strong Entity 1: Tabel `buku`
-- --------------------------------------------------------
CREATE TABLE `buku` (
  `kode_buku` varchar(15) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `pengarang` varchar(100) NOT NULL,
  `penerbit` varchar(100) NOT NULL,
  `tahun_terbit` int(4) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `gambar` varchar(255) NOT NULL DEFAULT 'assets/images/cover-teknologi.jpg',
  PRIMARY KEY (`kode_buku`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `buku` (`kode_buku`, `judul`, `pengarang`, `penerbit`, `tahun_terbit`, `kategori`, `stok`, `gambar`) VALUES
('BK001', 'Pemrograman Web dengan Java JSP & Servlet', 'Budi Raharjo', 'Informatika Bandung', 2023, 'Teknologi', 12, 'assets/images/cover-teknologi.jpg'),
('BK002', 'Sistem Basis Data MySQL untuk Pemula', 'Abdul Kadir', 'Andi Publisher', 2022, 'Teknologi', 8, 'assets/images/cover-database.jpg'),
('BK003', 'Algoritma dan Struktur Data', 'Rinaldi Munir', 'Informatika Bandung', 2021, 'Teknologi', 10, 'assets/images/cover-algoritma.jpg'),
('BK004', 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2005, 'Fiksi', 6, 'assets/images/cover-fiksi.jpg'),
('BK005', 'Manajemen Sistem Informasi', 'Kenneth C. Laudon', 'Salemba Empat', 2020, 'Bisnis', 5, 'assets/images/cover-bisnis.jpg'),
('BK006', 'Sejarah Indonesia Modern', 'M.C. Ricklefs', 'Serambi Ilmu Semesta', 2018, 'Sejarah', 4, 'assets/images/cover-sejarah.jpg'),
('BK007', 'Kosmos & Eksplorasi Alam Semesta', 'Carl Sagan', 'Kepustakaan Populer Gramedia', 2019, 'Sains', 7, 'assets/images/cover-sains.jpg'),
('BK008', 'Ensiklopedia Ilmu Pengetahuan Modern', 'Tim Redaksi Akademik', 'Pustaka Utama Nusantara', 2024, 'Referensi', 5, 'assets/images/cover-referensi.jpg');

-- --------------------------------------------------------
-- Master Data Strong Entity 2: Tabel `anggota`
-- --------------------------------------------------------
CREATE TABLE `anggota` (
  `id_anggota` varchar(15) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jk` enum('L','P') NOT NULL,
  `no_telp` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `status` enum('Aktif','Nonaktif') NOT NULL DEFAULT 'Aktif',
  PRIMARY KEY (`id_anggota`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `anggota` (`id_anggota`, `nama`, `jk`, `no_telp`, `alamat`, `status`) VALUES
('AGT001', 'Harry Putra', 'L', '081234567890', 'Jl. Raya Serang KM. 10, Bitung, Tangerang', 'Aktif'),
('AGT002', 'Meylan Sari', 'P', '081345678901', 'Perumahan Tigaraksa Indah, Tangerang', 'Aktif'),
('AGT003', 'Danu Pratama', 'L', '085678901234', 'Jl. Raya Legok No. 25, Tangerang', 'Aktif'),
('AGT004', 'Syifa Azzahra', 'P', '087712345678', 'Cikupa Mas Blok B2, Tangerang', 'Aktif'),
('AGT005', 'Roni Kurniawan', 'L', '089611223344', 'Jatiuwung, Kota Tangerang', 'Nonaktif');

-- --------------------------------------------------------
-- Transaksi Peminjaman Buku: Tabel `peminjaman`
-- --------------------------------------------------------
CREATE TABLE `peminjaman` (
  `id_pinjam` int(11) NOT NULL AUTO_INCREMENT,
  `kode_buku` varchar(15) NOT NULL,
  `id_anggota` varchar(15) NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `tanggal_dikembalikan` date DEFAULT NULL,
  `status` enum('Dipinjam','Dikembalikan') NOT NULL DEFAULT 'Dipinjam',
  `catatan` varchar(255) DEFAULT '',
  PRIMARY KEY (`id_pinjam`),
  KEY `idx_pinjam_buku` (`kode_buku`),
  KEY `idx_pinjam_anggota` (`id_anggota`),
  CONSTRAINT `fk_pinjam_buku` FOREIGN KEY (`kode_buku`) REFERENCES `buku` (`kode_buku`) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_pinjam_anggota` FOREIGN KEY (`id_anggota`) REFERENCES `anggota` (`id_anggota`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `peminjaman` (`kode_buku`, `id_anggota`, `tanggal_pinjam`, `tanggal_kembali`, `tanggal_dikembalikan`, `status`, `catatan`) VALUES
('BK001', 'AGT001', CURDATE(), DATE_ADD(CURDATE(), INTERVAL 7 DAY), NULL, 'Dipinjam', 'Untuk referensi tugas Java Web JSP'),
('BK004', 'AGT002', DATE_SUB(CURDATE(), INTERVAL 10 DAY), DATE_SUB(CURDATE(), INTERVAL 3 DAY), DATE_SUB(CURDATE(), INTERVAL 4 DAY), 'Dikembalikan', 'Dikembalikan tepat waktu dalam kondisi baik');
