-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 16, 2025 at 08:15 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `barangs`
--

CREATE TABLE `barangs` (
  `id` bigint UNSIGNED NOT NULL,
  `kode_barang` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_barang` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `stok` int NOT NULL DEFAULT '0',
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barangs`
--

INSERT INTO `barangs` (`id`, `kode_barang`, `nama_barang`, `deskripsi`, `stok`, `foto`, `created_at`, `updated_at`) VALUES
(1, 'BRG001', 'Proyektor Epson EB-X400', 'Proyektor untuk presentasi di ruang kuliah dan seminar', 6, 'barang/GfOvDQ0TZE8KfPslLdMdOyi82ibxYK0KzJVjtL2k.jpg', '2025-10-15 06:11:09', '2025-10-15 19:54:42'),
(2, 'BRG002', 'Layar Proyektor 100 inch', 'Layar putih lipat untuk mendukung penggunaan proyektor', 4, 'barang/BXnZxIJ52i7fOSTnsqqq3EpF1Z46KcDpDBbIWO0s.png', '2025-10-15 06:11:09', '2025-10-15 20:04:20'),
(3, 'BRG003', 'Spidol Whiteboard Hitam', 'Spidol warna hitam untuk papan tulis di ruang teori', 50, 'barang/SPY2FCFG4klkpKt7bqzNg0TRHEnXD5OSidGmZe1P.jpg', '2025-10-15 06:11:09', '2025-10-15 20:02:09'),
(4, 'BRG004', 'Spidol Whiteboard Merah', 'Spidol warna merah untuk keperluan mengajar', 30, 'barang/lojLDMEv9xXYoFSUJO1iucN1ZHvik6BVfJHL6HJK.jpg', '2025-10-15 06:11:09', '2025-10-15 20:09:14'),
(5, 'BRG005', 'Penghapus Papan Tulis', 'Penghapus magnetik untuk papan tulis putih', 25, 'barang/awOgzevkuBzwLN1xajnZuB3b6TEhhJscn6g2LFB9.jpg', '2025-10-15 06:11:09', '2025-10-15 01:33:30'),
(9, 'BRG009', 'Speaker Aktif Polytron', 'Speaker untuk mendukung kegiatan seminar atau kuliah umum', 3, 'barang/KpE5yrjrMdkdKRkziUhxBoY6Wi26FwPC8nxmFd5g.jpg', '2025-10-15 06:11:09', '2025-10-15 23:30:21'),
(10, 'BRG010', 'Remote AC', 'Remote kontrol untuk mengatur proyektor', 5, 'remote.jpg', '2025-10-15 06:11:09', '2025-10-15 00:26:29'),
(12, 'BRG012', 'Ruang Teori 102', 'Ruangan perkuliahan di Gedung A lantai 1', 1, 'barang/pokC10WG0TQdHnBmfm6QIGTJuaquMVdhKbNiXLIJ.jpg', '2025-10-15 06:11:09', '2025-10-15 20:09:51'),
(13, 'BRG013', 'Ruang Teori 201', 'Ruangan perkuliahan di Gedung B lantai 2', 1, 'barang/mjkbHvMV2c8vAmhpRFQu9FaVy8LmCcAX1r3Lkhwh.jpg', '2025-10-15 06:11:09', '2025-10-15 20:10:11'),
(14, 'BRG014', 'Ruang Teori 202', 'Ruangan perkuliahan di Gedung B lantai 2', 1, 'barang/ttHY8g8YdUTSqcXz1L2ZflQlrfsjgch8V6bbbVGj.jpg', '2025-10-15 06:11:09', '2025-10-15 20:10:25'),
(15, 'BRG015', 'Ruang Seminar', 'Ruangan besar untuk seminar dan sidang tugas akhir', 1, 'barang/GUoH8Fh6iDxlsMoFvVrqdXSdmFq2sqRgNGLzRGu5.jpg', '2025-10-15 06:11:09', '2025-10-15 20:10:44');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_10_15_040415_add_role_and_photo_to_users_table', 1),
(5, '2025_10_15_040541_create_barangs_table', 1),
(6, '2025_10_15_040632_create_peminjamans_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `peminjamans`
--

CREATE TABLE `peminjamans` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `barang_id` bigint UNSIGNED NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `status` enum('dipinjam','dikembalikan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dipinjam',
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjamans`
--

INSERT INTO `peminjamans` (`id`, `user_id`, `barang_id`, `tanggal_pinjam`, `tanggal_kembali`, `status`, `keterangan`, `created_at`, `updated_at`) VALUES
(31, 1, 1, '2025-10-10', '2025-10-11', 'dipinjam', 'Proyektor digunakan di Ruang Teori 101 untuk presentasi kuliah umum', '2025-10-15 06:14:33', '2025-10-15 23:31:34'),
(32, 2, 3, '2025-10-12', NULL, 'dipinjam', 'Spidol hitam digunakan untuk kegiatan mengajar di Ruang Teori 102', '2025-10-15 06:14:33', '2025-10-15 06:14:33'),
(33, 3, 5, '2025-10-12', '2025-10-13', 'dikembalikan', 'Penghapus papan tulis dipakai di Ruang Teori 201', '2025-10-15 06:14:33', '2025-10-15 06:14:33'),
(36, 2, 9, '2025-10-14', NULL, 'dipinjam', 'Speaker aktif digunakan untuk kegiatan kuliah umum di Aula', '2025-10-15 06:14:33', '2025-10-15 06:14:33'),
(37, 3, 10, '2025-10-15', NULL, 'dipinjam', 'Remote proyektor digunakan di Ruang Teori 201', '2025-10-15 06:14:33', '2025-10-15 06:14:33'),
(39, 1, 12, '2025-10-15', NULL, 'dipinjam', 'Ruang Teori 102 digunakan untuk sidang tugas akhir mahasiswa', '2025-10-15 06:14:33', '2025-10-15 06:14:33');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('R98piqkyUPEr4gon7O3991Lu3hWQf5p1LBgvu0hA', 13, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidjBmcUh5c2hSc011eVVPVkNEa3RDRnluR1g3SWVISXF5Q2NhdENxRiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9iYXJhbmdzIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTM7fQ==', 1760599230);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@example.com', NULL, '$2y$12$o9X7ghIPd9JFhsdUdnCiK.91o.awLeU4JU6L1nT/U2zTTKykAje5O', NULL, '2025-10-14 22:53:11', '2025-10-14 22:53:11'),
(2, 'Dosen Informatika', 'dosen@example.com', NULL, '$2y$10$VZVqdlvltD6itqR6YwYx5u7m9ljD1uAo1Sc2zSOhH2akpcgMR0Yya', NULL, '2025-10-15 06:13:58', '2025-10-15 06:13:58'),
(3, 'Mahasiswa TI', 'mhs@example.com', NULL, '$2y$10$VZVqdlvltD6itqR6YwYx5u7m9ljD1uAo1Sc2zSOhH2akpcgMR0Yya', NULL, '2025-10-15 06:13:58', '2025-10-15 06:13:58'),
(4, 'Petugas Lab', 'lab@example.com', NULL, '$2y$10$VZVqdlvltD6itqR6YwYx5u7m9ljD1uAo1Sc2zSOhH2akpcgMR0Yya', NULL, '2025-10-15 06:13:58', '2025-10-15 06:13:58'),
(8, 'najma', 'najma@gmail.com', NULL, '$2y$12$sZrDd9WpmHuHk31cG8zGRefMsVeBFQ.xGYAPJ/9Xx.s/SSzXvx4Xu', NULL, '2025-10-15 19:08:36', '2025-10-15 19:08:36'),
(9, 'njem', 'njem@gmail.com', NULL, '$2y$12$pF8gQ/jgdYyaSbJ/v3K9f.lRWcxECdE5dZpHKAKdlpyB1JYk2CjUC', NULL, '2025-10-15 19:24:41', '2025-10-15 19:24:41'),
(10, 'nadia', 'nadd@example.com', NULL, '$2y$12$HitlOE6/9T4P1wsKY9k4ke.oBj1464t017N8T6ZZEU.lDTkjbNKsu', NULL, '2025-10-15 19:50:04', '2025-10-15 19:50:04'),
(11, 'azzam', 'azzam@gmail.com', NULL, '$2y$12$rp5zXO7IltfWMhIEo4eMXOyFX3cohn2qNErJ5j4kKEevQizZjs12q', NULL, '2025-10-15 21:47:10', '2025-10-15 21:47:10'),
(12, 'pian', 'admin2@example.com', NULL, '$2y$12$glXpAd1k/rkOkhDcwojDAesSI6f8hIyqZE0idj7XrT4chIZrdPIHy', NULL, '2025-10-15 23:26:09', '2025-10-15 23:26:09'),
(13, 'najem', 'najem@example.com', NULL, '$2y$12$61tzhx01Ms/sC/xty8.k6ubfbsWJHd1vKMHzy36QmH1m.p.z2dFpG', NULL, '2025-10-15 23:27:38', '2025-10-15 23:27:38');

-- --------------------------------------------------------

--
-- Table structure for table `user_baru`
--

CREATE TABLE `user_baru` (
  `id` int NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barangs`
--
ALTER TABLE `barangs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `barangs_kode_barang_unique` (`kode_barang`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `peminjamans`
--
ALTER TABLE `peminjamans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peminjamans_user_id_foreign` (`user_id`),
  ADD KEY `peminjamans_barang_id_foreign` (`barang_id`);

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
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_baru`
--
ALTER TABLE `user_baru`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`name`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barangs`
--
ALTER TABLE `barangs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `peminjamans`
--
ALTER TABLE `peminjamans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `user_baru`
--
ALTER TABLE `user_baru`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `peminjamans`
--
ALTER TABLE `peminjamans`
  ADD CONSTRAINT `peminjamans_barang_id_foreign` FOREIGN KEY (`barang_id`) REFERENCES `barangs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `peminjamans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
