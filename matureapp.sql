-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 11, 2026 at 09:43 PM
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
-- Database: `matureapp`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `log_name` varchar(255) DEFAULT NULL,
  `description` text NOT NULL,
  `subject_type` varchar(255) DEFAULT NULL,
  `event` varchar(255) DEFAULT NULL,
  `subject_id` bigint(20) UNSIGNED DEFAULT NULL,
  `causer_type` varchar(255) DEFAULT NULL,
  `causer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`properties`)),
  `batch_uuid` char(36) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`id`, `log_name`, `description`, `subject_type`, `event`, `subject_id`, `causer_type`, `causer_id`, `properties`, `batch_uuid`, `created_at`, `updated_at`) VALUES
(1, 'default', 'created', 'App\\Models\\User', 'created', 8, 'App\\Models\\User', 2, '{\"attributes\":{\"id\":8,\"email\":\"alaba@gmail.com\",\"password\":\"$2y$10$GCCTQfCePwoB2eqYP\\/GffOFGBHwDs296NL05asFi5R1HyhcJI42zy\",\"role\":\"customer\",\"verified_at\":\"\",\"created_at\":\"2025-08-02T07:54:11.000000Z\",\"updated_at\":\"2025-08-02T07:54:11.000000Z\",\"google2fa_secret\":null,\"google2fa_enabled\":0}}', NULL, '2025-08-02 06:54:11', '2025-08-02 06:54:11'),
(2, 'default', 'updated', 'App\\Models\\User', 'updated', 8, 'App\\Models\\User', 8, '{\"attributes\":{\"id\":8,\"email\":\"alaba@gmail.com\",\"password\":\"$2y$10$GCCTQfCePwoB2eqYP\\/GffOFGBHwDs296NL05asFi5R1HyhcJI42zy\",\"role\":\"customer\",\"verified_at\":\"\",\"created_at\":\"2025-08-02T07:54:11.000000Z\",\"updated_at\":\"2025-08-02T07:56:09.000000Z\",\"google2fa_secret\":\"eyJpdiI6Im45ckdYUnRqNXZJdmQ1a2hGWVo5U0E9PSIsInZhbHVlIjoiYWpsam41bUJON2s2WG5wY3MrMXAydHE1SXlONzdQLzRvQndpaURXcFg4VT0iLCJtYWMiOiJlMDJmNTI1YzY3NmNkNTA3MGU0ZTM3ZGYzZmU3N2Q5YWJlNGMxOGJmMWQ0ZDA4YjJhN2ZmNzVmYjY1Y2RkYzY5IiwidGFnIjoiIn0=\",\"google2fa_enabled\":0},\"old\":{\"id\":8,\"email\":\"alaba@gmail.com\",\"password\":\"$2y$10$GCCTQfCePwoB2eqYP\\/GffOFGBHwDs296NL05asFi5R1HyhcJI42zy\",\"role\":\"customer\",\"verified_at\":\"\",\"created_at\":\"2025-08-02T07:54:11.000000Z\",\"updated_at\":\"2025-08-02T07:54:11.000000Z\",\"google2fa_secret\":null,\"google2fa_enabled\":0}}', NULL, '2025-08-02 06:56:09', '2025-08-02 06:56:09'),
(3, 'default', 'updated', 'App\\Models\\User', 'updated', 8, 'App\\Models\\User', 8, '{\"attributes\":{\"id\":8,\"email\":\"alaba@gmail.com\",\"password\":\"$2y$10$GCCTQfCePwoB2eqYP\\/GffOFGBHwDs296NL05asFi5R1HyhcJI42zy\",\"role\":\"customer\",\"verified_at\":\"\",\"created_at\":\"2025-08-02T07:54:11.000000Z\",\"updated_at\":\"2025-08-02T07:56:57.000000Z\",\"google2fa_secret\":\"eyJpdiI6Im45ckdYUnRqNXZJdmQ1a2hGWVo5U0E9PSIsInZhbHVlIjoiYWpsam41bUJON2s2WG5wY3MrMXAydHE1SXlONzdQLzRvQndpaURXcFg4VT0iLCJtYWMiOiJlMDJmNTI1YzY3NmNkNTA3MGU0ZTM3ZGYzZmU3N2Q5YWJlNGMxOGJmMWQ0ZDA4YjJhN2ZmNzVmYjY1Y2RkYzY5IiwidGFnIjoiIn0=\",\"google2fa_enabled\":1},\"old\":{\"id\":8,\"email\":\"alaba@gmail.com\",\"password\":\"$2y$10$GCCTQfCePwoB2eqYP\\/GffOFGBHwDs296NL05asFi5R1HyhcJI42zy\",\"role\":\"customer\",\"verified_at\":\"\",\"created_at\":\"2025-08-02T07:54:11.000000Z\",\"updated_at\":\"2025-08-02T07:56:09.000000Z\",\"google2fa_secret\":\"eyJpdiI6Im45ckdYUnRqNXZJdmQ1a2hGWVo5U0E9PSIsInZhbHVlIjoiYWpsam41bUJON2s2WG5wY3MrMXAydHE1SXlONzdQLzRvQndpaURXcFg4VT0iLCJtYWMiOiJlMDJmNTI1YzY3NmNkNTA3MGU0ZTM3ZGYzZmU3N2Q5YWJlNGMxOGJmMWQ0ZDA4YjJhN2ZmNzVmYjY1Y2RkYzY5IiwidGFnIjoiIn0=\",\"google2fa_enabled\":0}}', NULL, '2025-08-02 06:56:57', '2025-08-02 06:56:57'),
(4, 'default', 'updated', 'App\\Models\\User', 'updated', 8, NULL, NULL, '{\"attributes\":{\"id\":8,\"email\":\"alaba@gmail.com\",\"password\":\"$2y$10$GCCTQfCePwoB2eqYP\\/GffOFGBHwDs296NL05asFi5R1HyhcJI42zy\",\"role\":\"customer\",\"verified_at\":\"2025-08-02 08:07:15\",\"created_at\":\"2025-08-02T07:54:11.000000Z\",\"updated_at\":\"2025-08-02T08:07:17.000000Z\",\"google2fa_secret\":\"eyJpdiI6Im45ckdYUnRqNXZJdmQ1a2hGWVo5U0E9PSIsInZhbHVlIjoiYWpsam41bUJON2s2WG5wY3MrMXAydHE1SXlONzdQLzRvQndpaURXcFg4VT0iLCJtYWMiOiJlMDJmNTI1YzY3NmNkNTA3MGU0ZTM3ZGYzZmU3N2Q5YWJlNGMxOGJmMWQ0ZDA4YjJhN2ZmNzVmYjY1Y2RkYzY5IiwidGFnIjoiIn0=\",\"google2fa_enabled\":1},\"old\":{\"id\":8,\"email\":\"alaba@gmail.com\",\"password\":\"$2y$10$GCCTQfCePwoB2eqYP\\/GffOFGBHwDs296NL05asFi5R1HyhcJI42zy\",\"role\":\"customer\",\"verified_at\":\"\",\"created_at\":\"2025-08-02T07:54:11.000000Z\",\"updated_at\":\"2025-08-02T07:56:57.000000Z\",\"google2fa_secret\":\"eyJpdiI6Im45ckdYUnRqNXZJdmQ1a2hGWVo5U0E9PSIsInZhbHVlIjoiYWpsam41bUJON2s2WG5wY3MrMXAydHE1SXlONzdQLzRvQndpaURXcFg4VT0iLCJtYWMiOiJlMDJmNTI1YzY3NmNkNTA3MGU0ZTM3ZGYzZmU3N2Q5YWJlNGMxOGJmMWQ0ZDA4YjJhN2ZmNzVmYjY1Y2RkYzY5IiwidGFnIjoiIn0=\",\"google2fa_enabled\":1}}', NULL, '2025-08-02 07:07:17', '2025-08-02 07:07:17'),
(5, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-02 07:59:17', '2025-08-02 07:59:17'),
(6, 'default', 'created', 'App\\Models\\User', 'created', 9, NULL, NULL, '{\"attributes\":{\"id\":9,\"email\":\"ayo@gmail.com\"}}', NULL, '2025-08-02 13:36:50', '2025-08-02 13:36:50'),
(7, 'default', 'updated', 'App\\Models\\User', 'updated', 9, 'App\\Models\\User', 9, '{\"attributes\":{\"id\":9,\"email\":\"ayo@gmail.com\"},\"old\":{\"id\":9,\"email\":\"ayo@gmail.com\"}}', NULL, '2025-08-02 13:37:44', '2025-08-02 13:37:44'),
(8, 'default', 'updated', 'App\\Models\\User', 'updated', 9, 'App\\Models\\User', 9, '{\"attributes\":{\"id\":9,\"email\":\"ayo@gmail.com\"},\"old\":{\"id\":9,\"email\":\"ayo@gmail.com\"}}', NULL, '2025-08-02 13:38:33', '2025-08-02 13:38:33'),
(9, 'default', 'created', 'App\\Models\\User', 'created', 10, NULL, NULL, '{\"attributes\":{\"id\":10,\"email\":\"ola@gmail.com\"}}', NULL, '2025-08-02 13:54:58', '2025-08-02 13:54:58'),
(10, 'default', 'updated', 'App\\Models\\User', 'updated', 10, NULL, NULL, '{\"attributes\":{\"id\":10,\"email\":\"ola@gmail.com\"},\"old\":{\"id\":10,\"email\":\"ola@gmail.com\"}}', NULL, '2025-08-02 13:54:58', '2025-08-02 13:54:58'),
(11, 'default', 'created', 'App\\Models\\User', 'created', 11, NULL, NULL, '{\"attributes\":{\"id\":11,\"email\":\"jacobs@gmail.com\"}}', NULL, '2025-08-02 14:12:28', '2025-08-02 14:12:28'),
(12, 'default', 'created', 'App\\Models\\User', 'created', 12, NULL, NULL, '{\"attributes\":{\"id\":12,\"email\":\"Taiwo@gmail.com\"}}', NULL, '2025-08-02 14:17:10', '2025-08-02 14:17:10'),
(13, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-02 14:24:02', '2025-08-02 14:24:02'),
(14, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-05 10:58:44', '2025-08-05 10:58:44'),
(15, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-12 08:10:48', '2025-08-12 08:10:48'),
(16, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-12 12:37:02', '2025-08-12 12:37:02'),
(17, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-12 20:29:43', '2025-08-12 20:29:43'),
(18, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-12 23:11:12', '2025-08-12 23:11:12'),
(19, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-13 07:17:19', '2025-08-13 07:17:19'),
(20, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-13 12:08:24', '2025-08-13 12:08:24'),
(21, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-08-18 07:11:56', '2025-08-18 07:11:56'),
(22, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-10-06 15:09:58', '2025-10-06 15:09:58'),
(23, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-11-12 08:31:52', '2025-11-12 08:31:52'),
(24, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-11-12 11:51:49', '2025-11-12 11:51:49'),
(25, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-11-12 15:33:22', '2025-11-12 15:33:22'),
(26, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-11-13 08:48:31', '2025-11-13 08:48:31'),
(27, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-11-14 13:36:38', '2025-11-14 13:36:38'),
(28, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2025-11-15 11:26:46', '2025-11-15 11:26:46'),
(29, 'admin-login', 'Admin logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '{\"email\":\"olu@gmail.com\"}', NULL, '2026-01-10 14:23:13', '2026-01-10 14:23:13');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `user_id`, `first_name`, `last_name`, `phone_number`, `created_at`, `updated_at`) VALUES
(1, 1, 'Olumide', 'Ayomide', '08167657811', '2025-07-23 14:21:03', '2025-07-23 14:21:03'),
(2, 7, 'Joy', 'Adeyanju', '08167896711', '2025-08-01 03:50:19', '2025-08-01 03:50:19');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `customer_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-07-25 09:08:01', '2025-07-25 09:08:01'),
(2, 14, '2025-07-28 12:57:10', '2025-07-28 12:57:10'),
(3, 6, '2025-08-02 07:09:55', '2025-08-02 07:09:55'),
(4, 7, '2025-08-02 13:41:38', '2025-08-02 13:41:38'),
(5, 5, '2025-08-15 08:55:38', '2025-08-15 08:55:38'),
(6, 8, '2025-08-18 11:17:24', '2025-08-18 11:17:24'),
(7, 10, '2025-08-18 11:27:21', '2025-08-18 11:27:21'),
(8, 2, '2025-08-18 12:06:15', '2025-08-18 12:06:15'),
(9, 9, '2025-08-19 07:42:12', '2025-08-19 07:42:12'),
(10, 4, '2025-08-22 15:18:33', '2025-08-22 15:18:33');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `size` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `product_id`, `cart_id`, `quantity`, `size`, `amount`, `created_at`, `updated_at`) VALUES
(24, 4, 7, 1, 'small', 35000.00, '2025-08-18 12:05:07', '2025-08-18 12:05:07'),
(25, 1, 7, 1, 'large', 18000.00, '2025-08-18 12:05:29', '2025-08-18 12:05:29'),
(29, 3, 8, 1, 'small', 20000.00, '2025-08-19 07:30:27', '2025-08-19 07:30:27'),
(30, 2, 8, 1, 'small', 25000.00, '2025-08-19 07:31:42', '2025-08-19 07:31:42'),
(31, 1, 8, 1, 'small', 18000.00, '2025-08-19 07:32:02', '2025-08-19 07:32:02'),
(33, 2, 9, 1, 'small', 25000.00, '2025-08-22 15:16:41', '2025-08-22 15:16:41'),
(34, 1, 9, 1, 'medium', 18000.00, '2025-08-22 15:17:10', '2025-08-22 15:17:10');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Sweatshirt', '2025-07-23 14:58:57', '2025-07-23 14:58:57'),
(2, 'Trousers', '2025-07-24 16:57:12', '2025-07-25 07:30:19'),
(3, 'T-shirt', '2025-07-25 07:50:40', '2025-07-25 07:50:40');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `user_id`, `first_name`, `last_name`, `phone_number`, `created_at`, `updated_at`) VALUES
(1, 2, 'omo', 'Toluwanimi', '08167647811', '2025-07-23 14:27:06', '2025-07-23 14:27:06'),
(2, 3, 'badmus', 'akinfolarin', '08167689011', '2025-07-24 11:35:57', '2025-07-24 11:35:57'),
(3, 4, 'amos', 'ladipo', '08167890891', '2025-07-24 12:16:00', '2025-07-24 12:16:00'),
(4, 5, 'olu', 'jacob', '09167868911', '2025-07-24 13:15:03', '2025-07-24 13:15:03'),
(5, 6, 'sanni', 'Taiwo', '08167896711', '2025-07-25 10:34:57', '2025-07-25 10:34:57'),
(6, 8, 'joy', 'Alaba', '08167689011', '2025-08-02 06:54:11', '2025-08-02 06:54:11'),
(7, 9, 'jide', 'ayo', '08167682911', '2025-08-02 13:36:50', '2025-08-02 13:36:50'),
(8, 10, 'ola', 'jacob', '09176891022', '2025-08-02 13:54:58', '2025-08-02 13:54:58'),
(9, 11, 'james', 'jacob', '08167671911', '2025-08-02 14:12:28', '2025-08-02 14:12:28'),
(10, 12, 'Taiwo', 'Ayomide', '08167892711', '2025-08-02 14:17:10', '2025-08-02 14:17:10');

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

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(23, 'default', '{\"uuid\":\"0376f00d-59ae-420a-9a7e-311cd8fbd619\",\"displayName\":\"App\\\\Jobs\\\\SendCustomerVerificationEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendCustomerVerificationEmail\",\"command\":\"O:38:\\\"App\\\\Jobs\\\\SendCustomerVerificationEmail\\\":11:{s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":4:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:9;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";}s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1754145410, 1754145410),
(24, 'default', '{\"uuid\":\"8bf183ad-8e6c-4818-8fe2-f6dbddda8055\",\"displayName\":\"App\\\\Mail\\\\CustomerVerificationEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":13:{s:8:\\\"mailable\\\";O:34:\\\"App\\\\Mail\\\\CustomerVerificationEmail\\\":29:{s:4:\\\"user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":4:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:10;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";}s:6:\\\"locale\\\";N;s:4:\\\"from\\\";a:0:{}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:13:\\\"ola@gmail.com\\\";}}s:2:\\\"cc\\\";a:0:{}s:3:\\\"bcc\\\";a:0:{}s:7:\\\"replyTo\\\";a:0:{}s:7:\\\"subject\\\";N;s:8:\\\"markdown\\\";N;s:7:\\\"\\u0000*\\u0000html\\\";N;s:4:\\\"view\\\";N;s:8:\\\"textView\\\";N;s:8:\\\"viewData\\\";a:0:{}s:11:\\\"attachments\\\";a:0:{}s:14:\\\"rawAttachments\\\";a:0:{}s:15:\\\"diskAttachments\\\";a:0:{}s:9:\\\"callbacks\\\";a:0:{}s:5:\\\"theme\\\";N;s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";s:29:\\\"\\u0000*\\u0000assertionableRenderStrings\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1754146498, 1754146498);

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) DEFAULT NULL,
  `collection_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL,
  `conversions_disk` varchar(255) DEFAULT NULL,
  `size` bigint(20) UNSIGNED NOT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`manipulations`)),
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`custom_properties`)),
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`generated_conversions`)),
  `responsive_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`responsive_images`)),
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media`
--

INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Product', 1, '606de9a0-868f-410b-b54f-dc045c7954cd', 'default', 'brown pant', 'brown-pant.jpeg', 'image/jpeg', 'media', 'media', 94533, '[]', '[]', '[]', '[]', 1, '2025-08-02 05:52:22', '2025-08-02 05:52:22'),
(2, 'App\\Models\\Product', 2, '07422d6a-dc37-4981-9764-75873e80ddae', 'default', 'crazy jean', 'crazy-jean.jpeg', 'image/jpeg', 'media', 'media', 85366, '[]', '[]', '[]', '[]', 2, '2025-08-02 05:53:25', '2025-08-02 05:53:25'),
(3, 'App\\Models\\Product', 3, 'c9bd5b79-0701-4d8e-a240-53a3a71cd628', 'default', 'green sweatshirt', 'green-sweatshirt.jpeg', 'image/jpeg', 'media', 'media', 86099, '[]', '[]', '[]', '[]', 3, '2025-08-02 05:54:01', '2025-08-02 05:54:01'),
(4, 'App\\Models\\Product', 4, '03160217-8c2f-43fd-bed2-cad62c87df5a', 'default', 'multicolor sweater', 'multicolor-sweater.jpeg', 'image/jpeg', 'media', 'media', 109481, '[]', '[]', '[]', '[]', 4, '2025-08-02 05:54:53', '2025-08-02 05:54:53'),
(5, 'App\\Models\\Product', 5, '1f9c7904-1a30-464c-a6a3-b431f5dacd95', 'default', 'sunrise_tshirt', 'sunrise_tshirt.jpg', 'image/jpeg', 'media', 'media', 1133558, '[]', '[]', '[]', '[]', 5, '2025-08-02 06:00:42', '2025-08-02 06:00:42'),
(6, 'App\\Models\\Product', 7, 'c2887f1e-63a1-4afa-a476-ae9f08ee654c', 'default', 'hoodie-mockup', 'hoodie-mockup.jpg', 'image/jpeg', 'media', 'media', 1872901, '[]', '[]', '[]', '[]', 6, '2025-08-02 14:44:30', '2025-08-02 14:44:30');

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
(1, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(2, '2025_05_15_123741_create_admins_table', 1),
(3, '2025_05_15_132553_create_carts_table', 1),
(4, '2025_05_15_141000_create_customers_table', 1),
(5, '2025_05_15_145030_create_payments_table', 1),
(6, '2025_05_15_152218_create_orders_table', 1),
(7, '2025_05_15_153324_create_categories_table', 1),
(8, '2025_05_15_153600_create_products_table', 1),
(9, '2025_05_15_160738_create_cart_items_table', 1),
(10, '2025_06_02_102752_create_users_table', 1),
(11, '2025_06_12_152333_create_order_products_table', 1),
(12, '2025_07_17_141052_create_permission_tables', 1),
(13, '2025_07_21_153345_create_jobs_table', 1),
(14, '2025_07_22_174804_create_media_table', 1),
(15, '2025_07_24_120302_create_activity_log_table', 2),
(16, '2025_07_24_120303_add_event_column_to_activity_log_table', 2),
(17, '2025_07_24_120304_add_batch_uuid_column_to_activity_log_table', 2),
(18, '2025_07_26_084120_add_google2fa_to_users_table', 3),
(19, '2025_08_01_150653_alter_image_column_in_products_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 7);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `payment_status` varchar(255) NOT NULL DEFAULT 'pending',
  `amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `status`, `payment_status`, `amount`, `created_at`, `updated_at`) VALUES
