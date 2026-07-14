-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 09, 2026 at 02:42 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `skm_pesudukuh`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hasil_ikms`
--

CREATE TABLE `hasil_ikms` (
  `id_ikm` bigint(20) UNSIGNED NOT NULL,
  `id_responden` bigint(20) UNSIGNED NOT NULL,
  `total_nilai` int(11) NOT NULL,
  `ikm_skala4` decimal(3,2) NOT NULL,
  `ikm_skala100` decimal(5,2) NOT NULL,
  `kategori` enum('A','B','C','D') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hasil_ikms`
--

INSERT INTO `hasil_ikms` (`id_ikm`, `id_responden`, `total_nilai`, `ikm_skala4`, `ikm_skala100`, `kategori`, `created_at`, `updated_at`) VALUES
(1, 1, 34, 3.78, 94.44, 'A', '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(2, 2, 27, 3.00, 75.00, 'C', '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(3, 3, 35, 3.89, 97.22, 'A', '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(4, 4, 24, 2.67, 66.67, 'C', '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(5, 5, 36, 4.00, 100.00, 'A', '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(6, 6, 28, 3.11, 77.78, 'B', '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(7, 7, 35, 3.89, 97.22, 'A', '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(8, 8, 22, 2.44, 61.11, 'D', '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(9, 9, 36, 4.00, 100.00, 'A', '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(10, 10, 28, 3.11, 77.78, 'B', '2026-02-19 05:15:00', '2026-02-19 05:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `jawabans`
--

CREATE TABLE `jawabans` (
  `id_jawaban` bigint(20) UNSIGNED NOT NULL,
  `id_responden` bigint(20) UNSIGNED NOT NULL,
  `id_pernyataan` bigint(20) UNSIGNED NOT NULL,
  `nilai` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jawabans`
--

INSERT INTO `jawabans` (`id_jawaban`, `id_responden`, `id_pernyataan`, `nilai`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 4, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(2, 1, 2, 4, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(3, 1, 3, 3, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(4, 1, 4, 4, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(5, 1, 5, 4, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(6, 1, 6, 4, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(7, 1, 7, 3, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(8, 1, 8, 4, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(9, 1, 9, 4, '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(10, 2, 1, 3, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(11, 2, 2, 3, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(12, 2, 3, 2, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(13, 2, 4, 4, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(14, 2, 5, 3, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(15, 2, 6, 3, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(16, 2, 7, 4, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(17, 2, 8, 2, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(18, 2, 9, 3, '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(19, 3, 1, 4, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(20, 3, 2, 4, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(21, 3, 3, 4, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(22, 3, 4, 4, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(23, 3, 5, 3, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(24, 3, 6, 4, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(25, 3, 7, 4, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(26, 3, 8, 4, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(27, 3, 9, 4, '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(28, 4, 1, 2, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(29, 4, 2, 3, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(30, 4, 3, 2, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(31, 4, 4, 3, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(32, 4, 5, 2, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(33, 4, 6, 3, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(34, 4, 7, 4, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(35, 4, 8, 2, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(36, 4, 9, 3, '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(37, 5, 1, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(38, 5, 2, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(39, 5, 3, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(40, 5, 4, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(41, 5, 5, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(42, 5, 6, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(43, 5, 7, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(44, 5, 8, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(45, 5, 9, 4, '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(46, 6, 1, 3, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(47, 6, 2, 3, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(48, 6, 3, 3, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(49, 6, 4, 3, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(50, 6, 5, 3, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(51, 6, 6, 3, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(52, 6, 7, 4, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(53, 6, 8, 3, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(54, 6, 9, 3, '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(55, 7, 1, 4, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(56, 7, 2, 4, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(57, 7, 3, 4, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(58, 7, 4, 4, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(59, 7, 5, 3, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(60, 7, 6, 4, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(61, 7, 7, 4, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(62, 7, 8, 4, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(63, 7, 9, 4, '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(64, 8, 1, 2, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(65, 8, 2, 3, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(66, 8, 3, 2, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(67, 8, 4, 3, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(68, 8, 5, 2, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(69, 8, 6, 2, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(70, 8, 7, 3, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(71, 8, 8, 2, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(72, 8, 9, 3, '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(73, 9, 1, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(74, 9, 2, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(75, 9, 3, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(76, 9, 4, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(77, 9, 5, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(78, 9, 6, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(79, 9, 7, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(80, 9, 8, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(81, 9, 9, 4, '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(82, 10, 1, 3, '2026-02-19 05:15:00', '2026-02-19 05:15:00'),
(83, 10, 2, 3, '2026-02-19 05:15:00', '2026-02-19 05:15:00'),
(84, 10, 3, 3, '2026-02-19 05:15:00', '2026-02-19 05:15:00'),
(85, 10, 4, 3, '2026-02-19 05:15:00', '2026-02-19 05:15:00'),
(86, 10, 5, 3, '2026-02-19 05:15:00', '2026-02-19 05:15:00'),
(87, 10, 6, 3, '2026-02-19 05:15:00', '2026-02-19 05:15:00'),
(88, 10, 7, 4, '2026-02-19 05:15:00', '2026-02-19 05:15:00'),
(89, 10, 8, 3, '2026-02-19 05:15:00', '2026-02-19 05:15:00'),
(90, 10, 9, 3, '2026-02-19 05:15:00', '2026-02-19 05:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2026_03_02_044524_create_respondens_table', 1),
(6, '2026_03_02_044530_create_pernyataans_table', 1),
(7, '2026_03_02_044542_create_jawabans_table', 1),
(8, '2026_03_02_044548_create_hasil_ikms_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pernyataans`
--

CREATE TABLE `pernyataans` (
  `id_pernyataan` bigint(20) UNSIGNED NOT NULL,
  `pernyataan` varchar(255) NOT NULL,
  `aspek` enum('Kesesuaian Persyaratan','Kemudahan Prosedur','Kecepatan Pelayanan','Kewajaran Biaya','Kesesuaian Produk','Kompetensi Petugas','Perilaku Petugas','Kualitas Sarana','Penanganan Pengaduan') NOT NULL,
  `opsi_a` varchar(255) NOT NULL,
  `opsi_b` varchar(255) NOT NULL,
  `opsi_c` varchar(255) NOT NULL,
  `opsi_d` varchar(255) NOT NULL,
  `urutan` int(11) NOT NULL,
  `id_user` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pernyataans`
--

INSERT INTO `pernyataans` (`id_pernyataan`, `pernyataan`, `aspek`, `opsi_a`, `opsi_b`, `opsi_c`, `opsi_d`, `urutan`, `id_user`, `created_at`, `updated_at`) VALUES
(1, 'Bagaimana pendapat saudara tentang kesesuaian persyaratan pelayanan dengan jenis pelayanannya', 'Kesesuaian Persyaratan', 'Sangat sesuai', 'Sesuai', 'Kurang sesuai', 'Tidak sesuai', 1, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49'),
(2, 'Bagaimana pemahaman Saudara tentang kemudahan prosedur pelayanan di unit ini', 'Kemudahan Prosedur', 'Sangat mudah', 'Mudah', 'Kurang mudah', 'Tidak mudah', 2, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49'),
(3, 'Bagaimana pendapat Saudara tentang kecepatan waktu dalam memberikan pelayanan', 'Kecepatan Pelayanan', 'Sangat cepat', 'Cepat', 'Kurang cepat', 'Tidak cepat', 3, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49'),
(4, 'Bagaimana pendapat Saudara tentang kewajaran biaya/tarif dalam pelayanan', 'Kewajaran Biaya', 'Gratis', 'Murah', 'Cukup mahal', 'Sangat mahal', 4, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49'),
(5, 'Bagaimana pendapat Saudara tentang kesesuaian produk pelayanan antara yang tercantum dalam standar pelayanan dengan hasil yang diberikan', 'Kesesuaian Produk', 'Sangat sesuai', 'Sesuai', 'Kurang sesuai', 'Tidak sesuai', 5, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49'),
(6, 'Bagaimana pendapat Saudara tentang kompetensi/kemampuan petugas dalam pelayanan', 'Kompetensi Petugas', 'Sangat kompeten', 'Kompeten', 'Kurang kompeten', 'Tidak kompeten', 6, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49'),
(7, 'Bagaimana pendapat saudara perilaku petugas dalam pelayanan terkait kesopanan dan keramahan', 'Perilaku Petugas', 'Sangat sopan dan ramah', 'Sopan dan ramah', 'Kurang sopan dan ramah', 'Tidak sopan dan ramah', 7, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49'),
(8, 'Bagaimana pendapat Saudara tentang kualitas sarana dan prasarana', 'Kualitas Sarana', 'Sangat Baik', 'Baik', 'Cukup', 'Buruk', 8, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49'),
(9, 'Bagaimana pendapat Saudara tentang penanganan pengaduan pengguna layanan', 'Penanganan Pengaduan', 'Dikelola dengan baik', 'Berfungsi kurang maksimal', 'Ada tetapi tidak berfungsi', 'Tidak ada', 9, 1, '2026-03-07 08:47:49', '2026-03-07 08:47:49');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `respondens`
--

CREATE TABLE `respondens` (
  `id_responden` bigint(20) UNSIGNED NOT NULL,
  `nomor` varchar(255) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `pendidikan` varchar(255) NOT NULL,
  `pekerjaan` varchar(255) NOT NULL,
  `layanan` varchar(255) NOT NULL,
  `kritik_saran` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `respondens`
--

INSERT INTO `respondens` (`id_responden`, `nomor`, `jenis_kelamin`, `pendidikan`, `pekerjaan`, `layanan`, `kritik_saran`, `created_at`, `updated_at`) VALUES
(1, '00120251001', 'L', 'S1', 'PNS', 'KTP', 'Pelayanan cukup baik', '2025-10-05 02:30:00', '2025-10-05 02:30:00'),
(2, '00220251015', 'P', 'SMA', 'Swasta', 'Akta', 'Mohon ditingkatkan kecepatannya', '2025-10-15 07:20:00', '2025-10-15 07:20:00'),
(3, '00320251102', 'L', 'S2', 'Dosen', 'SKCK', 'Pelayanan memuaskan', '2025-11-02 03:15:00', '2025-11-02 03:15:00'),
(4, '00420251120', 'P', 'SMA', 'Wirausaha', 'KK', 'Fasilitas perlu diperbaiki', '2025-11-20 04:45:00', '2025-11-20 04:45:00'),
(5, '00520251203', 'L', 'S1', 'PNS', 'KTP', 'Sangat baik', '2025-12-03 01:30:00', '2025-12-03 01:30:00'),
(6, '00620251218', 'P', 'SMP', 'Petani', 'Surat Keterangan', 'Tolong ditambah kursi tunggu', '2025-12-18 06:10:00', '2025-12-18 06:10:00'),
(7, '00720260107', 'L', 'S1', 'Swasta', 'IMB', 'Proses cepat', '2026-01-07 02:00:00', '2026-01-07 02:00:00'),
(8, '00820260122', 'P', 'D3', 'Bidan', 'Akta', 'Petugas ramah', '2026-01-22 08:30:00', '2026-01-22 08:30:00'),
(9, '00920260205', 'L', 'SMA', 'Wirausaha', 'SKCK', 'Cukup baik', '2026-02-05 03:45:00', '2026-02-05 03:45:00'),
(10, '01020260219', 'P', 'S1', 'Guru', 'KTP', 'Tambah loket pelayanan', '2026-02-19 05:15:00', '2026-02-19 05:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `no_wa` varchar(255) NOT NULL,
  `alamat` text NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `nama`, `no_wa`, `alamat`, `email`, `password`, `created_at`, `updated_at`) VALUES
(1, 'Admin Utama', '081234567890', 'Kantor Desa Pesudukuh', 'admin@desa.id', '$2y$12$ltWQiQndFtmJZ0NmAIrZMukLvBPDWrIT8pcsaD.qir8xoSE4qMFdO', '2026-03-07 08:47:42', '2026-03-07 08:47:42'),
(2, 'Petugas Survei', '081234567891', 'Dusun Krajan, Desa Pesudukuh', 'petugas@desa.id', '$2y$12$M.Zy4/x2fXfZM2WgJlcRSO5Dnjo8x7uS.Gj5uXfC9lQq7I6WlJ2fi', '2026-03-07 08:47:42', '2026-03-07 08:47:42');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `hasil_ikms`
--
ALTER TABLE `hasil_ikms`
  ADD PRIMARY KEY (`id_ikm`),
  ADD KEY `hasil_ikms_id_responden_foreign` (`id_responden`);

--
-- Indexes for table `jawabans`
--
ALTER TABLE `jawabans`
  ADD PRIMARY KEY (`id_jawaban`),
  ADD KEY `jawabans_id_responden_foreign` (`id_responden`),
  ADD KEY `jawabans_id_pernyataan_foreign` (`id_pernyataan`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pernyataans`
--
ALTER TABLE `pernyataans`
  ADD PRIMARY KEY (`id_pernyataan`),
  ADD KEY `pernyataans_id_user_foreign` (`id_user`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `respondens`
--
ALTER TABLE `respondens`
  ADD PRIMARY KEY (`id_responden`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hasil_ikms`
--
ALTER TABLE `hasil_ikms`
  MODIFY `id_ikm` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jawabans`
--
ALTER TABLE `jawabans`
  MODIFY `id_jawaban` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pernyataans`
--
ALTER TABLE `pernyataans`
  MODIFY `id_pernyataan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `respondens`
--
ALTER TABLE `respondens`
  MODIFY `id_responden` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `hasil_ikms`
--
ALTER TABLE `hasil_ikms`
  ADD CONSTRAINT `hasil_ikms_id_responden_foreign` FOREIGN KEY (`id_responden`) REFERENCES `respondens` (`id_responden`) ON DELETE CASCADE;

--
-- Constraints for table `jawabans`
--
ALTER TABLE `jawabans`
  ADD CONSTRAINT `jawabans_id_pernyataan_foreign` FOREIGN KEY (`id_pernyataan`) REFERENCES `pernyataans` (`id_pernyataan`) ON DELETE CASCADE,
  ADD CONSTRAINT `jawabans_id_responden_foreign` FOREIGN KEY (`id_responden`) REFERENCES `respondens` (`id_responden`) ON DELETE CASCADE;

--
-- Constraints for table `pernyataans`
--
ALTER TABLE `pernyataans`
  ADD CONSTRAINT `pernyataans_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
