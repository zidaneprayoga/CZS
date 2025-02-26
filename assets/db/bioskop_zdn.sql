-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 26, 2025 at 02:59 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bioskop_zdn`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `email`, `name`, `password`, `created_at`) VALUES
(13, 'arkanabizar330@gmail.com', 'zdn', '$2y$10$qKF1UHwjxuFa/tzB5eUTWO.Kzr6kYcjBtPiwUJdp2RTvdvKOMtmMu', '2025-02-20 02:44:31');

-- --------------------------------------------------------

--
-- Table structure for table `akun_mall`
--

CREATE TABLE `akun_mall` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(231) NOT NULL,
  `nama_mall` varchar(255) NOT NULL,
  `nik` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `akun_mall`
--

INSERT INTO `akun_mall` (`id`, `email`, `password`, `nama_mall`, `nik`) VALUES
(2, 'hidayahfajar157@gmail.com', '$2y$10$N1VfuNScz0LU8m3QglARD.PS.VXxQPAFmcDa0o5wSNU4FQi1zz.vy', 'mall kalimanggis', '123');

-- --------------------------------------------------------

--
-- Table structure for table `film`
--

CREATE TABLE `film` (
  `id` int(11) NOT NULL,
  `poster` varchar(255) NOT NULL,
  `banner` varchar(255) NOT NULL,
  `trailer` varchar(231) NOT NULL,
  `nama_film` varchar(231) NOT NULL,
  `judul` longtext NOT NULL,
  `total_menit` varchar(231) NOT NULL,
  `usia` varchar(231) NOT NULL,
  `genre` varchar(231) NOT NULL,
  `dimensi` varchar(231) NOT NULL,
  `Producer` varchar(231) NOT NULL,
  `Director` varchar(231) NOT NULL,
  `Writer` varchar(231) NOT NULL,
  `Cast` varchar(231) NOT NULL,
  `Distributor` varchar(231) NOT NULL,
  `harga` varchar(231) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `film`
--

INSERT INTO `film` (`id`, `poster`, `banner`, `trailer`, `nama_film`, `judul`, `total_menit`, `usia`, `genre`, `dimensi`, `Producer`, `Director`, `Writer`, `Cast`, `Distributor`, `harga`) VALUES
(9, 'uploads/poster/WhatsApp Image 2025-02-23 at 17.27.55.jpeg', 'uploads/banner/WhatsApp Image 2025-02-23 at 17.27.55 (1).jpeg', 'uploads/trailer/WhatsApp Video 2025-02-24 at 09.32.07.mp4', 'Five Night At Freddy', 'Seraaammm', '120', '17', 'Horror, Thriller, ', '3D', 'Opah', 'Atok', 'Muthu', 'Jarjit', 'Zdn', '200000'),
(11, 'uploads/poster/upinipinposter.jpg', 'uploads/banner/upinipinbanner.jpg', 'uploads/trailer/WhatsApp Video 2025-02-24 at 17.48.30 (1).mp4', 'Upin&Ipin Keris Siamang Tunggal', 'Upin&Ipin dengan ceritanya', '100', 'SU', 'Adventure, Epic, ', '3D', 'Rival', 'Yoga', 'mail', 'Jarjit', 'fizi', '50000'),
(12, 'uploads/poster/WhatsApp Image 2025-02-24 at 18.23.22.jpeg', 'uploads/banner/WhatsApp Image 2025-02-24 at 18.23.21.jpeg', 'uploads/trailer/WhatsApp Video 2025-02-24 at 18.25.58.mp4', 'Agak Laen', 'Seraaammm Lucu', '120', 'SU', 'Comedy, Horror, ', '3D', 'Opah', 'Atok', 'Ibon', 'Fajar', 'ZIdan', '50000');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_film`
--

