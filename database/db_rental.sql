-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 07, 2022 at 06:23 PM
-- Server version: 10.4.22-MariaDB
-- PHP Version: 7.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Charset settings for dump
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_sepeda`
--

-- --------------------------------------------------------
-- Table structure for table `admin`
-- --------------------------------------------------------

CREATE TABLE `admin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `UserName` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `updationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table `admin`
INSERT INTO `admin` (`id`, `UserName`, `Password`, `updationDate`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', '2024-05-30 23:34:07');

-- --------------------------------------------------------
-- Table structure for table `booking`
-- --------------------------------------------------------

CREATE TABLE `booking` (
  `kode_booking` varchar(8) NOT NULL,
  `id_sepeda` int(11) NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `durasi` int(11) NOT NULL,
  `kurir` int(11) NOT NULL,
  `status` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `tgl_booking` date NOT NULL,
  `bukti_bayar` varchar(100) NOT NULL,
  PRIMARY KEY (`kode_booking`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table `booking`
INSERT INTO `booking` (`kode_booking`, `id_sepeda`, `tgl_mulai`, `tgl_selesai`, `durasi`, `kurir`, `status`, `email`, `tgl_booking`, `bukti_bayar`) VALUES
('TRX00000', 11, '2024-09-08', '2024-09-09', 2, 10000, 'Menunggu Pembayaran', 'damian@gmai.com', '2024-09-07', ''),
('TRX00001', 8, '2024-05-26', '2024-05-26', 1, 5000, 'Sudah Dibayar', 'demian@gmail.com', '2024-05-25', 'kwitansi.jpg'),
('TRX00002', 9, '2024-05-26', '2024-05-27', 2, 0, 'Menunggu Pembayaran', 'domian@gmail.com', '2024-05-25', '');

-- --------------------------------------------------------
-- Table structure for table `cek_booking`
-- --------------------------------------------------------

CREATE TABLE `cek_booking` (
  `kode_booking` varchar(8) NOT NULL,
  `id_sepeda` int(11) NOT NULL,
  `tgl_booking` varchar(10) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table `cek_booking`
INSERT INTO `cek_booking` (`kode_booking`, `id_sepeda`, `tgl_booking`, `status`) VALUES
('TRX00001', 8, '2019-05-26', 'Sudah Dibayar'),
('TRX00002', 9, '2019-05-26', 'Menunggu Pembayaran'),
('TRX00002', 9, '2019-05-27', 'Menunggu Pembayaran'),
('TRX00000', 11, '2022-09-08', 'Menunggu Pembayaran'),
('TRX00000', 11, '2022-09-09', 'Menunggu Pembayaran');

-- --------------------------------------------------------
-- Table structure for table `contactus`
-- --------------------------------------------------------

CREATE TABLE `contactus` (
  `id_cu` int(11) NOT NULL AUTO_INCREMENT,
  `nama_visit` varchar(100) DEFAULT NULL,
  `email_visit` varchar(120) DEFAULT NULL,
  `telp_visit` char(16) DEFAULT NULL,
  `pesan` longtext DEFAULT NULL,
  `tgl_posting` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_cu`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table `contactus`
INSERT INTO `contactus` (`id_cu`, `nama_visit`, `email_visit`, `telp_visit`, `pesan`, `tgl_posting`, `status`) VALUES
(1, 'Ditta', 'ditta@gmail.com', '0812999999', 'Apakah saya bisa menyewa untuk jangka waktu sebulan?', '2024-06-18 10:03:07', 1),
(2, 'Damian', 'damian@gmail.com', '0812555555', 'Min jika ada kerusakan yang dilakukan oleh pelanggan bagaimana?', '2024-03-06 14:01:39', 1);

-- --------------------------------------------------------
-- Table structure for table `contactusinfo`
-- --------------------------------------------------------

