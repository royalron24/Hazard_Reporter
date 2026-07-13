-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 13, 2026 at 05:56 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hazard_reporter_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `hazards`
--

CREATE TABLE `hazards` (
  `id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `location_name` text NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `report_date` date NOT NULL,
  `report_time` time NOT NULL,
  `device_info` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hazards`
--

INSERT INTO `hazards` (`id`, `user_name`, `category`, `description`, `location_name`, `latitude`, `longitude`, `report_date`, `report_time`, `device_info`, `created_at`) VALUES
(1, 'Anis Amira', 'Road Hazards', 'Pothole near UiTM Arau gate.', 'Kafe Mangga, Uitm Arau, 02600 Arau, Perlis, Malaysia', 6.4521383, 100.2777983, '0000-00-00', '06:03:00', 'Google Android SDK built for x86', '2026-07-05 18:03:36'),
(2, 'Anis Amira', 'Environmental Hazards', 'Drainage is clogged with rubbish, causing water overflow after heavy rain', 'Kafe Mangga, Uitm Arau, 02600 Arau, Perlis, Malaysia', 6.4521383, 100.2777983, '2026-07-05', '06:07:00', 'Google Android SDK built for x86', '2026-07-05 18:09:52'),
(3, 'Anis Amira', 'Building Hazards', 'Cracks were found on the building wall near the entrance.', 'Kafe Mangga, Uitm Arau, 02600 Arau, Perlis, Malaysia', 6.4521383, 100.2777983, '2026-07-05', '06:09:00', 'Google Android SDK built for x86', '2026-07-05 18:11:04'),
(4, 'Anis Amira', 'Road Hazards', 'Road surface is cracked and uneven.', 'Kafe Mangga, Uitm Arau, 02600 Arau, Perlis, Malaysia', 6.4521383, 100.2777983, '2026-07-06', '02:23:37', 'Google Android SDK built for x86', '2026-07-05 18:23:37'),
(5, 'Anis Amira', 'Building Hazards', 'Loose ceiling panel at the building entrance.', '10, Jalan Taman Damai 1, Taman Damai, 09400 Padang Serai, Kedah, Malaysia', 5.5125067, 100.55564, '2026-07-06', '15:51:57', 'Google Android SDK built for x86', '2026-07-06 07:51:57'),
(6, 'Amirah Syafiqah', 'Building Hazards', 'Loose ceiling panel at the building entrance.', '10, Jalan Taman Damai 1, Taman Damai, 09400 Padang Serai, Kedah, Malaysia', 5.5125067, 100.55564, '2026-07-06', '15:58:10', 'Google Android SDK built for x86', '2026-07-06 07:58:10'),
(7, 'Amirah Syafiqah', 'Environmental Hazards', 'Drainage is clogged with rubbish.', 'FHRG+J9, 09010 Padang Serai, Kedah, Malaysia', 5.5172333, 100.5341717, '2026-07-06', '20:44:17', 'Google Android SDK built for x86', '2026-07-06 12:44:17'),
(8, 'Aina Batrisyia', 'Road Hazards', 'Large pothole on the road causing danger to motorists.', '16, Jalan Sekolah Derma, Pusat Bandar Kangar, 01000 Kangar, Perlis, Malaysia', 6.4422933, 100.191295, '2026-07-07', '00:21:35', 'Google Android SDK built for x86', '2026-07-06 16:21:35'),
(9, 'Nazirul Najmi', 'Environmental Hazards', 'Illegal dumping of waste near the roadside.', '122, Jalan Kuala Ketil, Kampung Sungai Tongka, 08000 Sungai Petani, Kedah, Malaysia', 5.6386233, 100.49339, '2026-07-07', '00:23:54', 'Google Android SDK built for x86', '2026-07-06 16:23:54'),
(10, 'Anis Amira', 'Road Hazards', 'road problem', '122, Jalan Kuala Ketil, Kampung Sungai Tongka, 08000 Sungai Petani, Kedah, Malaysia', 5.6386233, 100.49339, '2026-07-08', '20:17:37', 'Google Android SDK built for x86', '2026-07-08 12:17:37'),
(11, 'Aina Batrisyia', 'Road Hazards', 'a tree is flooded due to continuous rainfall', 'Jalan Sungai Padang-sungai Bahru, Kampung Sungai Padang, 02700 Simpang Ampat, Perlis, Malaysia', 6.3194852, 100.1717065, '2026-07-13', '00:35:00', 'OPPO CPH2483', '2026-07-12 16:35:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_picture` varchar(255) DEFAULT 'default.png',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `profile_picture`, `created_at`) VALUES
(1, 'Anis Amira', 'anis@gmail.com', '123456', 'anis.jpeg', '2026-07-05 14:01:39'),
(2, 'Amirah Syafiqah', 'amirah@gmail.com', '123456', 'amirah.jpg', '2026-07-06 07:57:05'),
(3, 'Aina Batrisyia', 'aina@gmail.com', '123456', 'isha.jpeg', '2026-07-06 16:18:15'),
(4, 'Nazirul Najmi', 'ron@gmail.com', '123456', 'ron.jpeg', '2026-07-06 16:18:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `hazards`
--
ALTER TABLE `hazards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `hazards`
--
ALTER TABLE `hazards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