CREATE TABLE `jadwal_film` (
  `id` int(11) NOT NULL,
  `mall_id` int(11) NOT NULL,
  `film_id` int(11) NOT NULL,
  `studio` varchar(231) NOT NULL,
  `jam_tayang_1` time NOT NULL,
  `jam_tayang_2` time NOT NULL,
  `jam_tayang_3` time NOT NULL,
  `tanggal_tayang` date NOT NULL,
  `tanggal_akhir_tayang` date NOT NULL,
  `total_menit` varchar(231) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jadwal_film`
--

INSERT INTO `jadwal_film` (`id`, `mall_id`, `film_id`, `studio`, `jam_tayang_1`, `jam_tayang_2`, `jam_tayang_3`, `tanggal_tayang`, `tanggal_akhir_tayang`, `total_menit`) VALUES
(6, 2, 9, 'Studio 1', '12:54:00', '15:57:00', '20:57:00', '2025-02-24', '2025-02-28', '120'),
(8, 2, 11, 'Studio 2', '13:00:00', '15:00:00', '20:00:00', '2025-02-28', '2025-03-28', '100'),
(9, 2, 12, 'Studio 3', '14:32:00', '18:33:00', '20:30:00', '2025-02-24', '2025-03-27', '120');

-- --------------------------------------------------------

--
-- Table structure for table `seats`
--

CREATE TABLE `seats` (
  `id` int(11) NOT NULL,
  `mall_name` varchar(255) NOT NULL,
  `seat_number` varchar(10) NOT NULL,
  `status` enum('available','occupied') NOT NULL,
  `film_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seats`
--

INSERT INTO `seats` (`id`, `mall_name`, `seat_number`, `status`, `film_name`) VALUES
(21, 'mall kalimanggis', 'H10', 'occupied', 'Five Night At Freddy'),
(22, 'mall kalimanggis', 'A4', 'occupied', 'Five Night At Freddy'),
(23, 'mall kalimanggis', 'H10', 'occupied', 'Agak Laen'),
(24, 'mall kalimanggis', 'F10', 'occupied', 'Five Night At Freddy'),
(25, 'mall kalimanggis', 'A8', 'occupied', 'Five Night At Freddy'),
(26, 'mall kalimanggis', 'A9', 'occupied', 'Five Night At Freddy'),
(27, 'mall kalimanggis', 'A2', 'occupied', 'Five Night At Freddy'),
(28, 'mall kalimanggis', 'A3', 'occupied', 'Five Night At Freddy'),
(29, 'mall kalimanggis', 'A7', 'occupied', 'Five Night At Freddy'),
(30, 'mall kalimanggis', 'B1', 'occupied', 'Five Night At Freddy'),
(31, 'mall kalimanggis', 'B2', 'occupied', 'Five Night At Freddy');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `order_id` varchar(50) NOT NULL,
  `status` varchar(20) NOT NULL,
  `payment_type` varchar(20) NOT NULL,
  `amount` int(11) NOT NULL,
  `transaction_time` datetime NOT NULL,
  `username` varchar(250) NOT NULL,
  `seat_number` varchar(250) NOT NULL,
  `nama_film` varchar(231) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `order_id`, `status`, `payment_type`, `amount`, `transaction_time`, `username`, `seat_number`, `nama_film`) VALUES
(1, 'TIX1740215954', 'settlement', 'qris', 200000, '2025-02-22 16:19:23', 'arkanabizar330@gmail.com', 'A7', 'Upin&Ipin Keris Siamang Tunggal'),
(2, 'TIX1740216310', 'settlement', 'qris', 400000, '2025-02-22 16:25:16', 'arkanabizar330@gmail.com', 'A1,A2', 'Upin&Ipin Keris Siamang Tunggal'),
(3, 'TIX1740218002', 'pending', 'qris', 200000, '2025-02-22 16:53:35', 'arkanabizar330@gmail.com', 'B10', 'Upin&Ipin Keris Siamang Tunggal'),
(4, 'TIX1740300725', 'settlement', 'qris', 200000, '2025-02-23 15:52:11', 'arkanabizar330@gmail.com', 'C10', 'Upin&Ipin Keris Siamang Tunggal'),
(5, 'TIX1740300922', 'settlement', 'qris', 200000, '2025-02-23 15:55:29', 'arkanabizar330@gmail.com', 'H7', 'Upin&Ipin Keris Siamang Tunggal'),
(6, 'TIX1740361371', 'pending', 'qris', 120000, '2025-02-24 08:42:54', 'arkanabizar330@gmail.com', 'E6', 'Upin&Ipin:Keris Siamang Tunggal'),
(7, 'TIX1740361415', 'pending', 'qris', 120000, '2025-02-24 08:43:41', 'arkanabizar330@gmail.com', 'F10', 'Upin&Ipin:Keris Siamang Tunggal'),
(8, 'TIX1740361546', 'settlement', 'qris', 120000, '2025-02-24 08:47:01', 'arkanabizar330@gmail.com', 'H3', 'Upin&Ipin:Keris Siamang Tunggal'),
(9, 'TIX1740362850', 'settlement', 'qris', 120000, '2025-02-24 09:07:35', 'dmanalu787@gmail.com', 'F2', 'Upin&Ipin:Keris Siamang Tunggal'),
(10, 'TIX1740362942', 'settlement', 'qris', 120000, '2025-02-24 09:09:12', 'dmanalu787@gmail.com', 'B2', 'Upin&Ipin:Keris Siamang Tunggal'),
(11, 'TIX1740363059', 'settlement', 'qris', 120000, '2025-02-24 09:11:03', 'arkanabizar330@gmail.com', 'E7', 'Upin&Ipin:Keris Siamang Tunggal'),
(12, 'TIX1740365279', 'settlement', 'qris', 120000, '2025-02-24 09:48:06', 'arkanabizar330@gmail.com', 'A4', 'Five Night At Freddy'),
(13, 'TIX1740365718', 'settlement', 'qris', 120000, '2025-02-24 09:55:22', 'arkanabizar330@gmail.com', 'H10', 'Five Night At Freddy'),
(14, 'TIX1740366923', 'settlement', 'qris', 120000, '2025-02-24 10:15:28', 'arkanabizar330@gmail.com', 'H1', 'Five Night At Freddy'),
(15, 'TIX1740367535', 'settlement', 'qris', 120000, '2025-02-24 10:25:38', 'arkanabizar330@gmail.com', 'H10', 'Five Night At Freddy'),
(16, 'TIX1740372869', 'settlement', 'qris', 200000, '2025-02-24 11:54:36', 'arkanabizar330@gmail.com', 'A4', 'Five Night At Freddy'),
(17, 'TIX1740396821', 'settlement', 'qris', 50000, '2025-02-24 18:33:49', 'arkanabizar330@gmail.com', 'H10', 'Agak Laen'),
(18, 'TIX1740452396', 'settlement', 'qris', 200000, '2025-02-25 10:00:07', 'arkanabizar330@gmail.com', 'F10', 'Five Night At Freddy'),
(19, 'TIX1740457040', 'settlement', 'qris', 400000, '2025-02-25 11:17:30', 'dmanalu787@gmail.com', 'A8,A9', 'Five Night At Freddy'),
(20, 'TIX1740462784', 'settlement', 'qris', 400000, '2025-02-25 12:53:10', 'arkanabizar330@gmail.com', 'B1,B2', 'Five Night At Freddy');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `name`, `password`, `created_at`) VALUES
(8, 'arkanabizar330@gmail.com', 'zaki', '$2y$10$f3lFTJTmNVWLwjIJI/ebQuvjLJoZkQk4eWVu2OFZR.2MHEYtldjoG', '2025-02-22 07:46:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `akun_mall`
--
ALTER TABLE `akun_mall`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `film`
--
ALTER TABLE `film`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jadwal_film`
--
ALTER TABLE `jadwal_film`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seats`
--
ALTER TABLE `seats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `akun_mall`
--
ALTER TABLE `akun_mall`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `film`
--
ALTER TABLE `film`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `jadwal_film`
--
ALTER TABLE `jadwal_film`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `seats`
--
ALTER TABLE `seats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