CREATE TABLE `contactusinfo` (
  `id_info` int(11) NOT NULL AUTO_INCREMENT,
  `alamat_kami` tinytext DEFAULT NULL,
  `email_kami` varchar(255) DEFAULT NULL,
  `telp_kami` char(11) DEFAULT NULL,
  PRIMARY KEY (`id_info`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table `contactusinfo`
INSERT INTO `contactusinfo` (`id_info`, `alamat_kami`, `email_kami`, `telp_kami`) VALUES
(1, 'Portal Rental Sepedaku \r\nJl. Letnan Sutopo BSD Serpong Lengkong Gudang Timur, Rw. Mekar Jaya, Kec. Serpong, Kota Tangerang Selatan, Banten 15311\r\n', 'admin@rentalsepedaku.com', '0858999888');

-- --------------------------------------------------------
-- Table structure for table `merek`
-- --------------------------------------------------------

CREATE TABLE `merek` (
  `id_merek` int(11) NOT NULL AUTO_INCREMENT,
  `nama_merek` varchar(120) NOT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_merek`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table `merek`
INSERT INTO `merek` (`id_merek`, `nama_merek`, `CreationDate`, `UpdationDate`) VALUES
(14, 'BMX', '2024-06-07 18:05:23', NULL),
(15, 'Gunung', '2024-06-07 18:29:46', NULL),
(33, 'Fixie', '2024-06-07 18:29:46', NULL),
(34, 'Balap', '2024-06-07 18:29:46', NULL),
(35, 'Listrik', '2024-06-07 18:29:46', NULL);

-- --------------------------------------------------------
-- Table structure for table `sepeda`
-- --------------------------------------------------------

CREATE TABLE `sepeda` (
  `id_sepeda` int(11) NOT NULL AUTO_INCREMENT,
  `nama_sepeda` varchar(150) DEFAULT NULL,
  `id_merek` int(11) DEFAULT NULL,
  `deskripsi` longtext DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `jenis` varchar(100) DEFAULT NULL,
  `tahun` int(6) DEFAULT NULL,
  `image1` varchar(120) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_sepeda`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table `sepeda`
INSERT INTO `sepeda` (`id_sepeda`, `nama_sepeda`, `id_merek`, `deskripsi`, `harga`, `jenis`, `tahun`, `image1`, `RegDate`, `UpdationDate`) VALUES
(10, 'PRO X', 14, 'Alloy 4130 Chromoly', 50000, 'BMX', 2012, 'bmx-prox.jpg', '2024-06-07 18:09:49', '2024-06-07 18:19:29'),
(11, 'Cycle Bliss', 15, 'Alloy Hydroformed, Suspensi Penuh', 100000, 'Gunung', 2011, 'gunung-cyclebliss.jpg', '2024-06-07 18:27:37', NULL),
(12, 'DRAFT R', 33, 'Persneling Single Speed 46T, Rantai KMC', 50000, 'Fixie', 2012, 'fixie-draftr.jpg', '2024-06-07 18:32:21', NULL),
(36, 'Giant FCR', 34, 'Alumunium ALUXX, geometri balap', 150000, 'Balap', 2012, 'balap-giantfcr.jpg', '2024-06-07 18:32:21', NULL),
(37, 'NewElection 145', 35, 'Alloy Hidroformed, Disain Gunung', 65000, 'Listrik', 2012, 'listrikdah.jpg', '2024-06-07 18:32:21', NULL);

-- --------------------------------------------------------
-- Table structure for table `tblpages`
-- --------------------------------------------------------

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `PageName` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT '',
  `detail` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- Dumping data for table `tblpages`
INSERT INTO `tblpages` (`id`, `PageName`, `type`, `detail`) VALUES
(5, 'Rekening', 'rekening', '123456789 Bank BCA a/n RENTAL SEPEDAKU'),
(0, 'Kurir', 'kurir', '5000'),
(3, 'Tentang Kami', 'aboutus', '<span style="color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; text-align: justify;">Selamat datang di Sepedaku, layanan penyewaan sepeda terpercaya Anda! Kami bangga menjadi penyedia sepeda berkualitas tinggi dengan layanan terbaik. Dengan berbagai pilihan sepeda yang tersedia, kami siap memenuhi kebutuhan rekreasi, olahraga, dan transportasi Anda.</span>');

-- --------------------------------------------------------
-- Table structure for table `users`
-- --------------------------------------------------------

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL AUTO_INCREMENT,
  `nama_user` varchar(120) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `telp` char(11) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `ktp` varchar(120) NOT NULL,
  `kk` varchar(120) NOT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table `users`
INSERT INTO `users` (`id_user`, `nama_user`, `email`, `password`, `telp`, `alamat`, `ktp`, `kk`, `RegDate`, `UpdationDate`) VALUES
(7, 'Ditta', 'ditta@gmail.com', 'dbcbbc0e3ca1fc247953ceedb6a91159', '08122233343', 'Jl. Gn. Selamet', 'KTP.jpeg', 'KK.jpeg', '2024-09-07 11:28:14', NULL),
(8, 'Damian', 'damian@gmail.com', '9146bfc09df862ee46fa9b512c72f9a6', '08977788898', 'Jl. Jalan', 'KTP.jpeg', 'KK.jpeg', '2024-09-07 11:28:49', NULL),
(9, 'Demian', 'demian@gmail.com', 'e8cb77839eba5ec65525e642c3899b3b', '08766655567', 'Jl. Kemana', 'KTP.jpeg', 'KK.jpeg', '2024-09-07 11:29:25', NULL),
(40, 'Domian', 'domian@gmail.com', 'e8cb77839eba5ec65525e642c3899b3b', '08733355567', 'Jl. Malmingan', 'KTP.jpeg', 'KK.jpeg', '2024-09-07 11:29:25', NULL);

-- --------------------------------------------------------
-- Commit changes
-- --------------------------------------------------------

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
