-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 02, 2023 at 08:44 AM
-- Server version: 10.1.38-MariaDB
-- PHP Version: 7.3.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_bk`
--

-- --------------------------------------------------------

--
-- Table structure for table `tab_guru`
--

CREATE TABLE `tab_guru` (
  `id_guru` int(11) NOT NULL,
  `nip` varchar(11) NOT NULL,
  `nama_guru` varchar(30) NOT NULL,
  `jenis_kelamin` varchar(15) NOT NULL,
  `alamat` varchar(50) NOT NULL,
  `no_tlp` varchar(15) NOT NULL,
  `foto_guru` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_guru`
--

INSERT INTO `tab_guru` (`id_guru`, `nip`, `nama_guru`, `jenis_kelamin`, `alamat`, `no_tlp`, `foto_guru`) VALUES
(21, '120012', 'Soffianto, Spd.', 'Laki-Laki', 'Medan', '083848528643', 'guru-1676209986.png'),
(22, '130013', 'Marwan Marpaung, Mpd.', 'Laki-Laki', 'Medan', '085373732637', 'guru-1676213400.png');

-- --------------------------------------------------------

--
-- Table structure for table `tab_jurusan`
--

CREATE TABLE `tab_jurusan` (
  `kode_jurusan` varchar(15) NOT NULL,
  `nama_jurusan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `tab_kasus`
--

CREATE TABLE `tab_kasus` (
  `kode_kasus` varchar(8) NOT NULL,
  `tgl_kasus` date NOT NULL,
  `nis` varchar(12) NOT NULL,
  `id_pelanggaran` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_kasus`
--

INSERT INTO `tab_kasus` (`kode_kasus`, `tgl_kasus`, `nis`, `id_pelanggaran`) VALUES
('K00001', '2023-03-05', '20231', 5),
('K00002', '2023-03-01', '20232', 6),
('K00003', '2023-03-02', '20233', 7),
('K00004', '2023-03-03', '20234', 8),
('K00005', '2023-03-04', '20235', 9);

-- --------------------------------------------------------

--
-- Table structure for table `tab_kategoripelanggaran`
--

CREATE TABLE `tab_kategoripelanggaran` (
  `id_tipe` int(11) NOT NULL,
  `tipe_pelanggaran` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_kategoripelanggaran`
--

INSERT INTO `tab_kategoripelanggaran` (`id_tipe`, `tipe_pelanggaran`) VALUES
(1, 'Ketertiban'),
(8, 'Kehadiran'),
(9, 'Kerapihan Pakaian'),
(11, 'Kebersihan'),
(12, 'Keaktifan');

-- --------------------------------------------------------

--
-- Table structure for table `tab_kelas`
--

CREATE TABLE `tab_kelas` (
  `id_kelas` int(11) NOT NULL,
  `kode_kelas` varchar(50) NOT NULL,
  `tingkat` varchar(3) NOT NULL,
  `huruf` varchar(1) NOT NULL,
  `tahun_pelajaran` year(4) NOT NULL,
  `id_guru` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_kelas`
--

INSERT INTO `tab_kelas` (`id_kelas`, `kode_kelas`, `tingkat`, `huruf`, `tahun_pelajaran`, `id_guru`) VALUES
(25, 'SMP-B-23', 'SMP', 'B', 2023, 21);

-- --------------------------------------------------------

--
-- Table structure for table `tab_konsultasi`
--

CREATE TABLE `tab_konsultasi` (
  `kode_konsultasi` varchar(8) NOT NULL,
  `tgl_konsultasi` date NOT NULL,
  `nis` varchar(12) NOT NULL,
  `keluhan` varchar(500) NOT NULL,
  `saran_bk` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_konsultasi`
--

INSERT INTO `tab_konsultasi` (`kode_konsultasi`, `tgl_konsultasi`, `nis`, `keluhan`, `saran_bk`) VALUES
('T00001', '2023-03-05', '20231', 'Bagaimana cara mudah memahami pelajaran ?', 'Sering melatih diri dalam menjawab soal-soal dari yang mudah hingga yang sulit');

-- --------------------------------------------------------

--
-- Table structure for table `tab_ortu`
--

CREATE TABLE `tab_ortu` (
  `id_ortu` varchar(12) NOT NULL,
  `nis` varchar(12) NOT NULL,
  `nama_ayah` varchar(50) NOT NULL,
  `no_telpon_ortu` varchar(12) NOT NULL,
  `password` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_ortu`
--

INSERT INTO `tab_ortu` (`id_ortu`, `nis`, `nama_ayah`, `no_telpon_ortu`, `password`) VALUES
('OT001', '20231', 'Syamsudin', '081200011122', 'ece388a60b55aa599d74eb0b72fd3168');

-- --------------------------------------------------------

--
-- Table structure for table `tab_pelanggaran`
--

CREATE TABLE `tab_pelanggaran` (
  `id_pelanggaran` int(11) NOT NULL,
  `nama_pelanggaran` varchar(300) NOT NULL,
  `id_tipe` int(11) NOT NULL,
  `pengurangan_point` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_pelanggaran`
--

INSERT INTO `tab_pelanggaran` (`id_pelanggaran`, `nama_pelanggaran`, `id_tipe`, `pengurangan_point`) VALUES
(5, 'Selalu berpakaian rapi', 9, 10),
(6, 'Fokus saat kegiatan belajar mengajar', 1, 10),
(7, 'Selalu menghadiri bimbingan belajar', 8, 10),
(8, 'Bersih diri dan perlengkapan belajar', 11, 10),
(9, 'Selalu aktif bertanya dan menjawab dalam kegiatan belajar', 12, 10);

-- --------------------------------------------------------

--
-- Table structure for table `tab_pemilik`
--

CREATE TABLE `tab_pemilik` (
  `id_pemilik` int(11) NOT NULL,
  `nama_pemilik` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_pemilik`
--

INSERT INTO `tab_pemilik` (`id_pemilik`, `nama_pemilik`, `username`, `password`) VALUES
(1, 'Agus Salim', 'pemilik', 'e10adc3949ba59abbe56e057f20f883e');

-- --------------------------------------------------------

--
-- Table structure for table `tab_point_siswa`
--

CREATE TABLE `tab_point_siswa` (
  `id_point` int(11) NOT NULL,
  `nis` varchar(12) NOT NULL,
  `point_awal` int(11) NOT NULL,
  `point_akhir` int(11) NOT NULL,
  `jumlah_kasus` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_point_siswa`
--

INSERT INTO `tab_point_siswa` (`id_point`, `nis`, `point_awal`, `point_akhir`, `jumlah_kasus`) VALUES
(20231, '20231', 0, 10, 1),
(20232, '20232', 0, 10, 1),
(20233, '20233', 0, 10, 1),
(20234, '20234', 0, 10, 1),
(20235, '20235', 0, 10, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tab_siswa`
--

CREATE TABLE `tab_siswa` (
  `id_siswa` int(11) NOT NULL,
  `nis` varchar(12) NOT NULL,
  `nama_siswa` varchar(30) NOT NULL,
  `jenis_kelamin` varchar(15) NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `alamat` varchar(60) NOT NULL,
  `no_telp_siswa` varchar(15) NOT NULL,
  `uang_les` int(11) NOT NULL,
  `id_kelas` int(11) NOT NULL,
  `password` varchar(70) NOT NULL,
  `foto` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_siswa`
--

INSERT INTO `tab_siswa` (`id_siswa`, `nis`, `nama_siswa`, `jenis_kelamin`, `tanggal_masuk`, `alamat`, `no_telp_siswa`, `uang_les`, `id_kelas`, `password`, `foto`) VALUES
(77, '20231', 'M DJARA WICAKSONO', 'Laki-Laki', '2022-01-18', 'Medan', '082270006878', 250000, 25, '6dd36e7dc260bc1beeb79a33da67b5df', 'siswa-1678018863.png'),
(78, '20232', 'INAYA FAKIRA', 'Perempuan', '2022-01-18', 'Medan', '085361660957', 250000, 25, 'ec56abf051ad30409305d1aa5020e7c7', 'siswa-1678019034.png'),
(79, '20233', 'RATU ANNISA BALQISH', 'Perempuan', '2022-01-31', 'Medan', '085261621803', 250000, 25, 'd9976f1c2c0c972d1cee0c3647cbd194', 'siswa-1678019090.png'),
(80, '20234', 'ADREUS KALEB SAMOSIR', 'Laki-Laki', '2022-02-04', 'Medan', '085261111332', 250000, 25, '46a731f4af282372a4097ba1e4d76b95', 'siswa-1678019138.png'),
(81, '20235', 'AUFA YAZI FAUZI', 'Laki-Laki', '2022-02-04', 'Medan', '081262677061', 250000, 25, '7cd11cb8eaea5e557dd3c47454690632', 'siswa-1678019186.png');

--
-- Triggers `tab_siswa`
--
DELIMITER $$
CREATE TRIGGER `trigger_awal_point` AFTER INSERT ON `tab_siswa` FOR EACH ROW BEGIN
INSERT INTO `tab_point_siswa`(`id_point`, `nis`, `point_awal`, `point_akhir`, `jumlah_kasus`) VALUES (NEW.nis,NEW.nis,'0','0','0');
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trigger_saat_hapus` AFTER DELETE ON `tab_siswa` FOR EACH ROW BEGIN
DELETE FROM `tab_point_siswa` WHERE nis=OLD.nis;
DELETE FROM `tab_ortu`  WHERE nis=OLD.nis;
DELETE FROM `tab_kasus`  WHERE nis=OLD.nis;
DELETE FROM `tab_konsultasi`   WHERE nis=OLD.nis;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tab_user`
--

CREATE TABLE `tab_user` (
  `username` varchar(16) NOT NULL,
  `password` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tab_user`
--

INSERT INTO `tab_user` (`username`, `password`) VALUES
('admin', '21232f297a57a5a743894a0e4a801fc3');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tab_guru`
--
ALTER TABLE `tab_guru`
  ADD PRIMARY KEY (`id_guru`);

--
-- Indexes for table `tab_jurusan`
--
ALTER TABLE `tab_jurusan`
  ADD PRIMARY KEY (`kode_jurusan`);

--
-- Indexes for table `tab_kasus`
--
ALTER TABLE `tab_kasus`
  ADD PRIMARY KEY (`kode_kasus`);

--
-- Indexes for table `tab_kategoripelanggaran`
--
ALTER TABLE `tab_kategoripelanggaran`
  ADD PRIMARY KEY (`id_tipe`);

--
-- Indexes for table `tab_kelas`
--
ALTER TABLE `tab_kelas`
  ADD PRIMARY KEY (`id_kelas`);

--
-- Indexes for table `tab_ortu`
--
ALTER TABLE `tab_ortu`
  ADD PRIMARY KEY (`id_ortu`);

--
-- Indexes for table `tab_pelanggaran`
--
ALTER TABLE `tab_pelanggaran`
  ADD PRIMARY KEY (`id_pelanggaran`);

--
-- Indexes for table `tab_pemilik`
--
ALTER TABLE `tab_pemilik`
  ADD PRIMARY KEY (`id_pemilik`);

--
-- Indexes for table `tab_point_siswa`
--
ALTER TABLE `tab_point_siswa`
  ADD PRIMARY KEY (`id_point`);

--
-- Indexes for table `tab_siswa`
--
ALTER TABLE `tab_siswa`
  ADD PRIMARY KEY (`id_siswa`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tab_guru`
--
ALTER TABLE `tab_guru`
  MODIFY `id_guru` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `tab_kategoripelanggaran`
--
ALTER TABLE `tab_kategoripelanggaran`
  MODIFY `id_tipe` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tab_kelas`
--
ALTER TABLE `tab_kelas`
  MODIFY `id_kelas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `tab_pelanggaran`
--
ALTER TABLE `tab_pelanggaran`
  MODIFY `id_pelanggaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tab_pemilik`
--
ALTER TABLE `tab_pemilik`
  MODIFY `id_pemilik` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tab_point_siswa`
--
ALTER TABLE `tab_point_siswa`
  MODIFY `id_point` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20236;

--
-- AUTO_INCREMENT for table `tab_siswa`
--
ALTER TABLE `tab_siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
