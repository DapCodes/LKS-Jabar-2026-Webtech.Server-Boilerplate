-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 01, 2026 at 05:00 AM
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
-- Database: `db-dump_lks`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `money_lover_categories`
--

CREATE TABLE `money_lover_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `color` varchar(7) DEFAULT NULL,
  `type` enum('EXPENSE','INCOME') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `money_lover_categories`
--

INSERT INTO `money_lover_categories` (`id`, `name`, `icon`, `color`, `type`, `created_at`, `updated_at`) VALUES
(1, 'Salary', '💼', '#00B894', 'INCOME', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(2, 'Incoming Transfer', '⬇', '#00B894', 'INCOME', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(3, 'Bonus', '🎁', '#6C5CE7', 'INCOME', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(4, 'Investment Return', '📈', '#0984E3', 'INCOME', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(5, 'Freelance', '💻', '#00CEC9', 'INCOME', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(6, 'Outgoing Transfer', '⬆', '#D63031', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(7, 'Food & Drinks', '🍔', '#E17055', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(8, 'Transportation', '🚗', '#FDCB6E', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(9, 'Shopping', '🛒', '#A29BFE', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(10, 'Entertainment', '🎮', '#FD79A8', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(11, 'Health', '💊', '#55EFC4', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(12, 'Education', '📚', '#74B9FF', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(13, 'Groceries', '🛍', '#55EFC4', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(14, 'Bills & Utilities', '🧾', '#B2BEC3', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(15, 'Rent', '🏠', '#636E72', 'EXPENSE', '2026-06-01 03:00:15', '2026-06-01 03:00:15');

-- --------------------------------------------------------

--
-- Table structure for table `money_lover_currencies`
--

CREATE TABLE `money_lover_currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `symbol` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `money_lover_currencies`
--

