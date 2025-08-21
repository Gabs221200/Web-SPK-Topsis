-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 10, 2023 at 10:52 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.1.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `spk-topsis`
--

-- --------------------------------------------------------

--
-- Table structure for table `bobot`
--

CREATE TABLE `bobot` (
  `id` int(11) NOT NULL,
  `kode_bobot` varchar(15) NOT NULL,
  `jumlah` int(5) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `bobot`
--

INSERT INTO `bobot` (`id`, `kode_bobot`, `jumlah`, `keterangan`) VALUES
(1, 'B001', 1, 'Sangat Rendah'),
(2, 'B002', 2, 'Rendah'),
(3, 'B003', 3, 'Cukup'),
(4, 'B004', 4, 'Tinggi'),
(5, 'B005', 5, 'Sangat Tinggi');

-- --------------------------------------------------------

--
-- Table structure for table `guru`
--

CREATE TABLE `guru` (
  `id` int(11) NOT NULL,
  `nip` varchar(15) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `alamat` text DEFAULT NULL,
  `jenis_kelamin` varchar(10) DEFAULT NULL,
  `no_telp` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `guru`
--

INSERT INTO `guru` (`id`, `nip`, `nama`, `alamat`, `jenis_kelamin`, `no_telp`) VALUES
(1, '195907291980102', 'Guru B', 'Jl. Merbabu II', 'Pria', '08998916788'),
(2, '195907291980103', 'Guru C', 'Jl. Kejayaan', 'Pria', '08998916789'),
(3, '195907291980101', 'Guru A', 'Jl. Cilodong', 'Pria', '08998916787'),
(4, '195907291980105', 'Guru E', 'Jl. Kemakmuran', 'Wanita', '08998916786'),
(5, '195907291980104', 'Guru D', 'Jl. Salak', 'Wanita', '08998916784');

-- --------------------------------------------------------

--
-- Table structure for table `kriteria`
--

CREATE TABLE `kriteria` (
  `id` int(11) NOT NULL,
  `kode_kriteria` varchar(15) NOT NULL,
  `nama_kriteria` varchar(30) NOT NULL,
  `kategori` varchar(35) DEFAULT NULL,
  `bobot` int(2) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `kriteria`
--

INSERT INTO `kriteria` (`id`, `kode_kriteria`, `nama_kriteria`, `kategori`, `bobot`) VALUES
(1, 'C1', 'Attitude', 'Benefit/Keuntungan', 5),
(2, 'C2', 'Komunikasi', 'Benefit/Keuntungan', 3),
(3, 'C3', 'Disiplin', 'Benefit/Keuntungan', 4),
(4, 'C4', 'Absensi', 'Benefit/Keuntungan', 3),
(5, 'C5', 'Tanggung Jawab', 'Benefit/Keuntungan', 4);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_topsis`
--

CREATE TABLE `nilai_topsis` (
  `kode_nilai_guru` varchar(50) NOT NULL,
  `nip` varchar(15) NOT NULL,
  `kode_kriteria` varchar(15) NOT NULL,
  `angka_penilaian` int(12) NOT NULL,
  `nilai_bobot` int(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `nilai_topsis`
--

INSERT INTO `nilai_topsis` (`kode_nilai_guru`, `nip`, `kode_kriteria`, `angka_penilaian`, `nilai_bobot`) VALUES
('195703221976012C1', '195703221976012', 'C1', 80, 4),
('195703221976012C2', '195703221976012', 'C2', 80, 4),
('195703221976012C3', '195703221976012', 'C3', 80, 4),
('195703221976012C4', '195703221976012', 'C4', 80, 4),
('195703221976012C5', '195703221976012', 'C5', 80, 4),
('195705051983032C1', '195705051983032', 'C1', 88, 5),
('195705051983032C2', '195705051983032', 'C2', 77, 4),
('195705051983032C3', '195705051983032', 'C3', 66, 4),
('195705051983032C4', '195705051983032', 'C4', 88, 5),
('195705051983032C5', '195705051983032', 'C5', 90, 5),
('195706051982072C1', '195706051982072', 'C1', 70, 4),
('195706051982072C2', '195706051982072', 'C2', 70, 4),
('195706051982072C3', '195706051982072', 'C3', 70, 4),
('195706051982072C4', '195706051982072', 'C4', 70, 4),
('195706051982072C5', '195706051982072', 'C5', 70, 4),
('195907291980101C1', '195907291980101', 'C1', 80, 4),
('195907291980101C2', '195907291980101', 'C2', 80, 4),
('195907291980101C3', '195907291980101', 'C3', 90, 5),
('195907291980101C4', '195907291980101', 'C4', 80, 4),
('195907291980101C5', '195907291980101', 'C5', 60, 3),
('195907291980102C1', '195907291980102', 'C1', 80, 4),
('195907291980102C2', '195907291980102', 'C2', 80, 4),
('195907291980102C3', '195907291980102', 'C3', 80, 4),
('195907291980102C4', '195907291980102', 'C4', 60, 3),
('195907291980102C5', '195907291980102', 'C5', 80, 4),
('195907291980103C1', '195907291980103', 'C1', 80, 4),
('195907291980103C2', '195907291980103', 'C2', 80, 4),
('195907291980103C3', '195907291980103', 'C3', 60, 3),
('195907291980103C4', '195907291980103', 'C4', 60, 3),
('195907291980103C5', '195907291980103', 'C5', 80, 4),
('195907291980104C1', '195907291980104', 'C1', 60, 3),
('195907291980104C2', '195907291980104', 'C2', 80, 4),
('195907291980104C3', '195907291980104', 'C3', 60, 3),
('195907291980104C4', '195907291980104', 'C4', 60, 3),
('195907291980104C5', '195907291980104', 'C5', 80, 4),
('195907291980105C1', '195907291980105', 'C1', 80, 4),
('195907291980105C2', '195907291980105', 'C2', 80, 4),
('195907291980105C3', '195907291980105', 'C3', 90, 5),
('195907291980105C4', '195907291980105', 'C4', 60, 3),
('195907291980105C5', '195907291980105', 'C5', 60, 3),
('196208291984031C1', '196208291984031', 'C1', 90, 5),
('196208291984031C2', '196208291984031', 'C2', 80, 4),
('196208291984031C3', '196208291984031', 'C3', 70, 4),
('196208291984031C4', '196208291984031', 'C4', 60, 3),
('196208291984031C5', '196208291984031', 'C5', 50, 3);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `username` varchar(15) NOT NULL,
  `password` varchar(225) NOT NULL,
  `email` varchar(50) NOT NULL,
  `hak_akses` enum('Admin','User') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `nama`, `username`, `password`, `email`, `hak_akses`) VALUES
(1, 'Admin', 'admin', '21232f297a57a5a743894a0e4a801fc3', 'admin@admin.com', 'Admin'),
(2, 'Kepala Sekolah', 'user', 'ee11cbb19052e40b07aac0ca060c23ee', 'kepalasekolah@gmail.com', 'User');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bobot`
--
ALTER TABLE `bobot`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `guru`
--
ALTER TABLE `guru`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kriteria`
--
ALTER TABLE `kriteria`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_topsis`
--
ALTER TABLE `nilai_topsis`
  ADD PRIMARY KEY (`kode_nilai_guru`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bobot`
--
ALTER TABLE `bobot`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `guru`
--
ALTER TABLE `guru`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `kriteria`
--
ALTER TABLE `kriteria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