(1, 1, 'pending', 'pending', 45000.00, '2025-07-25 09:11:51', '2025-07-25 09:11:51'),
(2, 1, 'pending', 'pending', 25000.00, '2025-07-26 13:20:02', '2025-07-26 13:20:02'),
(7, 6, 'pending', 'pending', 35000.00, '2025-08-02 07:10:10', '2025-08-02 07:10:10'),
(8, 6, 'pending', 'pending', 104000.00, '2025-08-02 07:56:25', '2025-08-02 07:56:25'),
(9, 7, 'pending', 'pending', 220000.00, '2025-08-02 13:45:05', '2025-08-02 13:45:05'),
(10, 5, 'pending', 'pending', 30000.00, '2025-08-15 08:57:32', '2025-08-15 08:57:32'),
(11, 5, 'pending', 'pending', 20000.00, '2025-08-15 13:04:27', '2025-08-15 13:04:27'),
(12, 5, 'pending', 'pending', 10000.00, '2025-08-18 07:13:33', '2025-08-18 07:13:33'),
(13, 5, 'pending', 'pending', 0.00, '2025-08-18 10:49:45', '2025-08-18 10:49:45'),
(14, 5, 'pending', 'pending', 10000.00, '2025-08-18 11:00:09', '2025-08-18 11:00:09'),
(15, 5, 'pending', 'pending', 53000.00, '2025-08-18 11:11:46', '2025-08-18 11:11:46'),
(16, 8, 'pending', 'pending', 20000.00, '2025-08-18 11:17:34', '2025-08-18 11:17:34'),
(17, 10, 'pending', 'pending', 90000.00, '2025-08-18 11:27:43', '2025-08-18 11:27:43'),
(18, 2, 'pending', 'pending', 20000.00, '2025-08-18 12:06:21', '2025-08-18 12:06:21'),
(19, 2, 'pending', 'pending', 35000.00, '2025-08-18 12:29:31', '2025-08-18 12:29:31'),
(20, 2, 'pending', 'pending', 35000.00, '2025-08-18 12:38:58', '2025-08-18 12:38:58'),
(21, 9, 'pending', 'pending', 20000.00, '2025-08-19 07:42:20', '2025-08-19 07:42:20'),
(22, 4, 'pending', 'pending', 56000.00, '2025-08-22 15:18:58', '2025-08-22 15:18:58'),
(23, 4, 'pending', 'pending', 173000.00, '2025-10-06 15:08:59', '2025-10-06 15:08:59'),
(24, 4, 'pending', 'pending', 20000.00, '2025-12-02 21:35:06', '2025-12-02 21:35:06');

