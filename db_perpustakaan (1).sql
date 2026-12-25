-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 25, 2026 at 02:31 PM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 8.0.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_perpustakaan`
--

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `id_anggota` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `tanggal_daftar` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`id_anggota`, `id_user`, `alamat`, `no_hp`, `tanggal_daftar`) VALUES
(1, 4, 'cikampek', '0889764368', '2026-12-22'),
(2, 5, 'karawang', '08963726534', '2026-12-24');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id_buku` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `id_rak` int(11) DEFAULT NULL,
  `isbn` varchar(25) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `penulis` varchar(100) NOT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `tahun_terbit` year(4) DEFAULT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id_buku`, `id_kategori`, `id_rak`, `isbn`, `judul`, `penulis`, `penerbit`, `tahun_terbit`, `stok`, `deskripsi`) VALUES
(1, 1, 1, '978-602-03-1258-3', 'Cantik Itu Luka', 'Eka Kurniawan', 'Gramedia Pustaka Utama', 2002, 5, 'Roman epik berlatar masa kolonial hingga kemerdekaan Indonesia yang mengisahkan tragedi keluarga Dewi Ayu'),
(2, 1, 1, '-563', 'Filosofi Teras', 'Henry Manampiring', 'Kompas Penerbit Buku', 2018, 5, 'Pengantar filsafat Stoisisme kuno yang dikemas secara ringan untuk mengatasi emosi negatif dan membangun mental tangguh'),
(3, 2, 2, '978-979-3062-79-2', 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2005, 7, 'Novel inspiratif tentang pendidikan di Belitung'),
(4, 3, 3, '-96908', 'JANJI', 'Tere Liye', 'Sabak Grip Nusantara', 2021, 5, 'Novel tentang perjalanan tiga sekawan dalam menelusuri jejak kehidupan seorang laki-laki yang memegang teguh janjinya'),
(5, 4, 3, '-747', 'Laut Bercerita', 'Leila S. Chudori', 'Kepustakaan Populer Gramedia (KPG)', 2017, 6, 'Strategi manajemen di era digital'),
(6, 2, 2, '978-979-759-151-9', '5 cm', 'Donny Dhirgantoro', 'Grasindo', 2005, 6, 'Kisah persahabatan lima anak muda dalam menaklukkan puncak Mahameru dan mengejar impian mereka.'),
(7, 2, 2, '978-602-8811-49-1', 'Perahu Kertas', 'Dee Lestari', 'Bentang Pustaka', 2009, 5, 'Cerita perjalanan cinta, persahabatan, dan pencarian jati diri antara Kugy dan Keenan.'),
(8, 2, 2, '978-979-3604-02-2', 'Ayat-Ayat Cinta', 'Habiburrahman El Shirazy', 'Republika', 2004, 4, 'Novel fiksi religi yang mengisahkan kehidupan dan ujian cinta mahasiswa Indonesia di Kairo, Mesir.'),
(9, 2, 2, '978-979-97312-3-4', 'Bumi Manusia', 'Pramoedya Ananta Toer', 'Lentera Dipantara', 2005, 3, 'Roman sejarah berlatar masa kolonial Hindia Belanda yang mengikuti perjuangan Minke dan Annelies.'),
(10, 2, 2, '978-602-03-3295-6', 'Mariposa', 'Luluk HF', 'Coconut Books', 2018, 7, 'Kisah komedi romantis masa SMA tentang usaha gigih Acha dalam meluluhkan hati Iqbal yang dingin.');

-- --------------------------------------------------------

--
-- Table structure for table `denda`
--

CREATE TABLE `denda` (
  `id_denda` int(11) NOT NULL,
  `id_pengembalian` int(11) NOT NULL,
  `hari_telat` int(11) NOT NULL,
  `jumlah_denda` int(11) NOT NULL,
  `status_bayar` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `detail_peminjaman`
--

CREATE TABLE `detail_peminjaman` (
  `id_detail` int(11) NOT NULL,
  `id_peminjaman` int(11) NOT NULL,
  `id_buku` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `detail_peminjaman`
--

INSERT INTO `detail_peminjaman` (`id_detail`, `id_peminjaman`, `id_buku`, `jumlah`) VALUES
(1, 1, 1, 1),
(2, 2, 6, 1),
(3, 3, 6, 1),
(4, 4, 6, 1),
(5, 5, 8, 1),
(6, 5, 9, 1),
(7, 7, 8, 1),
(8, 7, 9, 1),
(9, 8, 9, 1);

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `deskripsi`) VALUES
(1, 'Sastra', NULL),
(2, 'Novel', NULL),
(3, 'Fiksi', NULL),
(4, 'Sejarah', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `id_log` int(11) NOT NULL,
  `pelaku` varchar(100) NOT NULL,
  `aktivitas` varchar(255) NOT NULL,
  `waktu` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `log_aktivitas`
--

INSERT INTO `log_aktivitas` (`id_log`, `pelaku`, `aktivitas`, `waktu`) VALUES
(1, 'Admin', 'Verifikasi peminjaman BK3A2B4EBA', '2026-12-24 13:23:52'),
(2, 'Admin', 'Pengembalian BK3A2B4EBA', '2026-12-24 13:23:57');

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id_peminjaman` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `kode_booking` varchar(20) NOT NULL,
  `tanggal_pinjam` date DEFAULT NULL,
  `tanggal_jatuh_tempo` date DEFAULT NULL,
  `status` enum('booking','dipinjam','kembali') NOT NULL DEFAULT 'booking'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id_peminjaman`, `id_user`, `kode_booking`, `tanggal_pinjam`, `tanggal_jatuh_tempo`, `status`) VALUES
(1, 2, 'BK001', '2026-12-22', '2026-12-29', 'kembali'),
(2, 3, 'BKA3047CBC', '2026-12-22', '2026-12-29', 'kembali'),
(3, 4, 'BKB54FC286', '2026-12-22', '2026-12-29', 'kembali'),
(4, 4, 'BK4E1C7C61', '2026-12-22', '2026-12-29', 'kembali'),
(5, 4, 'BKF1718ABB', '2026-12-22', '2026-12-29', 'kembali'),
(7, 4, 'BK3A2B4EBA', '2026-12-24', '2026-12-31', 'kembali'),
(8, 3, 'BK6243D7A9', '2026-12-24', '2026-12-31', 'kembali');

-- --------------------------------------------------------

--
-- Table structure for table `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id_pengembalian` int(11) NOT NULL,
  `id_peminjaman` int(11) NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `kondisi_buku` varchar(20) NOT NULL DEFAULT 'Baik'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pengembalian`
