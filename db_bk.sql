-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 17, 2023 at 03:58 AM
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
('K00001', '2023-02-12', '1234', 5),
('K00002', '2023-02-12', '1234', 5);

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
(25, 'SMP-Bahasa Inggris/23', 'SMP', 'B', 2023, 21);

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
('OT001', '1234', 'Samsul', '321321321321', 'ece388a60b55aa599d74eb0b72fd3168');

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
(5, 'Selalu Berpakaian Rapi', 9, 10);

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
(1, '1234', 0, 20, 2),
(1212, '1212', 0, 0, 0);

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
(1, '1234', 'Samsudin', 'Laki-Laki', '2023-02-12', 'Medan', '123123123123', 200000, 25, '81dc9bdb52d04dc20036dbd8313ed055', 'siswa-1676210458.png'),
(73, '1212', 'Inayah', 'Perempuan', '2023-02-12', 'Medan', '1234567890', 200000, 25, 'a01610228fe998f515a72dd730294d87', 'siswa-1676213953.png');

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
  MODIFY `id_pelanggaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tab_pemilik`
--
ALTER TABLE `tab_pemilik`
  MODIFY `id_pemilik` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tab_point_siswa`
--
ALTER TABLE `tab_point_siswa`
  MODIFY `id_point` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1213;

--
-- AUTO_INCREMENT for table `tab_siswa`
--
ALTER TABLE `tab_siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