-- --------------------------------------------------------

--
-- Table structure for table `order_products`
--

CREATE TABLE `order_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `size` varchar(255) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_products`
--

INSERT INTO `order_products` (`id`, `product_id`, `order_id`, `size`, `quantity`, `amount`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'small', 1, 45000.00, NULL, NULL),
(2, 3, 2, 'small', 1, 25000.00, NULL, NULL),
(3, 3, 3, 'small', 2, 50000.00, NULL, NULL),
(4, 1, 6, 'small', 1, 35000.00, NULL, NULL),
(5, 2, 7, 'small', 1, 35000.00, NULL, NULL),
(6, 3, 8, 'small', 1, 35000.00, NULL, NULL),
(7, 4, 8, 'small', 1, 35000.00, NULL, NULL),
(8, 1, 8, 'small', 1, 18000.00, NULL, NULL),
(9, 5, 8, 'medium', 2, 16000.00, NULL, NULL),
(10, 2, 9, 'small', 1, 25000.00, NULL, NULL),
(11, 3, 9, 'small', 1, 20000.00, NULL, NULL),
(12, 4, 9, 'small', 5, 175000.00, NULL, NULL),
(13, 3, 10, 'small', 1, 20000.00, NULL, NULL),
(14, 7, 10, 'small', 1, 10000.00, NULL, NULL),
(15, 3, 11, 'small', 1, 20000.00, '2025-08-15 13:04:27', '2025-08-15 13:04:27'),
(16, 7, 12, 'small', 1, 10000.00, '2025-08-18 07:13:33', '2025-08-18 07:13:33'),
(17, 7, 14, 'small', 1, 10000.00, '2025-08-18 11:00:09', '2025-08-18 11:00:09'),
(18, 7, 15, 'small', 1, 10000.00, '2025-08-18 11:11:46', '2025-08-18 11:11:46'),
(19, 2, 15, 'small', 1, 25000.00, '2025-08-18 11:11:46', '2025-08-18 11:11:46'),
(20, 1, 15, 'small', 1, 18000.00, '2025-08-18 11:11:46', '2025-08-18 11:11:46'),
(21, 3, 16, 'small', 1, 20000.00, '2025-08-18 11:17:34', '2025-08-18 11:17:34'),
(22, 3, 17, 'small', 1, 20000.00, '2025-08-18 11:27:43', '2025-08-18 11:27:43'),
(23, 4, 17, 'medium', 2, 70000.00, '2025-08-18 11:27:43', '2025-08-18 11:27:43'),
(24, 3, 18, 'small', 1, 20000.00, '2025-08-18 12:06:21', '2025-08-18 12:06:21'),
(25, 4, 19, 'small', 1, 35000.00, '2025-08-18 12:29:32', '2025-08-18 12:29:32'),
(26, 4, 20, 'small', 1, 35000.00, '2025-08-18 12:38:58', '2025-08-18 12:38:58'),
(27, 3, 21, 'small', 1, 20000.00, '2025-08-19 07:42:20', '2025-08-19 07:42:20'),
(28, 1, 22, 'small', 2, 36000.00, '2025-08-22 15:18:58', '2025-08-22 15:18:58'),
(29, 3, 22, 'small', 1, 20000.00, '2025-08-22 15:18:58', '2025-08-22 15:18:58'),
(30, 2, 23, 'medium', 5, 125000.00, '2025-10-06 15:08:59', '2025-10-06 15:08:59'),
(31, 5, 23, 'large', 6, 48000.00, '2025-10-06 15:08:59', '2025-10-06 15:08:59'),
(32, 3, 24, 'small', 1, 20000.00, '2025-12-02 21:35:06', '2025-12-02 21:35:06');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `is_paid` tinyint(1) NOT NULL DEFAULT 0,
  `reference` varchar(255) NOT NULL,
  `order_id` int(11) NOT NULL,
  `data` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'manage_users', 'web', '2025-07-23 14:21:02', '2025-07-23 14:21:02'),
