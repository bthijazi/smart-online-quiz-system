-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 08 ديسمبر 2026 الساعة 12:54
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `soqs_proj_db`
--

-- --------------------------------------------------------

--
-- بنية الجدول `activity_logs`
--

CREATE TABLE `activity_logs` (
  `activity_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `action` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `activity_logs`
--

INSERT INTO `activity_logs` (`activity_id`, `user_id`, `action`, `timestamp`) VALUES
(1, 3, 'User logged in', '2026-11-24 09:43:09'),
(2, 2, 'User logged in', '2026-11-24 09:44:52'),
(3, 2, 'User logged in', '2026-11-24 09:47:15'),
(4, 2, 'User logged in', '2026-11-24 09:50:09'),
(5, 2, 'User logged in', '2026-11-24 09:54:32'),
(6, 1, 'User logged in', '2026-11-24 10:01:11'),
(7, 2, 'User logged in', '2026-11-24 10:28:13'),
(8, 2, 'User logged in', '2026-11-24 10:28:30'),
(9, 1, 'User logged in', '2026-11-24 10:28:37'),
(10, 3, 'User logged in', '2026-11-24 10:29:04'),
(11, 3, 'User logged in', '2026-11-24 10:29:10'),
(12, 1, 'User logged in', '2026-11-24 10:30:23'),
(13, 1, 'User logged in', '2026-11-24 11:33:42'),
(14, 2, 'User logged in', '2026-11-24 11:34:05'),
(15, 3, 'User logged in', '2026-11-24 11:34:44'),
(16, 3, 'User logged in', '2026-11-24 11:44:40'),
(17, 1, 'User logged in', '2026-11-24 11:52:45'),
(18, 3, 'User logged in', '2026-11-24 11:54:07'),
(19, 3, 'User logged in', '2026-11-24 11:57:12'),
(20, 3, 'User logged in', '2026-11-24 11:58:48'),
(21, 1, 'User logged in', '2026-11-24 12:00:09'),
(22, 2, 'User logged in', '2026-11-24 12:08:47'),
(23, 3, 'User logged in', '2026-11-24 12:58:34'),
(24, 2, 'User logged in', '2026-11-24 12:59:11'),
(25, 3, 'User logged in', '2026-11-24 13:02:15'),
(26, 2, 'User logged in', '2026-11-24 15:10:56'),
(27, 3, 'User logged in', '2026-11-24 15:27:30'),
(28, 3, 'User logged in', '2026-11-24 15:33:09'),
(29, 2, 'User logged in', '2026-11-24 15:33:20'),
(30, 2, 'User logged in', '2026-11-25 12:20:07'),
(31, 1, 'User logged in', '2026-11-25 12:20:31'),
(32, 1, 'User logged in', '2026-11-25 12:22:20'),
(33, 2, 'User logged in', '2026-11-25 12:22:27'),
(34, 1, 'User logged in', '2026-11-25 12:32:19'),
(35, 2, 'User logged in', '2026-11-25 12:34:49'),
(36, 1, 'User logged in', '2026-11-25 12:37:07'),
(37, 1, 'User logged in', '2026-11-25 12:40:00'),
(38, 2, 'User logged in', '2026-11-25 12:40:07'),
(39, 3, 'User logged in', '2026-11-25 12:43:09'),
(40, 3, 'User logged in', '2026-11-25 12:51:38'),
(41, 2, 'User logged in', '2026-11-25 12:51:55'),
(42, 3, 'User logged in', '2026-11-25 12:53:05'),
(43, 2, 'User logged in', '2026-11-25 15:14:08'),
(44, 3, 'User logged in', '2026-11-25 15:21:56'),
(45, 1, 'User logged in', '2026-11-25 15:32:57'),
(46, 1, 'User logged in', '2026-11-25 15:33:12'),
(47, 4, 'User logged in', '2026-11-25 15:47:55'),
(48, 2, 'User logged in', '2026-11-25 15:48:20'),
(49, 1, 'User logged in', '2026-11-25 15:52:21'),
(50, 2, 'User logged in', '2026-11-25 15:55:37'),
(51, 3, 'User logged in', '2026-11-25 15:57:43'),
(52, 3, 'User logged in', '2026-12-01 18:27:04'),
(53, 2, 'User logged in', '2026-12-01 18:32:18'),
(54, 3, 'User logged in', '2026-12-01 18:33:50'),
(55, 1, 'User logged in', '2026-12-01 18:38:55'),
(56, 2, 'User logged in', '2026-12-05 11:14:41'),
(57, 3, 'User logged in', '2026-12-05 11:16:25'),
(58, 4, 'User logged in', '2026-12-05 11:17:31'),
(59, 2, 'User logged in', '2026-12-05 15:49:39'),
(60, 3, 'User logged in', '2026-12-05 15:49:51'),
(61, 4, 'User logged in', '2026-12-05 15:58:24'),
(62, 1, 'User logged in', '2026-12-05 16:04:12'),
(63, 3, 'User logged in', '2026-12-05 16:32:48'),
(64, 3, 'User logged in', '2026-12-05 16:37:14'),
(65, 3, 'User logged in', '2026-12-05 16:38:16'),
(66, 4, 'User logged in', '2026-12-05 16:42:26'),
(67, 3, 'User logged in', '2026-12-05 17:14:02'),
(68, 2, 'User logged in', '2026-12-05 17:19:08'),
(69, 1, 'User logged in', '2026-12-08 11:46:34');

-- --------------------------------------------------------

--
-- بنية الجدول `backups`
--

CREATE TABLE `backups` (
  `backup_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `backup_name` varchar(150) NOT NULL,
  `backup_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(50) NOT NULL DEFAULT 'Completed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `backups`
--

INSERT INTO `backups` (`backup_id`, `user_id`, `backup_name`, `backup_date`, `status`) VALUES
(1, 1, 'soqs_proj_backup_2026_11_24_123035.sql', '2026-11-24 10:30:35', 'Completed'),
(2, 1, 'soqs_proj_backup_2026_11_24_140300.sql', '2026-11-24 12:03:00', 'Completed'),
(3, 1, 'soqs_proj_backup_2026_11_24_140300.sql', '2026-11-24 12:03:00', 'Completed'),
(4, 1, 'soqs_proj_backup_2026_11_24_140300.sql', '2026-11-24 12:03:00', 'Completed'),
(5, 1, 'soqs_proj_backup_2026_11_24_140301.sql', '2026-11-24 12:03:01', 'Completed'),
(6, 1, 'soqs_proj_backup_2026_12_08_134640.sql', '2026-12-08 11:46:40', 'Completed');

-- --------------------------------------------------------

--
-- بنية الجدول `behavior_logs`
--

CREATE TABLE `behavior_logs` (
  `log_id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `tab_switches` int(11) NOT NULL DEFAULT 0,
  `mouse_leaves` int(11) NOT NULL DEFAULT 0,
  `gaze_deviation_count` int(11) NOT NULL DEFAULT 0,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `behavior_logs`
--

INSERT INTO `behavior_logs` (`log_id`, `attempt_id`, `tab_switches`, `mouse_leaves`, `gaze_deviation_count`, `recorded_at`) VALUES
(1, 1, 0, 1, 0, '2026-11-24 15:05:14'),
(2, 2, 0, 0, 0, '2026-11-24 15:06:49'),
(3, 3, 1, 5, 0, '2026-11-25 12:44:41'),
(4, 4, 1, 1, 0, '2026-11-25 12:56:39'),
(5, 5, 0, 1, 0, '2026-11-25 13:03:37'),
(6, 6, 5, 4, 0, '2026-11-25 15:26:19'),
(7, 7, 1, 1, 0, '2026-11-25 15:50:30'),
(8, 8, 2, 3, 0, '2026-11-25 16:02:19'),
(9, 9, 3, 3, 0, '2026-11-25 16:10:24'),
(10, 10, 3, 6, 0, '2026-12-01 18:35:28'),
(11, 11, 5, 25, 0, '2026-12-05 11:22:20'),
(12, 12, 2, 12, 0, '2026-12-05 15:55:22'),
(13, 13, 1, 2, 0, '2026-12-05 15:59:24'),
(14, 14, 6, 10, 0, '2026-12-05 16:28:15'),
(15, 15, 0, 10, 0, '2026-12-05 16:39:34');

-- --------------------------------------------------------

--
-- بنية الجدول `connection_logs`
--

CREATE TABLE `connection_logs` (
  `conn_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_type` varchar(100) NOT NULL,
  `event_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `courses`
--

CREATE TABLE `courses` (
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `course_name` varchar(150) NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `courses`
--

INSERT INTO `courses` (`course_id`, `course_name`, `created_by`, `created_at`) VALUES
(1, 'Introduction to Programming', 2, '2026-11-24 11:08:29'),
(2, 'Database Management Systems', 2, '2026-11-24 11:08:29'),
(3, 'Artificial Intelligence', 2, '2026-11-24 11:08:29'),
(4, 'Web Engineering', 2, '2026-11-24 11:08:29');

-- --------------------------------------------------------

--
-- بنية الجدول `failed_jobs`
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
-- بنية الجدول `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2026_11_24_000001_create_soqs_schema', 1);

-- --------------------------------------------------------

--
-- بنية الجدول `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `personal_access_tokens`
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

--
-- إرجاع أو استيراد بيانات الجدول `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(3, 'App\\Models\\User', 2, 'soqs-auth-token', '0e5f96bd2f2a5645c567a29bdaf7bed24d3c206370d5ea6328058468bf2930fe', '[\"*\"]', '2026-11-24 09:47:40', NULL, '2026-11-24 09:47:15', '2026-11-24 09:47:40'),
(12, 'App\\Models\\User', 1, 'soqs-auth-token', 'dc34c41693f08af3a7eb1261d82d906d471e9cf6d23eb527bc6c938a5f19c337', '[\"*\"]', '2026-11-24 11:27:46', NULL, '2026-11-24 10:30:23', '2026-11-24 11:27:46'),
(16, 'App\\Models\\User', 3, 'soqs-auth-token', '42c8b5200c3aa51988f615da0bff9d517cb2147beda15d131bc51623429fba89', '[\"*\"]', '2026-11-24 11:49:18', NULL, '2026-11-24 11:44:40', '2026-11-24 11:49:18'),
(27, 'App\\Models\\User', 3, 'soqs-auth-token', '488bcb7126ecd06cb6733172242e6ea4e3039affa3dc163788b4571e2ea24256', '[\"*\"]', '2026-11-24 15:27:31', NULL, '2026-11-24 15:27:30', '2026-11-24 15:27:31'),
(41, 'App\\Models\\User', 2, 'soqs-auth-token', '659cb778ca69c3514918d1f08c9a2b1be4ff1272b826a6414bb3de84f1325863', '[\"*\"]', '2026-11-25 15:12:33', NULL, '2026-11-25 12:51:55', '2026-11-25 15:12:33'),
(42, 'App\\Models\\User', 3, 'soqs-auth-token', '16215434309782e63de4c62e10da5e1d2770587ec5141e0e87b56e31af556a00', '[\"*\"]', '2026-11-25 15:12:12', NULL, '2026-11-25 12:53:05', '2026-11-25 15:12:12'),
(45, 'App\\Models\\User', 1, 'soqs-auth-token', 'b49f4780c3f85a18977f073efb71fa214c457a28f7034e2c4e0367a3b48811c4', '[\"*\"]', '2026-11-25 15:33:04', NULL, '2026-11-25 15:32:57', '2026-11-25 15:33:04'),
(47, 'App\\Models\\User', 4, 'soqs-auth-token', '26d34112f905a0696ba758afd79ed85e3fc36c1724d8db7687d163276d0d0f18', '[\"*\"]', '2026-11-25 16:00:38', NULL, '2026-11-25 15:47:55', '2026-11-25 16:00:38'),
(49, 'App\\Models\\User', 1, 'soqs-auth-token', '3ed4f8938e5bbc4383ac06a321ee58e92788e68cff219084235f3dcf1a559778', '[\"*\"]', '2026-11-25 16:11:20', NULL, '2026-11-25 15:52:21', '2026-11-25 16:11:20'),
(50, 'App\\Models\\User', 2, 'soqs-auth-token', '735f9765c34a5dbf64b410dfb3a5eaa9568468631d58f834abd62c4e7f586d79', '[\"*\"]', '2026-11-25 16:16:06', NULL, '2026-11-25 15:55:37', '2026-11-25 16:16:06'),
(51, 'App\\Models\\User', 3, 'soqs-auth-token', '7c0db91e7d41f59c93d6068b18b6cb3f4937e12abba5f7f9372c32698a7a2c0e', '[\"*\"]', '2026-11-25 16:14:41', NULL, '2026-11-25 15:57:43', '2026-11-25 16:14:41'),
(52, 'App\\Models\\User', 3, 'soqs-auth-token', 'ba31ac8785cb7f653877f0e3720030c662095dc12bfabd378c4fc9d0aa4466ce', '[\"*\"]', '2026-12-01 18:27:06', NULL, '2026-12-01 18:27:04', '2026-12-01 18:27:06'),
(53, 'App\\Models\\User', 2, 'soqs-auth-token', '2819aff18a60c4eeec21323f0e21346f82f5cb995dae8657c750873f5fdc07a3', '[\"*\"]', '2026-12-01 18:37:23', NULL, '2026-12-01 18:32:18', '2026-12-01 18:37:23'),
(54, 'App\\Models\\User', 3, 'soqs-auth-token', '81e543335ec722035e85284dfaa07d201f7c74c7f0d2edea4e30399b139ea770', '[\"*\"]', '2026-12-01 18:38:40', NULL, '2026-12-01 18:33:50', '2026-12-01 18:38:40'),
(55, 'App\\Models\\User', 1, 'soqs-auth-token', 'b0137e4c2ea7b21737eea9861ebc15489ac9832363bf785549c60e20bdbb95bc', '[\"*\"]', '2026-12-01 18:39:27', NULL, '2026-12-01 18:38:55', '2026-12-01 18:39:27'),
(56, 'App\\Models\\User', 2, 'soqs-auth-token', '32649a098ab37f3477c38ae4e258e59cf414084fa0014949bb9a1c981ac1c734', '[\"*\"]', '2026-12-05 11:34:45', NULL, '2026-12-05 11:14:41', '2026-12-05 11:34:45'),
(58, 'App\\Models\\User', 4, 'soqs-auth-token', 'd6473781e565e618d67b9afc1f3f5a854a0c099dcc2664a048773ae3706d01a4', '[\"*\"]', '2026-12-05 11:22:27', NULL, '2026-12-05 11:17:31', '2026-12-05 11:22:27'),
(59, 'App\\Models\\User', 2, 'soqs-auth-token', '40d171fae5ce037a2b2efc50e1ddab9308806a820896d01a6d8abdb87395ec9d', '[\"*\"]', '2026-12-05 16:52:56', NULL, '2026-12-05 15:49:39', '2026-12-05 16:52:56'),
(63, 'App\\Models\\User', 3, 'soqs-auth-token', 'b5c87a0de2872792fa3e21bfe439ec845c56c6c8873a311e4858d4782809146e', '[\"*\"]', '2026-12-05 16:32:49', NULL, '2026-12-05 16:32:48', '2026-12-05 16:32:49'),
(64, 'App\\Models\\User', 3, 'soqs-auth-token', 'bde23de127a6301bcd7acaa1c41714af6718d79e3944dfa0bc2da4afb5eb4432', '[\"*\"]', '2026-12-05 16:37:14', NULL, '2026-12-05 16:37:14', '2026-12-05 16:37:14'),
(65, 'App\\Models\\User', 3, 'soqs-auth-token', '767a22e21101ea45951a8bc6bfb7e6fe03b1033d1716afe3acc8f191b475f118', '[\"*\"]', '2026-12-05 16:52:34', NULL, '2026-12-05 16:38:16', '2026-12-05 16:52:34'),
(66, 'App\\Models\\User', 4, 'soqs-auth-token', '6e2ed9baa4b320b92643bbc89400153d3c629c52cb4a702cc157acb898c52943', '[\"*\"]', '2026-12-05 17:01:04', NULL, '2026-12-05 16:42:26', '2026-12-05 17:01:04'),
(68, 'App\\Models\\User', 2, 'soqs-auth-token', 'd1746bd7ba9deb760b5501b27d961dd9a74754b2450eec46c7b510d41eb8da69', '[\"*\"]', '2026-12-05 17:19:23', NULL, '2026-12-05 17:19:08', '2026-12-05 17:19:23'),
(69, 'App\\Models\\User', 1, 'soqs-auth-token', '4a383d201a999b4f7618a6191abb659340dd64772a853c206a80699f8944ece1', '[\"*\"]', '2026-12-08 11:46:40', NULL, '2026-12-08 11:46:34', '2026-12-08 11:46:40');

-- --------------------------------------------------------

--
-- بنية الجدول `questions`
--

CREATE TABLE `questions` (
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `lecture_name` varchar(120) NOT NULL DEFAULT 'Lecture 1',
  `question_type` varchar(30) NOT NULL DEFAULT 'mcq',
  `question_text` text NOT NULL,
  `marks` decimal(5,2) NOT NULL DEFAULT 1.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `questions`
--

INSERT INTO `questions` (`question_id`, `course_id`, `lecture_name`, `question_type`, `question_text`, `marks`) VALUES
(1, 1, 'Lecture 1', 'mcq', 'Which data type is used to store whole numbers in C++/Java?', 2.00),
(2, 1, 'Lecture 1', 'true_false', 'A variable name in programming can start with a number.', 1.00),
(3, 1, 'Lecture 1', 'essay', '. Explain the difference between a Compiler and an Interpreter', 4.00),
(4, 1, 'Lecture 2', 'mcq', 'Which loop executes its body at least once before checking the condition?', 2.00),
(5, 1, 'Lecture 2', 'true_false', 'Array indexing in C++, Java, and Python starts at 0', 1.00),
(6, 2, 'Lecture 1', 'mcq', 'Which key uniquely identifies each record in a relational database table?', 2.00),
(7, 2, 'Lecture 1', 'true_false', 'A table can have more than one Primary Key.', 1.00),
(8, 2, 'Lecture 1', 'essay', 'What is Normalization in databases, and why is it important?', 4.00),
(9, 2, 'Lecture 2', 'mcq', 'Which SQL statement is used to extract data from a database?', 2.00),
(10, 2, 'Lecture 2', 'true_false', 'The SQL DROP TABLE command deletes only the rows while keeping the table structure.', 1.00),
(11, 3, 'Lecture 1', 'mcq', 'Which test was proposed to determine if a machine can exhibit human-like intelligence?', 2.00),
(12, 3, 'Lecture 1', 'true_false', 'An Intelligent Agent perceives its environment through sensors and acts upon it through actuators.', 1.00),
(13, 3, 'Lecture 1', 'essay', 'Compare Supervised Learning and Unsupervised Learning with one real-world example for each.', 4.00),
(14, 3, 'Lecture 2', 'mcq', 'In a Decision Tree, what do the leaf nodes represent?', 2.00),
(15, 3, 'Lecture 2', 'true_false', 'Overfitting occurs when a model learns the training data too well, including noise, and performs poorly on new data.', 1.00),
(16, 4, 'Lecture 1', 'mcq', 'Which HTTP status code indicates that a requested page was not  found on the server?', 2.00),
(17, 4, 'Lecture 1', 'true_false', 'HTML is a server-side programming language used to query databases.', 1.00),
(19, 4, 'Lecture 2', 'mcq', 'In the MVC architectural pattern, which component handles • business logic and database interaction?', 2.00),
(20, 4, 'Lecture 2', 'true_false', 'HTTPS encrypts communication between the client browser and the web server using TLS/SSL.', 1.00),
(21, 4, 'Lecture 1', 'essay', 'Explain the role of RESTful APIs in separating the Frontend from the Backend.', 4.00);

-- --------------------------------------------------------

--
-- بنية الجدول `question_options`
--

CREATE TABLE `question_options` (
  `option_id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `option_text` text NOT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `question_options`
--

INSERT INTO `question_options` (`option_id`, `question_id`, `option_text`, `is_correct`) VALUES
(1, 1, 'int', 1),
(2, 1, 'float', 0),
(3, 1, 'boolean', 0),
(4, 1, 'string', 0),
(9, 4, 'foreach', 0),
(10, 4, 'do-while', 1),
(11, 4, 'for', 0),
(12, 4, 'while', 0),
(15, 6, 'Foreign Key', 0),
(16, 6, 'Primary Key', 1),
(17, 6, 'Candidate Key', 0),
(18, 6, 'Composite Key', 0),
(21, 9, 'GET', 0),
(22, 9, 'EXTRACT', 0),
(23, 9, 'OPEN', 0),
(24, 9, 'SELECT', 1),
(27, 11, 'Turing Test', 1),
(28, 11, 'Lovelace Test', 0),
(29, 11, 'Moore\'s Test', 0),
(30, 11, 'Shannon Test', 0),
(33, 14, 'Input features', 0),
(34, 14, 'Final class labels or decisions', 1),
(35, 14, 'Splitting conditions', 0),
(36, 14, 'Missing values', 0),
(39, 16, '301', 0),
(40, 16, '200', 0),
(41, 16, '404', 1),
(42, 16, '500', 0),
(43, 17, 'True', 0),
(44, 17, 'False', 1),
(49, 20, 'True', 1),
(50, 20, 'False', 0),
(51, 19, 'Controller', 0),
(52, 19, 'Model', 1),
(53, 19, 'View', 0),
(54, 19, 'Router', 0),
(55, 15, 'True', 1),
(56, 15, 'False', 0),
(57, 12, 'True', 1),
(58, 12, 'False', 0),
(59, 10, 'True', 0),
(60, 10, 'False', 1),
(61, 7, 'True', 0),
(62, 7, 'False', 1),
(63, 5, 'True', 1),
(64, 5, 'False', 0),
(65, 2, 'True', 0),
(66, 2, 'False', 1);

-- --------------------------------------------------------

--
-- بنية الجدول `quizzes`
--

CREATE TABLE `quizzes` (
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `duration_minutes` int(11) NOT NULL DEFAULT 30,
  `pass_percentage` decimal(5,2) NOT NULL DEFAULT 50.00,
  `available_from` datetime DEFAULT NULL,
  `available_until` datetime DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `result_release_mode` varchar(30) NOT NULL DEFAULT 'immediate',
  `results_released` tinyint(1) NOT NULL DEFAULT 1,
  `questions_per_page` int(11) NOT NULL DEFAULT 1,
  `exam_mode` varchar(30) NOT NULL DEFAULT 'fixed',
  `allow_backtracking` tinyint(1) NOT NULL DEFAULT 1,
  `section_rules` text DEFAULT NULL,
  `show_answers` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `quizzes`
--

INSERT INTO `quizzes` (`quiz_id`, `course_id`, `title`, `duration_minutes`, `pass_percentage`, `available_from`, `available_until`, `is_published`, `result_release_mode`, `results_released`, `questions_per_page`, `exam_mode`, `allow_backtracking`, `section_rules`, `show_answers`) VALUES
(1, 3, 'midExam', 5, 50.00, '2026-11-24 17:02:00', '2026-11-24 17:09:00', 1, 'after_end', 0, 2, 'random_pool', 0, '{\"random_count\":5,\"marks_each\":2}', 1),
(2, 2, 'shortQuiz2', 5, 2.50, '2026-11-25 14:59:00', '2026-11-25 15:05:00', 1, 'immediate', 1, 2, 'sectioned', 0, '[{\"lecture\":\"Lecture 2\",\"count\":2,\"marks_each\":2},{\"lecture\":\"Lecture 1\",\"count\":2,\"marks_each\":2}]', 1),
(3, 3, 'shortQuiz3', 2, 50.00, '2026-11-25 15:03:00', '2026-11-25 15:05:00', 1, 'manual', 1, 1, 'random_pool', 0, '{\"random_count\":5,\"marks_each\":2}', 1),
(4, 2, 'shortQuiz4', 5, 50.00, '2026-11-25 17:58:00', '2026-11-25 17:59:00', 1, 'manual', 1, 2, 'fixed', 0, '{\"type_order\":\"true_false,mcq,essay\"}', 0),
(5, 2, 'shortQuiz5', 1, 5.00, '2026-11-25 18:01:00', '2026-11-25 18:03:00', 1, 'manual', 1, 2, 'fixed', 1, '{\"type_order\":\"true_false,mcq,essay\"}', 1),
(6, 1, 'shortQuiz6', 30, 50.00, '2026-11-25 18:09:00', '2026-11-25 18:11:00', 1, 'after_end', 0, 1, 'random_pool', 1, '{\"type_order\":\"mixed\",\"random_count\":5,\"marks_each\":2}', 0),
(7, 3, 'shortQuiz4', 30, 50.00, '2026-12-05 13:17:00', '2026-12-05 13:21:00', 1, 'immediate', 1, 2, 'fixed', 1, '{\"type_order\":\"mixed\"}', 1),
(8, 4, 'shortQuiz5', 5, 50.00, '2026-12-05 17:53:00', '2026-12-05 17:59:00', 1, 'manual', 1, 2, 'fixed', 1, '{\"type_order\":\"mixed\"}', 1),
(9, 4, 'shortQuiz6', 2, 50.00, '2026-12-05 18:26:00', '2026-12-05 18:44:00', 1, 'manual', 1, 1, 'random_pool', 1, '{\"type_order\":\"mixed\",\"random_count\":5,\"marks_each\":2}', 0);

-- --------------------------------------------------------

--
-- بنية الجدول `quiz_attempts`
--

CREATE TABLE `quiz_attempts` (
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `started_at` datetime NOT NULL,
  `ended_at` datetime DEFAULT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `is_flagged` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `quiz_attempts`
--

INSERT INTO `quiz_attempts` (`attempt_id`, `user_id`, `quiz_id`, `started_at`, `ended_at`, `score`, `is_flagged`) VALUES
(1, 3, 1, '2026-11-24 17:04:23', '2026-11-24 17:06:17', 85.00, 0),
(2, 3, 1, '2026-11-24 17:06:49', '2026-11-24 17:06:56', 0.00, 0),
(3, 3, 2, '2026-11-25 14:43:15', NULL, NULL, 1),
(4, 3, 2, '2026-11-25 14:56:15', '2026-11-25 14:57:24', 23.08, 0),
(5, 3, 3, '2026-11-25 15:03:37', '2026-11-25 15:04:03', 20.00, 0),
(6, 3, 4, '2026-11-25 17:22:01', '2026-11-25 17:30:04', 35.00, 1),
(7, 4, 4, '2026-11-25 17:50:12', '2026-11-25 17:50:47', 35.00, 0),
(8, 3, 5, '2026-11-25 18:01:26', '2026-11-25 18:02:31', 25.00, 1),
(9, 3, 6, '2026-11-25 18:09:23', '2026-11-25 18:10:31', 80.00, 1),
(10, 3, 7, '2026-12-01 20:34:26', '2026-12-01 20:36:03', 70.00, 1),
(11, 4, 7, '2026-12-05 13:17:37', '2026-12-05 13:22:28', 20.00, 1),
(12, 3, 8, '2026-12-05 17:53:09', '2026-12-05 17:56:00', 35.00, 1),
(13, 4, 8, '2026-12-05 17:58:26', '2026-12-05 17:59:41', 80.00, 0),
(14, 4, 9, '2026-12-05 18:26:27', '2026-12-05 18:28:28', 60.00, 1),
(15, 3, 9, '2026-12-05 18:38:23', '2026-12-05 18:39:38', 70.00, 1);

-- --------------------------------------------------------

--
-- بنية الجدول `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `marks` decimal(5,2) NOT NULL DEFAULT 1.00,
  `sort_order` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `quiz_questions`
--

INSERT INTO `quiz_questions` (`id`, `quiz_id`, `question_id`, `marks`, `sort_order`) VALUES
(21, 1, 11, 2.00, 1),
(22, 1, 12, 1.00, 2),
(23, 1, 15, 1.00, 3),
(24, 1, 14, 2.00, 4),
(25, 1, 13, 4.00, 5),
(36, 3, 12, 1.00, 1),
(37, 3, 15, 1.00, 2),
(38, 3, 14, 2.00, 3),
(39, 3, 13, 4.00, 4),
(40, 3, 11, 2.00, 5),
(61, 4, 10, 1.00, 1),
(62, 4, 9, 2.00, 2),
(63, 4, 7, 1.00, 3),
(64, 4, 6, 2.00, 4),
(65, 4, 8, 4.00, 5),
(66, 5, 10, 1.00, 1),
(67, 5, 9, 2.00, 2),
(68, 5, 8, 4.00, 3),
(69, 5, 6, 2.00, 4),
(70, 5, 7, 1.00, 5),
(71, 6, 5, 1.00, 1),
(72, 6, 4, 2.00, 2),
(73, 6, 3, 4.00, 3),
(74, 6, 1, 2.00, 4),
(75, 6, 2, 1.00, 5),
(86, 7, 15, 1.00, 1),
(87, 7, 14, 2.00, 2),
(88, 7, 13, 4.00, 3),
(89, 7, 12, 1.00, 4),
(90, 7, 11, 2.00, 5),
(101, 8, 21, 4.00, 1),
(102, 8, 20, 1.00, 2),
(103, 8, 19, 2.00, 3),
(104, 8, 17, 1.00, 4),
(105, 8, 16, 2.00, 5),
(116, 9, 21, 4.00, 1),
(117, 9, 20, 1.00, 2),
(118, 9, 19, 2.00, 3),
(119, 9, 16, 2.00, 4),
(120, 9, 17, 1.00, 5);

-- --------------------------------------------------------

--
-- بنية الجدول `roles`
--

CREATE TABLE `roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `role_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`) VALUES
(1, 'admin'),
(2, 'instructor'),
(3, 'student');

-- --------------------------------------------------------

--
-- بنية الجدول `student_answers`
--

CREATE TABLE `student_answers` (
  `answer_id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `selected_option_id` bigint(20) UNSIGNED DEFAULT NULL,
  `essay_answer` text DEFAULT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `awarded_marks` decimal(5,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `student_answers`
--

INSERT INTO `student_answers` (`answer_id`, `attempt_id`, `question_id`, `selected_option_id`, `essay_answer`, `is_correct`, `awarded_marks`) VALUES
(1, 1, 11, NULL, NULL, 0, 0.00),
(2, 1, 12, 57, NULL, 1, 2.00),
(3, 1, 13, NULL, 'i dont know', 1, 2.50),
(4, 1, 14, 34, NULL, 1, 2.00),
(5, 1, 15, 55, NULL, 1, 2.00),
(6, 2, 11, NULL, NULL, 0, 0.00),
(7, 2, 12, NULL, NULL, 0, 0.00),
(8, 2, 13, NULL, NULL, 0, 0.00),
(9, 2, 14, NULL, NULL, 0, 0.00),
(10, 2, 15, NULL, NULL, 0, 0.00),
(11, 4, 6, NULL, NULL, 0, 0.00),
(12, 4, 7, 62, NULL, 1, 3.00),
(13, 4, 8, NULL, 'uiyetghbbue97', 0, 0.00),
(14, 4, 9, 22, NULL, 0, 0.00),
(15, 4, 10, 59, NULL, 0, 0.00),
(16, 5, 11, 30, NULL, 0, 0.00),
(17, 5, 12, 58, NULL, 0, 0.00),
(18, 5, 13, NULL, 'asdfd65', 0, 0.00),
(19, 5, 14, 33, NULL, 0, 0.00),
(20, 5, 15, 55, NULL, 1, 2.00),
(21, 6, 6, 16, NULL, 1, 2.00),
(22, 6, 7, 61, NULL, 0, 0.00),
(23, 6, 8, NULL, 'important because', 1, 1.50),
(24, 6, 9, 21, NULL, 0, 0.00),
(25, 6, 10, 59, NULL, 0, 0.00),
(26, 7, 6, 18, NULL, 0, 0.00),
(27, 7, 7, 61, NULL, 0, 0.00),
(28, 7, 8, NULL, 'mlkjkvhcgj', 1, 2.50),
(29, 7, 9, 22, NULL, 0, 0.00),
(30, 7, 10, 60, NULL, 1, 1.00),
(31, 8, 6, 18, NULL, 0, 0.00),
(32, 8, 7, 62, NULL, 1, 1.00),
(33, 8, 8, NULL, NULL, 1, 0.50),
(34, 8, 9, 22, NULL, 0, 0.00),
(35, 8, 10, 60, NULL, 1, 1.00),
(36, 9, 1, 1, NULL, 1, 2.00),
(37, 9, 2, 66, NULL, 1, 2.00),
(38, 9, 3, NULL, NULL, 0, 0.00),
(39, 9, 4, 10, NULL, 1, 2.00),
(40, 9, 5, 63, NULL, 1, 2.00),
(41, 10, 11, 30, NULL, 0, 0.00),
(42, 10, 12, 57, NULL, 1, 1.00),
(43, 10, 13, NULL, 'yyyy', 1, 4.00),
(44, 10, 14, 34, NULL, 1, 2.00),
(45, 10, 15, 56, NULL, 0, 0.00),
(46, 11, 11, NULL, NULL, 0, 0.00),
(47, 11, 12, 57, NULL, 1, 1.00),
(48, 11, 13, NULL, 'qqqq', 0, 0.00),
(49, 11, 14, 33, NULL, 0, 0.00),
(50, 11, 15, 55, NULL, 1, 1.00),
(51, 12, 16, 41, NULL, 1, 2.00),
(52, 12, 17, 43, NULL, 0, 0.00),
(53, 12, 19, 53, NULL, 0, 0.00),
(54, 12, 20, 49, NULL, 1, 1.00),
(55, 12, 21, NULL, 'test', 1, 0.50),
(56, 13, 16, 41, NULL, 1, 2.00),
(57, 13, 17, 44, NULL, 1, 1.00),
(58, 13, 19, 51, NULL, 0, 0.00),
(59, 13, 20, 49, NULL, 1, 1.00),
(60, 13, 21, NULL, 'whyyyyyyyyyyyyyyyyyyyyyyyyyy', 1, 4.00),
(61, 14, 16, 41, NULL, 1, 1.00),
(62, 14, 17, 44, NULL, 1, 1.00),
(63, 14, 19, 52, NULL, 1, 1.00),
(64, 14, 20, 50, NULL, 0, 0.00),
(65, 14, 21, NULL, NULL, 0, 0.00),
(66, 15, 16, 41, NULL, 1, 1.00),
(67, 15, 17, 44, NULL, 1, 1.00),
(68, 15, 19, 52, NULL, 1, 1.00),
(69, 15, 20, 50, NULL, 0, 0.00),
(70, 15, 21, NULL, 'good job', 1, 4.00);

-- --------------------------------------------------------

--
-- بنية الجدول `suspicious_alerts`
--

CREATE TABLE `suspicious_alerts` (
  `alert_id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `alert_type` varchar(200) NOT NULL,
  `confidence_score` decimal(4,2) NOT NULL DEFAULT 0.85,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `suspicious_alerts`
--

INSERT INTO `suspicious_alerts` (`alert_id`, `attempt_id`, `alert_type`, `confidence_score`, `created_at`) VALUES
(1, 6, 'Excessive Tab/Focus Switching', 0.88, '2026-11-25 15:30:04'),
(2, 8, 'Excessive Tab/Focus Switching', 0.90, '2026-11-25 16:02:19'),
(3, 9, 'Excessive Tab/Focus Switching', 0.90, '2026-11-25 16:09:48'),
(4, 9, 'Unauthorized Copy/Paste Attempt', 0.95, '2026-11-25 16:10:24'),
(5, 9, 'Excessive Tab/Focus Switching', 0.88, '2026-11-25 16:10:31'),
(6, 10, 'Excessive Tab/Focus Switching', 0.90, '2026-12-01 18:35:28'),
(7, 10, 'Excessive Tab/Focus Switching', 0.88, '2026-12-01 18:36:03'),
(8, 11, 'Unauthorized Copy/Paste Attempt', 0.95, '2026-12-05 11:22:20'),
(9, 11, 'Intentional Network Disconnect', 0.92, '2026-12-05 11:19:42'),
(10, 11, 'Intentional Network Disconnect', 0.92, '2026-12-05 11:19:50'),
(11, 11, 'Intentional Network Disconnect', 0.92, '2026-12-05 11:22:12'),
(12, 11, 'Excessive Tab/Focus Switching', 0.88, '2026-12-05 11:22:28'),
(13, 12, 'Unauthorized Copy/Paste Attempt', 0.95, '2026-12-05 15:55:22'),
(14, 12, 'Intentional Network Disconnect', 0.92, '2026-12-05 15:53:54'),
(15, 12, 'Intentional Network Disconnect', 0.92, '2026-12-05 15:55:14'),
(16, 12, 'Intentional Network Disconnect', 0.92, '2026-12-05 15:55:54'),
(17, 12, 'Excessive Tab/Focus Switching', 0.88, '2026-12-05 15:56:00'),
(18, 14, 'Repeated Cursor Exit from Exam Area', 0.85, '2026-12-05 16:26:54'),
(19, 14, 'Excessive Tab/Focus Switching', 0.90, '2026-12-05 16:26:56'),
(20, 14, 'Unauthorized Copy/Paste Attempt', 0.96, '2026-12-05 16:28:15'),
(21, 14, 'Excessive Tab/Focus Switching', 0.88, '2026-12-05 16:28:28'),
(22, 15, 'Screenshot Attempt Detected', 0.96, '2026-12-05 16:39:13'),
(23, 15, 'Unauthorized Copy/Paste Attempt', 0.96, '2026-12-05 16:39:34'),
(24, 15, 'Excessive Tab/Focus Switching', 0.88, '2026-12-05 16:39:38');

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`user_id`, `role_id`, `username`, `email`, `password_hash`, `created_at`) VALUES
(1, 1, 'Administrator', 'admin@smartquiz.com', '$2y$10$AqpL4FXfVggcaLyNyNe5gOZPKdb0eHfwupDWRdJzNc1VuS6piuYy6', '2026-11-24 11:08:29'),
(2, 2, 'Instructor', 'instructor@smartquiz.com', '$2y$10$o3wazanbC1.ru/da1llW6.9w0vtin5CQBdyRUY3uziJ0vUO9vuXhC', '2026-11-24 11:08:29'),
(3, 3, 'Student', 'student@smartquiz.com', '$2y$10$z2IpBhBfrt99gVRzLXFn0.I/I/JaH2o8oaNOJnfbmTi652RtUoHIu', '2026-11-24 11:08:29'),
(4, 3, 'Student2', 'student2@smartquiz.com', '$2y$10$pT/6/89.cUujSeWQmkFm4OFfCTRQkLeAO/szvxcy4cdr0kCZpHCGm', '2026-11-25 15:47:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`activity_id`);

--
-- Indexes for table `backups`
--
ALTER TABLE `backups`
  ADD PRIMARY KEY (`backup_id`);

--
-- Indexes for table `behavior_logs`
--
ALTER TABLE `behavior_logs`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `connection_logs`
--
ALTER TABLE `connection_logs`
  ADD PRIMARY KEY (`conn_id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`course_id`),
  ADD KEY `courses_created_by_foreign` (`created_by`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`question_id`),
  ADD KEY `questions_course_id_foreign` (`course_id`);

--
-- Indexes for table `question_options`
--
ALTER TABLE `question_options`
  ADD PRIMARY KEY (`option_id`),
  ADD KEY `question_options_question_id_foreign` (`question_id`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`quiz_id`),
  ADD KEY `quizzes_course_id_foreign` (`course_id`);

--
-- Indexes for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD PRIMARY KEY (`attempt_id`),
  ADD KEY `quiz_attempts_user_id_foreign` (`user_id`),
  ADD KEY `quiz_attempts_quiz_id_foreign` (`quiz_id`);

--
-- Indexes for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quiz_questions_quiz_id_foreign` (`quiz_id`),
  ADD KEY `quiz_questions_question_id_foreign` (`question_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `roles_role_name_unique` (`role_name`);

--
-- Indexes for table `student_answers`
--
ALTER TABLE `student_answers`
  ADD PRIMARY KEY (`answer_id`),
  ADD KEY `student_answers_attempt_id_foreign` (`attempt_id`),
  ADD KEY `student_answers_question_id_foreign` (`question_id`);

--
-- Indexes for table `suspicious_alerts`
--
ALTER TABLE `suspicious_alerts`
  ADD PRIMARY KEY (`alert_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `activity_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `backups`
--
ALTER TABLE `backups`
  MODIFY `backup_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `behavior_logs`
--
ALTER TABLE `behavior_logs`
  MODIFY `log_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `connection_logs`
--
ALTER TABLE `connection_logs`
  MODIFY `conn_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `course_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `question_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `question_options`
--
ALTER TABLE `question_options`
  MODIFY `option_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `quiz_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  MODIFY `attempt_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `student_answers`
--
ALTER TABLE `student_answers`
  MODIFY `answer_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `suspicious_alerts`
--
ALTER TABLE `suspicious_alerts`
  MODIFY `alert_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- قيود الجداول `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`) ON DELETE CASCADE;

--
-- قيود الجداول `question_options`
--
ALTER TABLE `question_options`
  ADD CONSTRAINT `question_options_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`question_id`) ON DELETE CASCADE;

--
-- قيود الجداول `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `quizzes_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`) ON DELETE CASCADE;

--
-- قيود الجداول `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD CONSTRAINT `quiz_attempts_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`quiz_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quiz_attempts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- قيود الجداول `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD CONSTRAINT `quiz_questions_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`question_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quiz_questions_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`quiz_id`) ON DELETE CASCADE;

--
-- قيود الجداول `student_answers`
--
ALTER TABLE `student_answers`
  ADD CONSTRAINT `student_answers_attempt_id_foreign` FOREIGN KEY (`attempt_id`) REFERENCES `quiz_attempts` (`attempt_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_answers_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`question_id`) ON DELETE CASCADE;

--
-- قيود الجداول `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