INSERT INTO `money_lover_currencies` (`id`, `name`, `symbol`, `code`, `created_at`, `updated_at`) VALUES
(1, 'Indonesian Rupiah', 'Rp', 'IDR', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(2, 'US Dollar', '$', 'USD', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(3, 'Euro', '€', 'EUR', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(4, 'Japanese Yen', '¥', 'JPY', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(5, 'Singapore Dollar', 'S$', 'SGD', '2026-06-01 03:00:15', '2026-06-01 03:00:15');

-- --------------------------------------------------------

--
-- Table structure for table `money_lover_transactions`
--

CREATE TABLE `money_lover_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `wallet_id` bigint(20) UNSIGNED NOT NULL,
  `amount` bigint(20) UNSIGNED NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `money_lover_transactions`
--

INSERT INTO `money_lover_transactions` (`id`, `category_id`, `wallet_id`, `amount`, `note`, `date`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 5000000, 'Gaji bulan Juli', '2025-07-01', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(2, 3, 1, 1000000, 'Bonus proyek', '2025-07-05', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(3, 2, 1, 500000, 'Transfer dari Siti', '2025-07-10', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(4, 7, 1, 50000, 'Starbucks', '2025-07-31', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(5, 7, 1, 35000, 'McD lunch', '2025-07-28', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(6, 8, 1, 25000, 'Grab to office', '2025-07-27', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(7, 13, 1, 150000, 'Belanja Indomaret', '2025-07-25', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(8, 9, 1, 200000, 'Beli baju', '2025-07-20', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(9, 14, 1, 100000, 'Bayar listrik', '2025-07-15', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(10, 11, 1, 75000, 'Obat apotek', '2025-07-12', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(11, 1, 2, 8000000, 'Gaji transfer ke bank', '2025-07-01', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(12, 4, 2, 2500000, 'Dividen reksa dana', '2025-07-03', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(13, 6, 2, 500000, 'Transfer ke Cash', '2025-07-10', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(14, 15, 2, 2000000, 'Bayar kos bulan Juli', '2025-07-02', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(15, 14, 2, 350000, 'Bayar internet', '2025-07-05', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(16, 12, 2, 500000, 'Kursus online', '2025-07-08', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(17, 10, 2, 150000, 'Netflix & Spotify', '2025-07-09', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(18, 5, 3, 200, 'Freelance design', '2025-07-15', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(19, 5, 3, 350, 'Freelance dev project', '2025-07-20', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(20, 6, 3, 100, 'Transfer to IDR', '2025-07-22', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(21, 1, 4, 4500000, 'Gaji Juli', '2025-07-01', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(22, 7, 4, 45000, 'Makan siang warteg', '2025-07-15', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(23, 8, 4, 20000, 'Ongkos angkot', '2025-07-16', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(24, 13, 4, 200000, 'Belanja mingguan', '2025-07-18', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(25, 1, 5, 1000000, 'Tabungan bulanan', '2025-07-01', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(26, 4, 5, 300000, 'Bunga tabungan', '2025-07-31', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(27, 1, 6, 6000000, 'Gaji Juli', '2025-07-01', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(28, 5, 6, 1500000, 'Project freelance', '2025-07-10', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(29, 7, 6, 80000, 'Makan di restoran', '2025-07-14', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(30, 9, 6, 300000, 'Belanja online Shopee', '2025-07-17', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(31, 10, 6, 100000, 'Bioskop', '2025-07-19', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(32, 11, 6, 120000, 'Cek kesehatan', '2025-07-21', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(33, 1, 7, 7500000, 'Gaji Juli', '2025-07-01', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(34, 14, 7, 450000, 'Bayar BPJS', '2025-07-05', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(35, 15, 7, 2500000, 'Bayar sewa apartemen', '2025-07-03', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(36, 8, 7, 500000, 'Bensin + tol sebulan', '2025-07-07', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(37, 2, 8, 500000, 'Top up e-wallet', '2025-07-01', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(38, 7, 8, 35000, 'GoFood order', '2025-07-10', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(39, 8, 8, 15000, 'Gojek ride', '2025-07-11', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(40, 13, 8, 85000, 'Alfamart', '2025-07-13', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(41, 2, 8, 300000, 'Top up lagi', '2025-07-20', '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(42, 9, 8, 199000, 'Tokopedia', '2025-07-22', '2026-06-01 03:00:15', '2026-06-01 03:00:15');

-- --------------------------------------------------------

--
-- Table structure for table `money_lover_wallets`
--

CREATE TABLE `money_lover_wallets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `money_lover_wallets`
--

INSERT INTO `money_lover_wallets` (`id`, `user_id`, `currency_id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 'Cash IDR', '2026-06-01 03:00:15', '2026-06-01 03:00:15', NULL),
(2, 1, 1, 'Bank BCA', '2026-06-01 03:00:15', '2026-06-01 03:00:15', NULL),
(3, 1, 2, 'USD Wallet', '2026-06-01 03:00:15', '2026-06-01 03:00:15', NULL),
(4, 2, 1, 'Dompet', '2026-06-01 03:00:15', '2026-06-01 03:00:15', NULL),
(5, 2, 1, 'Tabungan', '2026-06-01 03:00:15', '2026-06-01 03:00:15', NULL),
(6, 3, 1, 'Cash', '2026-06-01 03:00:15', '2026-06-01 03:00:15', NULL),
(7, 4, 1, 'Bank Mandiri', '2026-06-01 03:00:15', '2026-06-01 03:00:15', NULL),
(8, 5, 1, 'E-Wallet', '2026-06-01 03:00:15', '2026-06-01 03:00:15', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Budi', 'budi@webtech.id', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(2, 'Siti', 'siti@webtech.id', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(3, 'Dedi', 'dedi@webtech.id', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(4, 'Rizky', 'rizky@webtech.id', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-06-01 03:00:15', '2026-06-01 03:00:15'),
(5, 'Andini', 'andini@webtech.id', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-06-01 03:00:15', '2026-06-01 03:00:15');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `money_lover_categories`
--
ALTER TABLE `money_lover_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `money_lover_currencies`
--
ALTER TABLE `money_lover_currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `currencies_code_unique` (`code`);

--
-- Indexes for table `money_lover_transactions`
--
ALTER TABLE `money_lover_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_transactions_category` (`category_id`),
  ADD KEY `fk_transactions_wallet` (`wallet_id`);

--
-- Indexes for table `money_lover_wallets`
--
ALTER TABLE `money_lover_wallets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_wallets_user` (`user_id`),
  ADD KEY `fk_wallets_currency` (`currency_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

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
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `money_lover_categories`
--
ALTER TABLE `money_lover_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `money_lover_currencies`
--
ALTER TABLE `money_lover_currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `money_lover_transactions`
--
ALTER TABLE `money_lover_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `money_lover_wallets`
--
ALTER TABLE `money_lover_wallets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `money_lover_transactions`
--
ALTER TABLE `money_lover_transactions`
  ADD CONSTRAINT `fk_transactions_category` FOREIGN KEY (`category_id`) REFERENCES `money_lover_categories` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transactions_wallet` FOREIGN KEY (`wallet_id`) REFERENCES `money_lover_wallets` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `money_lover_wallets`
--
ALTER TABLE `money_lover_wallets`
  ADD CONSTRAINT `fk_wallets_currency` FOREIGN KEY (`currency_id`) REFERENCES `money_lover_currencies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_wallets_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