(2, 'manage_customers', 'web', '2025-07-23 14:21:03', '2025-07-23 14:21:03'),
(3, 'manage_products', 'web', '2025-07-23 14:21:03', '2025-07-23 14:21:03');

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
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'my-app-token', '731fb862f56a7928cb818a28ccf5bb423bf4b5c52deab2f2d30e7823b13dfea9', '[\"*\"]', NULL, '2025-08-01 18:44:07', '2025-08-01 18:44:07'),
(2, 'App\\Models\\User', 1, 'my-app-token', '5703e7c74caddb4795b6b7d9babb2b919d862622c67eab5923e893fa5cad6b04', '[\"*\"]', NULL, '2025-08-02 04:50:56', '2025-08-02 04:50:56');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` smallint(5) UNSIGNED NOT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category_id`, `price`, `quantity`, `status`, `created_at`, `updated_at`, `image`) VALUES
(1, 'Brown pant Trouser', 2, 18000.00, 20, 'active', '2025-08-02 05:52:19', '2025-08-02 05:52:19', 'C:\\xampp\\uploads_temp\\php95BE.tmp'),
(2, 'Crazy jean Trouser', 2, 25000.00, 15, 'active', '2025-08-02 05:53:25', '2025-08-02 05:53:25', 'C:\\xampp\\uploads_temp\\php98E7.tmp'),
(3, 'Green sweatshirt', 1, 20000.00, 45, 'active', '2025-08-02 05:54:01', '2025-08-02 05:54:01', 'C:\\xampp\\uploads_temp\\php26FF.tmp'),
(4, 'Multicolor sweatshirt', 1, 35000.00, 35, 'active', '2025-08-02 05:54:53', '2025-08-02 05:54:53', 'C:\\xampp\\uploads_temp\\phpF1E1.tmp'),
(5, 'Sunrise T-shirt', 3, 8000.00, 17, 'active', '2025-08-02 06:00:41', '2025-08-02 06:00:41', 'C:\\xampp\\uploads_temp\\php427B.tmp'),
(7, 'white shirt', 3, 10000.00, 20, 'active', '2025-08-02 14:44:30', '2025-08-02 14:44:30', 'C:\\xampp\\uploads_temp\\phpCD58.tmp');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2025-07-23 14:21:03', '2025-07-23 14:21:03'),
(2, 'storeManager', 'web', '2025-07-27 04:17:41', '2025-07-27 04:17:41'),
(3, 'Cashier', 'web', '2025-07-27 04:18:13', '2025-07-27 04:18:13');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(2, 3),
(3, 1),
(3, 2);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'customer',
  `verified_at` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `google2fa_secret` text DEFAULT NULL,
  `google2fa_enabled` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `role`, `verified_at`, `created_at`, `updated_at`, `google2fa_secret`, `google2fa_enabled`) VALUES