--

INSERT INTO `pengembalian` (`id_pengembalian`, `id_peminjaman`, `tanggal_kembali`, `kondisi_buku`) VALUES
(1, 1, '2026-12-22', 'Baik'),
(2, 2, '2026-12-22', 'Baik'),
(3, 3, '2026-12-22', 'Baik'),
(4, 5, '2026-12-22', 'Baik'),
(5, 4, '2026-12-22', 'Baik'),
(6, 8, '2026-12-24', 'Baik'),
(7, 7, '2026-12-24', 'Baik');

-- --------------------------------------------------------

--
-- Table structure for table `rak_buku`
--

CREATE TABLE `rak_buku` (
  `id_rak` int(11) NOT NULL,
  `nama_rak` varchar(100) NOT NULL,
  `lokasi_rak` varchar(100) DEFAULT NULL,
  `keterangan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `rak_buku`
--

INSERT INTO `rak_buku` (`id_rak`, `nama_rak`, `lokasi_rak`, `keterangan`) VALUES
(1, 'Rak A', NULL, NULL),
(2, 'Rak B', NULL, NULL),
(3, 'Rak C', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('anggota','pustakawan') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `email`, `password`, `role`) VALUES
(1, 'Admin', 'admin@perpus.test', '$2y$10$oi7lfcowDHQm5/59Qi2i6eB2qaonRA1vkj7IJhIXy2Gq9q3THarUa', 'pustakawan'),
(2, 'Budi', 'budi@contoh.test', '-', 'anggota'),
(3, 'Nadira Khuzaimah', 'n4d1r4khuzaimah@gmail.com', '$2y$10$9bdSwKs5DDmFJoOjOCFVQuYaeDF8WeznuWZXeX1HYxVp2t1nXtqDu', 'anggota'),
(4, 'nada', 'if25.nada@mhs.ubpkarawang.ac.id', '$2y$10$/m063fSzzVO6mXlw36N39eHPKIvFmpSJwfKR463jvvBTKOtdhDXmq', 'anggota'),
(5, 'donto arizondo', 'if25.dontoarizondo@mhs.ubpkarawang.ac.id', '$2y$10$GS24adfXv3e.uhPSyhj.8OkMfVw.8.p1MRiT1uKS8yAnZpUHB7QE6', 'anggota');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`id_anggota`),
  ADD UNIQUE KEY `id_user` (`id_user`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id_buku`),
  ADD UNIQUE KEY `isbn` (`isbn`),
  ADD KEY `id_kategori` (`id_kategori`),
  ADD KEY `id_rak` (`id_rak`),
  ADD KEY `idx_judul_buku` (`judul`);

--
-- Indexes for table `denda`
--
ALTER TABLE `denda`
  ADD PRIMARY KEY (`id_denda`),
  ADD KEY `id_pengembalian` (`id_pengembalian`);

--
-- Indexes for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_peminjaman` (`id_peminjaman`),
  ADD KEY `id_buku` (`id_buku`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`id_log`);

--
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id_peminjaman`),
  ADD UNIQUE KEY `kode_booking` (`kode_booking`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD PRIMARY KEY (`id_pengembalian`),
  ADD UNIQUE KEY `id_peminjaman` (`id_peminjaman`);

--
-- Indexes for table `rak_buku`
--
ALTER TABLE `rak_buku`
  ADD PRIMARY KEY (`id_rak`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anggota`
--
ALTER TABLE `anggota`
  MODIFY `id_anggota` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id_buku` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `denda`
--
ALTER TABLE `denda`
  MODIFY `id_denda` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id_peminjaman` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pengembalian`
--
ALTER TABLE `pengembalian`
  MODIFY `id_pengembalian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `rak_buku`
--
ALTER TABLE `rak_buku`
  MODIFY `id_rak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `anggota`
--
ALTER TABLE `anggota`
  ADD CONSTRAINT `anggota_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `buku_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON UPDATE CASCADE,
  ADD CONSTRAINT `buku_ibfk_2` FOREIGN KEY (`id_rak`) REFERENCES `rak_buku` (`id_rak`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `denda`
--
ALTER TABLE `denda`
  ADD CONSTRAINT `denda_ibfk_1` FOREIGN KEY (`id_pengembalian`) REFERENCES `pengembalian` (`id_pengembalian`);

--
-- Constraints for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD CONSTRAINT `detail_peminjaman_ibfk_1` FOREIGN KEY (`id_peminjaman`) REFERENCES `peminjaman` (`id_peminjaman`),
  ADD CONSTRAINT `detail_peminjaman_ibfk_2` FOREIGN KEY (`id_buku`) REFERENCES `buku` (`id_buku`);

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD CONSTRAINT `pengembalian_ibfk_1` FOREIGN KEY (`id_peminjaman`) REFERENCES `peminjaman` (`id_peminjaman`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