(1, 'olu@gmail.com', '$2y$10$ON3Rgi6WoVTZZadxl6PomO.vZdxQAXgM0df9bGrw.OfANS3ozx2pO', 'admin', '2025-07-23 15:21:03', '2025-07-23 14:21:03', '2025-07-23 14:21:03', NULL, 0),
(2, 'omo@gmail.com', '$2y$10$EJc12jkYdl4LIgn7iRMoLeanHda.YFjbz/QL33oVP2TpH1n6pVShy', 'customer', '', '2025-07-23 14:27:06', '2025-07-26 11:41:44', 'eyJpdiI6IllHODNmU2Q3RDdHRXpxZ3hSMFNtcFE9PSIsInZhbHVlIjoiTTBpZXRVUmMvYTM2WWZrbEVTQTgwYzdIV1B0OFZldXRaZFpyc0FhVGNoOD0iLCJtYWMiOiI1ZDNlYjY2MGY1NjAxMWJjZmRmZGQ3OWJiYjRjYTY2NTA2ZGZiNDJmM2FlYmNhZjIyMTFjNTViYThmNDFmNzBhIiwidGFnIjoiIn0=', 1),
(3, 'badmus@gmail.com', '$2y$10$ak2I5td76m6odQZysFlS7ucvAaHGVZRXKm8hRdj94TD3P33XW00Bi', 'customer', '', '2025-07-24 11:35:57', '2025-07-24 11:35:57', NULL, 0),
(5, 'jacob@gmail.com', '$2y$10$jPTfEY8cSkdTRXsSBemFbena9p3RRml9mjIWCxdQQu11g25CSAxvy', 'customer', '', '2025-07-24 13:15:02', '2025-07-24 13:15:02', NULL, 0),
(6, 'sanni@gmail.com', '$2y$10$vYrqedL5K6QkihHBgXw0y.zjvSccPkEO4rRgXf7DB4Tv2nKp1Qkny', 'customer', '', '2025-07-25 10:34:57', '2025-07-25 10:34:57', NULL, 0),
(7, 'joy@gmail.com', '$2y$10$O8vNMI.swrl7Ux/uUwbV2.VrKFvPKKbqawDuUp8MjzZxddUvVwsPi', 'admin', '2025-08-01 04:50:18', '2025-08-01 03:50:18', '2025-08-01 03:50:18', NULL, 0),
(8, 'alaba@gmail.com', '$2y$10$GCCTQfCePwoB2eqYP/GffOFGBHwDs296NL05asFi5R1HyhcJI42zy', 'customer', '2025-08-02 08:07:15', '2025-08-02 06:54:11', '2025-08-02 07:07:17', 'eyJpdiI6Im45ckdYUnRqNXZJdmQ1a2hGWVo5U0E9PSIsInZhbHVlIjoiYWpsam41bUJON2s2WG5wY3MrMXAydHE1SXlONzdQLzRvQndpaURXcFg4VT0iLCJtYWMiOiJlMDJmNTI1YzY3NmNkNTA3MGU0ZTM3ZGYzZmU3N2Q5YWJlNGMxOGJmMWQ0ZDA4YjJhN2ZmNzVmYjY1Y2RkYzY5IiwidGFnIjoiIn0=', 1),
(9, 'ayo@gmail.com', '$2y$10$Lz3PoT5dtz.43zWm3j98j.3qMkGxnLAYX5H9g9KTPJqkRXzuuoofC', 'customer', '', '2025-08-02 13:36:50', '2025-08-02 13:38:33', 'eyJpdiI6ImhnZmFBaXBpRjMrNG90SUNHcnFhbmc9PSIsInZhbHVlIjoiY0twME1TalRBM0pmTUlvSyttaFpTRjhHS055VFlmUmhLSlYzWXNvTmhzMD0iLCJtYWMiOiJiNzFlNWM1OGVmZDdjM2ViZTljYjQ1ZDMxZDAwMzYzYzIyYjYyYTRlNjhmOTY2M2RhYmY5YWUzYzc1ZWNiMDVmIiwidGFnIjoiIn0=', 1),
(10, 'ola@gmail.com', '$2y$10$75QSZ03xnOi1B9AQFXzFeudxSyuJjDnnNGH.kTcNvMAROcP6.1uti', 'customer', '2025-08-02 14:54:58', '2025-08-02 13:54:58', '2025-08-02 13:54:58', NULL, 0),
(11, 'jacobs@gmail.com', '$2y$10$Df7wXfhOUXUO06BKhlzH3.0KRkT5pX0i4hUCM1/tY.TdaXv0iU3vW', 'customer', '', '2025-08-02 14:12:28', '2025-08-02 14:12:28', NULL, 0),
(12, 'Taiwo@gmail.com', '$2y$10$2D6RmmD9gq.zlBQHc6xqOezLRkl2WezgIyWVBPAAExph193hcfvxK', 'customer', '', '2025-08-02 14:17:10', '2025-08-02 14:17:10', NULL, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject` (`subject_type`,`subject_id`),
  ADD KEY `causer` (`causer_type`,`causer_id`),
  ADD KEY `activity_log_log_name_index` (`log_name`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `order_products`
--
ALTER TABLE `order_products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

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
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `order_products`
--
ALTER TABLE `order_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
