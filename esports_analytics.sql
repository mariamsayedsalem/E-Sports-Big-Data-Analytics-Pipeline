-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 10:32 PM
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
-- Database: `esports_analytics`
--

-- --------------------------------------------------------

--
-- Table structure for table `metric_apm`
--

CREATE TABLE `metric_apm` (
  `id` bigint(20) NOT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `match_id` varchar(100) DEFAULT NULL,
  `map_name` varchar(100) DEFAULT NULL,
  `player_id` varchar(100) DEFAULT NULL,
  `minute_index` bigint(20) DEFAULT NULL,
  `action_count` bigint(20) DEFAULT NULL,
  `apm` double DEFAULT NULL,
  `metric_name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metric_apm`
--

INSERT INTO `metric_apm` (`id`, `batch_id`, `match_id`, `map_name`, `player_id`, `minute_index`, `action_count`, `apm`, `metric_name`, `created_at`) VALUES
(1, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 0, 9, 9, 'apm', '2026-12-06 21:20:14'),
(2, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 0, 6, 6, 'apm', '2026-12-06 21:20:14'),
(3, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 1, 21, 21, 'apm', '2026-12-06 21:20:14'),
(4, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 1, 51, 51, 'apm', '2026-12-06 21:20:14'),
(5, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 1, 9, 9, 'apm', '2026-12-06 21:20:14'),
(6, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 1, 60, 60, 'apm', '2026-12-06 21:20:14'),
(7, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 2, 3, 3, 'apm', '2026-12-06 21:20:14'),
(8, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 2, 15, 15, 'apm', '2026-12-06 21:20:14'),
(9, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 2, 9, 9, 'apm', '2026-12-06 21:20:14'),
(10, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 3, 51, 51, 'apm', '2026-12-06 21:20:14'),
(11, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 3, 12, 12, 'apm', '2026-12-06 21:20:14'),
(12, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 3, 93, 93, 'apm', '2026-12-06 21:20:14'),
(13, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 4, 3, 3, 'apm', '2026-12-06 21:20:14'),
(14, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 5, 33, 33, 'apm', '2026-12-06 21:20:14'),
(15, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 7, 39, 39, 'apm', '2026-12-06 21:20:14'),
(16, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 8, 51, 51, 'apm', '2026-12-06 21:20:14'),
(17, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 8, 30, 30, 'apm', '2026-12-06 21:20:14'),
(18, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 8, 3, 3, 'apm', '2026-12-06 21:20:14'),
(19, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 8, 3, 3, 'apm', '2026-12-06 21:20:14'),
(20, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 9, 30, 30, 'apm', '2026-12-06 21:20:14'),
(21, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 10, 3, 3, 'apm', '2026-12-06 21:20:14'),
(22, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 10, 6, 6, 'apm', '2026-12-06 21:20:14'),
(23, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 11, 27, 27, 'apm', '2026-12-06 21:20:14'),
(24, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 11, 6, 6, 'apm', '2026-12-06 21:20:14'),
(25, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 11, 3, 3, 'apm', '2026-12-06 21:20:14'),
(26, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 12, 6, 6, 'apm', '2026-12-06 21:20:14'),
(27, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 12, 9, 9, 'apm', '2026-12-06 21:20:14'),
(28, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 13, 33, 33, 'apm', '2026-12-06 21:20:14'),
(29, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 13, 66, 66, 'apm', '2026-12-06 21:20:14'),
(30, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 14, 12, 12, 'apm', '2026-12-06 21:20:14'),
(31, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 14, 6, 6, 'apm', '2026-12-06 21:20:14'),
(32, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 18, 72, 72, 'apm', '2026-12-06 21:20:14'),
(33, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 18, 15, 15, 'apm', '2026-12-06 21:20:14'),
(34, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 18, 12, 12, 'apm', '2026-12-06 21:20:14'),
(35, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 18, 21, 21, 'apm', '2026-12-06 21:20:14'),
(36, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 20, 12, 12, 'apm', '2026-12-06 21:20:14'),
(37, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 20, 6, 6, 'apm', '2026-12-06 21:20:14'),
(38, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 22, 42, 42, 'apm', '2026-12-06 21:20:14'),
(39, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 22, 30, 30, 'apm', '2026-12-06 21:20:14'),
(40, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 22, 15, 15, 'apm', '2026-12-06 21:20:14'),
(41, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 22, 15, 15, 'apm', '2026-12-06 21:20:14'),
(42, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 23, 18, 18, 'apm', '2026-12-06 21:20:14'),
(43, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 24, 81, 81, 'apm', '2026-12-06 21:20:14'),
(44, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 25, 15, 15, 'apm', '2026-12-06 21:20:14'),
(45, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 26, 12, 12, 'apm', '2026-12-06 21:20:14'),
(46, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 26, 6, 6, 'apm', '2026-12-06 21:20:14'),
(47, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 26, 3, 3, 'apm', '2026-12-06 21:20:14'),
(48, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 27, 54, 54, 'apm', '2026-12-06 21:20:14'),
(49, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 27, 12, 12, 'apm', '2026-12-06 21:20:14'),
(50, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 28, 87, 87, 'apm', '2026-12-06 21:20:14'),
(51, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 28, 9, 9, 'apm', '2026-12-06 21:20:14'),
(52, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 29, 15, 15, 'apm', '2026-12-06 21:20:14'),
(53, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 30, 12, 12, 'apm', '2026-12-06 21:20:14'),
(54, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 30, 9, 9, 'apm', '2026-12-06 21:20:14'),
(55, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 30, 3, 3, 'apm', '2026-12-06 21:20:14'),
(56, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 31, 18, 18, 'apm', '2026-12-06 21:20:14'),
(57, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 31, 3, 3, 'apm', '2026-12-06 21:20:14'),
(58, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 31, 78, 78, 'apm', '2026-12-06 21:20:14'),
(59, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 31, 3, 3, 'apm', '2026-12-06 21:20:14'),
(60, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 34, 6, 6, 'apm', '2026-12-06 21:20:14'),
(61, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 34, 18, 18, 'apm', '2026-12-06 21:20:14'),
(62, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 34, 33, 33, 'apm', '2026-12-06 21:20:14'),
(63, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 35, 72, 72, 'apm', '2026-12-06 21:20:14'),
(64, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 35, 18, 18, 'apm', '2026-12-06 21:20:14'),
(65, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 35, 42, 42, 'apm', '2026-12-06 21:20:14'),
(66, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 36, 51, 51, 'apm', '2026-12-06 21:20:14'),
(67, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 36, 51, 51, 'apm', '2026-12-06 21:20:14'),
(68, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 39, 42, 42, 'apm', '2026-12-06 21:20:14'),
(69, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 39, 3, 3, 'apm', '2026-12-06 21:20:14'),
(70, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 39, 21, 21, 'apm', '2026-12-06 21:20:14'),
(71, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 39, 6, 6, 'apm', '2026-12-06 21:20:14'),
(72, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 40, 27, 27, 'apm', '2026-12-06 21:20:14'),
(73, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 40, 12, 12, 'apm', '2026-12-06 21:20:14'),
(74, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 42, 36, 36, 'apm', '2026-12-06 21:20:14'),
(75, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 42, 12, 12, 'apm', '2026-12-06 21:20:14'),
(76, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 42, 12, 12, 'apm', '2026-12-06 21:20:14'),
(77, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 42, 6, 6, 'apm', '2026-12-06 21:20:14'),
(78, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 0, 21, 21, 'apm', '2026-12-06 21:20:14'),
(79, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 0, 12, 12, 'apm', '2026-12-06 21:20:14'),
(80, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 0, 3, 3, 'apm', '2026-12-06 21:20:14'),
(81, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 1, 6, 6, 'apm', '2026-12-06 21:20:14'),
(82, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 1, 36, 36, 'apm', '2026-12-06 21:20:14'),
(83, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 3, 42, 42, 'apm', '2026-12-06 21:20:14'),
(84, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 4, 6, 6, 'apm', '2026-12-06 21:20:14'),
(85, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 5, 63, 63, 'apm', '2026-12-06 21:20:14'),
(86, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 5, 18, 18, 'apm', '2026-12-06 21:20:14'),
(87, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 6, 3, 3, 'apm', '2026-12-06 21:20:14'),
(88, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 6, 18, 18, 'apm', '2026-12-06 21:20:14'),
(89, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 6, 3, 3, 'apm', '2026-12-06 21:20:14'),
(90, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 7, 42, 42, 'apm', '2026-12-06 21:20:14'),
(91, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 7, 6, 6, 'apm', '2026-12-06 21:20:14'),
(92, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 7, 90, 90, 'apm', '2026-12-06 21:20:14'),
(93, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 7, 15, 15, 'apm', '2026-12-06 21:20:14'),
(94, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 7, 15, 15, 'apm', '2026-12-06 21:20:14'),
(95, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 8, 24, 24, 'apm', '2026-12-06 21:20:14'),
(96, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 9, 27, 27, 'apm', '2026-12-06 21:20:14'),
(97, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 9, 36, 36, 'apm', '2026-12-06 21:20:14'),
(98, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 12, 21, 21, 'apm', '2026-12-06 21:20:14'),
(99, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 12, 9, 9, 'apm', '2026-12-06 21:20:14'),
(100, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 12, 15, 15, 'apm', '2026-12-06 21:20:14'),
(101, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 12, 18, 18, 'apm', '2026-12-06 21:20:14'),
(102, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 12, 9, 9, 'apm', '2026-12-06 21:20:14'),
(103, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 13, 60, 60, 'apm', '2026-12-06 21:20:14'),
(104, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 13, 18, 18, 'apm', '2026-12-06 21:20:14'),
(105, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 13, 21, 21, 'apm', '2026-12-06 21:20:14'),
(106, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 14, 24, 24, 'apm', '2026-12-06 21:20:14'),
(107, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 14, 36, 36, 'apm', '2026-12-06 21:20:14'),
(108, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 14, 6, 6, 'apm', '2026-12-06 21:20:14'),
(109, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 15, 30, 30, 'apm', '2026-12-06 21:20:14'),
(110, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 15, 123, 123, 'apm', '2026-12-06 21:20:14'),
(111, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 15, 33, 33, 'apm', '2026-12-06 21:20:14'),
(112, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 15, 9, 9, 'apm', '2026-12-06 21:20:14'),
(113, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 18, 72, 72, 'apm', '2026-12-06 21:20:14'),
(114, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 18, 33, 33, 'apm', '2026-12-06 21:20:14'),
(115, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 19, 51, 51, 'apm', '2026-12-06 21:20:14'),
(116, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 19, 93, 93, 'apm', '2026-12-06 21:20:14'),
(117, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 19, 45, 45, 'apm', '2026-12-06 21:20:14'),
(118, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 20, 51, 51, 'apm', '2026-12-06 21:20:14'),
(119, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 20, 15, 15, 'apm', '2026-12-06 21:20:14'),
(120, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 21, 12, 12, 'apm', '2026-12-06 21:20:14'),
(121, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 22, 33, 33, 'apm', '2026-12-06 21:20:14'),
(122, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 23, 18, 18, 'apm', '2026-12-06 21:20:14'),
(123, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 24, 24, 24, 'apm', '2026-12-06 21:20:14'),
(124, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 24, 66, 66, 'apm', '2026-12-06 21:20:14'),
(125, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 25, 18, 18, 'apm', '2026-12-06 21:20:14'),
(126, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 25, 21, 21, 'apm', '2026-12-06 21:20:14'),
(127, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 26, 6, 6, 'apm', '2026-12-06 21:20:14'),
(128, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 26, 3, 3, 'apm', '2026-12-06 21:20:14'),
(129, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 26, 6, 6, 'apm', '2026-12-06 21:20:14'),
(130, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 27, 36, 36, 'apm', '2026-12-06 21:20:14'),
(131, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 27, 15, 15, 'apm', '2026-12-06 21:20:14'),
(132, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 28, 18, 18, 'apm', '2026-12-06 21:20:14'),
(133, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 28, 36, 36, 'apm', '2026-12-06 21:20:14'),
(134, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 29, 27, 27, 'apm', '2026-12-06 21:20:14'),
(135, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 30, 3, 3, 'apm', '2026-12-06 21:20:14'),
(136, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 30, 18, 18, 'apm', '2026-12-06 21:20:14'),
(137, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 31, 15, 15, 'apm', '2026-12-06 21:20:14'),
(138, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 32, 30, 30, 'apm', '2026-12-06 21:20:14'),
(139, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 32, 9, 9, 'apm', '2026-12-06 21:20:14'),
(140, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 33, 48, 48, 'apm', '2026-12-06 21:20:14'),
(141, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 33, 33, 33, 'apm', '2026-12-06 21:20:14'),
(142, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 35, 66, 66, 'apm', '2026-12-06 21:20:14'),
(143, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 39, 9, 9, 'apm', '2026-12-06 21:20:14'),
(144, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 39, 9, 9, 'apm', '2026-12-06 21:20:14'),
(145, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 40, 24, 24, 'apm', '2026-12-06 21:20:14'),
(146, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 40, 21, 21, 'apm', '2026-12-06 21:20:14'),
(147, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 41, 33, 33, 'apm', '2026-12-06 21:20:14'),
(148, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 41, 18, 18, 'apm', '2026-12-06 21:20:14'),
(149, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 41, 6, 6, 'apm', '2026-12-06 21:20:14'),
(150, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 42, 21, 21, 'apm', '2026-12-06 21:20:14'),
(151, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 42, 18, 18, 'apm', '2026-12-06 21:20:14'),
(152, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 0, 15, 15, 'apm', '2026-12-06 21:20:14'),
(153, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 0, 3, 3, 'apm', '2026-12-06 21:20:14'),
(154, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 1, 36, 36, 'apm', '2026-12-06 21:20:14'),
(155, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 2, 36, 36, 'apm', '2026-12-06 21:20:14'),
(156, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 2, 12, 12, 'apm', '2026-12-06 21:20:14'),
(157, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 2, 9, 9, 'apm', '2026-12-06 21:20:14'),
(158, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 2, 108, 108, 'apm', '2026-12-06 21:20:14'),
(159, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 3, 15, 15, 'apm', '2026-12-06 21:20:14'),
(160, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 3, 54, 54, 'apm', '2026-12-06 21:20:14'),
(161, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 3, 54, 54, 'apm', '2026-12-06 21:20:14'),
(162, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 3, 18, 18, 'apm', '2026-12-06 21:20:14'),
(163, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 4, 39, 39, 'apm', '2026-12-06 21:20:14'),
(164, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 6, 9, 9, 'apm', '2026-12-06 21:20:14'),
(165, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 6, 6, 6, 'apm', '2026-12-06 21:20:14'),
(166, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 6, 6, 6, 'apm', '2026-12-06 21:20:14'),
(167, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 6, 6, 6, 'apm', '2026-12-06 21:20:14'),
(168, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 7, 3, 3, 'apm', '2026-12-06 21:20:14'),
(169, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 7, 39, 39, 'apm', '2026-12-06 21:20:14'),
(170, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 7, 6, 6, 'apm', '2026-12-06 21:20:14'),
(171, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 9, 21, 21, 'apm', '2026-12-06 21:20:14'),
(172, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 9, 42, 42, 'apm', '2026-12-06 21:20:14'),
(173, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 9, 57, 57, 'apm', '2026-12-06 21:20:14'),
(174, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 10, 3, 3, 'apm', '2026-12-06 21:20:14'),
(175, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 12, 3, 3, 'apm', '2026-12-06 21:20:14'),
(176, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 12, 12, 12, 'apm', '2026-12-06 21:20:14'),
(177, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 13, 42, 42, 'apm', '2026-12-06 21:20:14'),
(178, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 13, 3, 3, 'apm', '2026-12-06 21:20:14'),
(179, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 14, 60, 60, 'apm', '2026-12-06 21:20:14'),
(180, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 14, 12, 12, 'apm', '2026-12-06 21:20:14'),
(181, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 14, 21, 21, 'apm', '2026-12-06 21:20:14'),
(182, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 14, 3, 3, 'apm', '2026-12-06 21:20:14'),
(183, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 14, 3, 3, 'apm', '2026-12-06 21:20:14'),
(184, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 15, 24, 24, 'apm', '2026-12-06 21:20:14'),
(185, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 15, 63, 63, 'apm', '2026-12-06 21:20:14'),
(186, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 15, 21, 21, 'apm', '2026-12-06 21:20:14'),
(187, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 18, 12, 12, 'apm', '2026-12-06 21:20:14'),
(188, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 18, 6, 6, 'apm', '2026-12-06 21:20:14'),
(189, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 19, 18, 18, 'apm', '2026-12-06 21:20:14'),
(190, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 19, 27, 27, 'apm', '2026-12-06 21:20:14'),
(191, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 19, 15, 15, 'apm', '2026-12-06 21:20:14'),
(192, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 19, 51, 51, 'apm', '2026-12-06 21:20:14'),
(193, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 20, 57, 57, 'apm', '2026-12-06 21:20:14'),
(194, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 20, 153, 153, 'apm', '2026-12-06 21:20:14'),
(195, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 20, 51, 51, 'apm', '2026-12-06 21:20:14'),
(196, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 20, 48, 48, 'apm', '2026-12-06 21:20:14'),
(197, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 22, 18, 18, 'apm', '2026-12-06 21:20:14'),
(198, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 23, 90, 90, 'apm', '2026-12-06 21:20:14'),
(199, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 23, 75, 75, 'apm', '2026-12-06 21:20:14'),
(200, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 23, 9, 9, 'apm', '2026-12-06 21:20:14'),
(201, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 23, 36, 36, 'apm', '2026-12-06 21:20:14'),
(202, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 23, 27, 27, 'apm', '2026-12-06 21:20:14'),
(203, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 24, 21, 21, 'apm', '2026-12-06 21:20:14'),
(204, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 24, 48, 48, 'apm', '2026-12-06 21:20:14'),
(205, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 24, 24, 24, 'apm', '2026-12-06 21:20:14'),
(206, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 24, 15, 15, 'apm', '2026-12-06 21:20:14'),
(207, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 26, 30, 30, 'apm', '2026-12-06 21:20:14'),
(208, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 26, 6, 6, 'apm', '2026-12-06 21:20:14'),
(209, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 26, 6, 6, 'apm', '2026-12-06 21:20:14'),
(210, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 27, 24, 24, 'apm', '2026-12-06 21:20:14'),
(211, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 27, 3, 3, 'apm', '2026-12-06 21:20:14'),
(212, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 28, 72, 72, 'apm', '2026-12-06 21:20:14'),
(213, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 28, 18, 18, 'apm', '2026-12-06 21:20:14'),
(214, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 28, 15, 15, 'apm', '2026-12-06 21:20:14'),
(215, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 29, 3, 3, 'apm', '2026-12-06 21:20:14'),
(216, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 29, 60, 60, 'apm', '2026-12-06 21:20:14'),
(217, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 30, 27, 27, 'apm', '2026-12-06 21:20:14'),
(218, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 31, 27, 27, 'apm', '2026-12-06 21:20:14'),
(219, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 31, 105, 105, 'apm', '2026-12-06 21:20:14'),
(220, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 32, 6, 6, 'apm', '2026-12-06 21:20:14'),
(221, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 32, 15, 15, 'apm', '2026-12-06 21:20:14'),
(222, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 32, 33, 33, 'apm', '2026-12-06 21:20:14'),
(223, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 32, 24, 24, 'apm', '2026-12-06 21:20:14'),
(224, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 32, 9, 9, 'apm', '2026-12-06 21:20:14'),
(225, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 33, 21, 21, 'apm', '2026-12-06 21:20:14'),
(226, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 34, 36, 36, 'apm', '2026-12-06 21:20:14'),
(227, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 35, 21, 21, 'apm', '2026-12-06 21:20:14'),
(228, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 35, 33, 33, 'apm', '2026-12-06 21:20:14'),
(229, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 35, 42, 42, 'apm', '2026-12-06 21:20:14'),
(230, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 40, 57, 57, 'apm', '2026-12-06 21:20:14'),
(231, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 40, 21, 21, 'apm', '2026-12-06 21:20:14'),
(232, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 40, 45, 45, 'apm', '2026-12-06 21:20:14'),
(233, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 41, 81, 81, 'apm', '2026-12-06 21:20:14'),
(234, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 41, 9, 9, 'apm', '2026-12-06 21:20:14'),
(235, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 42, 12, 12, 'apm', '2026-12-06 21:20:14'),
(236, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 0, 9, 9, 'apm', '2026-12-06 21:20:14'),
(237, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 0, 18, 18, 'apm', '2026-12-06 21:20:14'),
(238, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 1, 24, 24, 'apm', '2026-12-06 21:20:14'),
(239, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 1, 81, 81, 'apm', '2026-12-06 21:20:14'),
(240, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 1, 27, 27, 'apm', '2026-12-06 21:20:14'),
(241, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 2, 33, 33, 'apm', '2026-12-06 21:20:14'),
(242, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 2, 21, 21, 'apm', '2026-12-06 21:20:14'),
(243, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 3, 48, 48, 'apm', '2026-12-06 21:20:14'),
(244, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 3, 51, 51, 'apm', '2026-12-06 21:20:14'),
(245, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 4, 9, 9, 'apm', '2026-12-06 21:20:14'),
(246, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 5, 12, 12, 'apm', '2026-12-06 21:20:14'),
(247, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 6, 12, 12, 'apm', '2026-12-06 21:20:14'),
(248, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 6, 6, 6, 'apm', '2026-12-06 21:20:14'),
(249, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 7, 54, 54, 'apm', '2026-12-06 21:20:14'),
(250, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 9, 78, 78, 'apm', '2026-12-06 21:20:14'),
(251, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 9, 30, 30, 'apm', '2026-12-06 21:20:14'),
(252, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 9, 51, 51, 'apm', '2026-12-06 21:20:14'),
(253, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 9, 15, 15, 'apm', '2026-12-06 21:20:14'),
(254, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 10, 39, 39, 'apm', '2026-12-06 21:20:14'),
(255, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 10, 9, 9, 'apm', '2026-12-06 21:20:14'),
(256, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 11, 12, 12, 'apm', '2026-12-06 21:20:14'),
(257, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 11, 6, 6, 'apm', '2026-12-06 21:20:14'),
(258, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 12, 27, 27, 'apm', '2026-12-06 21:20:14'),
(259, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 15, 30, 30, 'apm', '2026-12-06 21:20:14'),
(260, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 15, 33, 33, 'apm', '2026-12-06 21:20:14'),
(261, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 16, 3, 3, 'apm', '2026-12-06 21:20:14'),
(262, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 16, 3, 3, 'apm', '2026-12-06 21:20:14'),
(263, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 16, 3, 3, 'apm', '2026-12-06 21:20:14'),
(264, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 18, 42, 42, 'apm', '2026-12-06 21:20:14'),
(265, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 18, 15, 15, 'apm', '2026-12-06 21:20:14'),
(266, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 19, 27, 27, 'apm', '2026-12-06 21:20:14'),
(267, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 19, 15, 15, 'apm', '2026-12-06 21:20:14'),
(268, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 22, 6, 6, 'apm', '2026-12-06 21:20:14'),
(269, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 22, 36, 36, 'apm', '2026-12-06 21:20:14'),
(270, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 22, 57, 57, 'apm', '2026-12-06 21:20:14'),
(271, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 22, 9, 9, 'apm', '2026-12-06 21:20:14'),
(272, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 23, 15, 15, 'apm', '2026-12-06 21:20:14'),
(273, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 23, 24, 24, 'apm', '2026-12-06 21:20:14'),
(274, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 24, 36, 36, 'apm', '2026-12-06 21:20:14'),
(275, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 27, 27, 27, 'apm', '2026-12-06 21:20:14'),
(276, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 27, 60, 60, 'apm', '2026-12-06 21:20:14'),
(277, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 27, 24, 24, 'apm', '2026-12-06 21:20:14'),
(278, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 27, 45, 45, 'apm', '2026-12-06 21:20:14'),
(279, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 28, 15, 15, 'apm', '2026-12-06 21:20:14'),
(280, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 29, 33, 33, 'apm', '2026-12-06 21:20:14'),
(281, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 29, 30, 30, 'apm', '2026-12-06 21:20:14'),
(282, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 29, 51, 51, 'apm', '2026-12-06 21:20:14'),
(283, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 30, 15, 15, 'apm', '2026-12-06 21:20:14'),
(284, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 30, 15, 15, 'apm', '2026-12-06 21:20:14'),
(285, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 30, 15, 15, 'apm', '2026-12-06 21:20:14'),
(286, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p3', 30, 3, 3, 'apm', '2026-12-06 21:20:14'),
(287, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 32, 45, 45, 'apm', '2026-12-06 21:20:14'),
(288, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 32, 138, 138, 'apm', '2026-12-06 21:20:14'),
(289, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p2', 32, 57, 57, 'apm', '2026-12-06 21:20:14'),
(290, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 33, 57, 57, 'apm', '2026-12-06 21:20:14'),
(291, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 33, 3, 3, 'apm', '2026-12-06 21:20:14'),
(292, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 33, 24, 24, 'apm', '2026-12-06 21:20:14'),
(293, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 33, 15, 15, 'apm', '2026-12-06 21:20:14'),
(294, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 33, 9, 9, 'apm', '2026-12-06 21:20:14'),
(295, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 35, 18, 18, 'apm', '2026-12-06 21:20:14'),
(296, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 35, 33, 33, 'apm', '2026-12-06 21:20:14'),
(297, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 35, 84, 84, 'apm', '2026-12-06 21:20:14'),
(298, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 36, 27, 27, 'apm', '2026-12-06 21:20:14'),
(299, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 36, 9, 9, 'apm', '2026-12-06 21:20:14'),
(300, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p1', 39, 21, 21, 'apm', '2026-12-06 21:20:14'),
(301, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p4', 39, 18, 18, 'apm', '2026-12-06 21:20:14'),
(302, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p4', 39, 9, 9, 'apm', '2026-12-06 21:20:14'),
(303, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 40, 15, 15, 'apm', '2026-12-06 21:20:14'),
(304, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 40, 3, 3, 'apm', '2026-12-06 21:20:14'),
(305, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p0', 41, 3, 3, 'apm', '2026-12-06 21:20:14'),
(306, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamA_p3', 41, 12, 12, 'apm', '2026-12-06 21:20:14'),
(307, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p1', 41, 33, 33, 'apm', '2026-12-06 21:20:14'),
(308, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p0', 42, 30, 30, 'apm', '2026-12-06 21:20:14'),
(309, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 'teamB_p2', 42, 18, 18, 'apm', '2026-12-06 21:20:14');

-- --------------------------------------------------------

--
-- Table structure for table `metric_economy`
--

CREATE TABLE `metric_economy` (
  `id` bigint(20) NOT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `match_id` varchar(100) DEFAULT NULL,
  `round` bigint(20) DEFAULT NULL,
  `player_id` varchar(100) DEFAULT NULL,
  `tick` bigint(20) DEFAULT NULL,
  `event_time` varchar(100) DEFAULT NULL,
  `cash_earned_total` double DEFAULT NULL,
  `cash_spent_total` double DEFAULT NULL,
  `cash_spent_this_round` double DEFAULT NULL,
  `equipment_value` double DEFAULT NULL,
  `metric_name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metric_economy`
--

INSERT INTO `metric_economy` (`id`, `batch_id`, `match_id`, `round`, `player_id`, `tick`, `event_time`, `cash_earned_total`, `cash_spent_total`, `cash_spent_this_round`, `equipment_value`, `metric_name`, `created_at`) VALUES
(1, 1, 'fluxo-vs-g2-m1-dust2', 1, 'teamA_p0', 13143, '2022-01-01T00:00:00.000000Z', 1900, 650, 650, 200, 'economy_analysis', '2026-12-06 21:20:09'),
(2, 1, 'fluxo-vs-g2-m1-dust2', 1, 'teamA_p1', 13143, '2022-01-01T00:00:00.000000Z', 1900, 650, 650, 200, 'economy_analysis', '2026-12-06 21:20:09'),
(3, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamA_p0', 17211, '2022-01-01T00:01:03.562500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(4, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamA_p1', 18461, '2022-01-01T00:01:23.093750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(5, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamA_p2', 17724, '2022-01-01T00:01:11.578125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(6, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamA_p3', 17558, '2022-01-01T00:01:08.984375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(7, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamA_p4', 17672, '2022-01-01T00:01:10.765625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(8, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamB_p0', 18945, '2022-01-01T00:01:30.656250Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(9, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamB_p1', 18903, '2022-01-01T00:01:30.000000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(10, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamB_p2', 18942, '2022-01-01T00:01:30.609375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(11, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamB_p3', 18903, '2022-01-01T00:01:30.000000Z', 7100, 3950, 3150, 3750, 'economy_analysis', '2026-12-06 21:20:16'),
(12, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamB_p4', 18903, '2022-01-01T00:01:30.000000Z', 8000, 4600, 3950, 4800, 'economy_analysis', '2026-12-06 21:20:16'),
(13, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamA_p0', 24857, '2022-01-01T00:03:10.500000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(14, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamA_p1', 26068, '2022-01-01T00:03:29.421875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(15, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamA_p2', 25942, '2022-01-01T00:03:27.453125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(16, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamA_p3', 24975, '2022-01-01T00:03:12.343750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(17, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamA_p4', 34630, '2022-01-01T00:05:43.203125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(18, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamB_p0', 26808, '2022-01-01T00:03:40.984375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(19, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamB_p1', 35270, '2022-01-01T00:05:53.203125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(20, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamB_p2', 25234, '2022-01-01T00:03:16.390625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(21, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamB_p3', 35141, '2022-01-01T00:05:51.187500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(22, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamB_p4', 35107, '2022-01-01T00:05:50.656250Z', 11550, 6200, 1600, 4300, 'economy_analysis', '2026-12-06 21:20:16'),
(23, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamA_p0', 40165, '2022-01-01T00:07:19.593750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(24, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamA_p1', 40631, '2022-01-01T00:07:26.875000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(25, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamA_p2', 43651, '2022-01-01T00:08:14.062500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(26, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamA_p3', 40088, '2022-01-01T00:07:18.390625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(27, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamA_p4', 42435, '2022-01-01T00:07:55.062500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(28, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p0', 44236, '2022-01-01T00:08:23.203125Z', 13700, 8150, 3000, 6950, 'economy_analysis', '2026-12-06 21:20:16'),
(29, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p1', 41705, '2022-01-01T00:07:43.656250Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(30, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p2', 44271, '2022-01-01T00:08:23.750000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(31, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p3', 44236, '2022-01-01T00:08:23.203125Z', 14800, 10700, 6350, 5600, 'economy_analysis', '2026-12-06 21:20:16'),
(32, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p4', 44236, '2022-01-01T00:08:23.203125Z', 15100, 7600, 1400, 5700, 'economy_analysis', '2026-12-06 21:20:16'),
(33, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamA_p0', 49308, '2022-01-01T00:09:52.031250Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(34, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamA_p1', 48631, '2022-01-01T00:09:41.453125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(35, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamA_p2', 49779, '2022-01-01T00:09:59.390625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(36, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamA_p3', 54914, '2022-01-01T00:11:19.625000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(37, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamA_p4', 55978, '2022-01-01T00:11:36.250000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(38, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p0', 47942, '2022-01-01T00:09:30.687500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(39, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p1', 49334, '2022-01-01T00:09:52.437500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(40, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p2', 56557, '2022-01-01T00:11:45.296875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(41, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p3', 56458, '2022-01-01T00:11:43.750000Z', 18350, 11500, 800, 5600, 'economy_analysis', '2026-12-06 21:20:16'),
(42, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p4', 56458, '2022-01-01T00:11:43.750000Z', 18650, 8800, 1200, 5100, 'economy_analysis', '2026-12-06 21:20:16'),
(43, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamA_p0', 70468, '2022-01-01T00:15:31.593750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(44, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamA_p1', 71770, '2022-01-01T00:15:51.937500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(45, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamA_p2', 71307, '2022-01-01T00:15:44.703125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(46, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamA_p3', 66094, '2022-01-01T00:14:23.250000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(47, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamA_p4', 70328, '2022-01-01T00:15:29.406250Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(48, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p0', 72308, '2022-01-01T00:16:00.343750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(49, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p1', 71985, '2022-01-01T00:15:55.296875Z', 21300, 15900, 2400, 5200, 'economy_analysis', '2026-12-06 21:20:16'),
(50, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p2', 72374, '2022-01-01T00:16:01.375000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(51, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p3', 72036, '2022-01-01T00:15:56.093750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(52, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p4', 72380, '2022-01-01T00:16:01.468750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(53, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamA_p0', 94977, '2022-01-01T00:18:18.609375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(54, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamA_p1', 104058, '2022-01-01T00:20:40.500000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(55, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamA_p2', 104493, '2022-01-01T00:20:47.296875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(56, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamA_p3', 104214, '2022-01-01T00:20:42.937500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(57, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamA_p4', 104251, '2022-01-01T00:20:43.515625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(58, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p0', 106040, '2022-01-01T00:21:11.468750Z', 27050, 14600, 1200, 7150, 'economy_analysis', '2026-12-06 21:20:16'),
(59, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p1', 106040, '2022-01-01T00:21:11.468750Z', 30450, 19100, 1800, 5700, 'economy_analysis', '2026-12-06 21:20:16'),
(60, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p2', 100344, '2022-01-01T00:19:42.468750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(61, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p3', 106040, '2022-01-01T00:21:11.468750Z', 28650, 15200, 1200, 5600, 'economy_analysis', '2026-12-06 21:20:16'),
(62, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p4', 104369, '2022-01-01T00:20:45.359375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(63, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamA_p0', 144980, '2022-01-01T00:24:13.671875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(64, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamA_p1', 144955, '2022-01-01T00:24:13.281250Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(65, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamA_p2', 151239, '2022-01-01T00:25:51.468750Z', 33000, 33350, 4200, 4400, 'economy_analysis', '2026-12-06 21:20:16'),
(66, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamA_p3', 146526, '2022-01-01T00:24:37.828125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(67, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamA_p4', 143994, '2022-01-01T00:23:58.265625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(68, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p0', 146671, '2022-01-01T00:24:40.093750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(69, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p1', 151453, '2022-01-01T00:25:54.812500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(70, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p2', 143934, '2022-01-01T00:23:57.328125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(71, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p3', 151704, '2022-01-01T00:25:58.734375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(72, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p4', 145015, '2022-01-01T00:24:14.218750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(73, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p0', 165598, '2022-01-01T00:29:43.078125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(74, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p1', 165905, '2022-01-01T00:29:47.875000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(75, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p2', 163106, '2022-01-01T00:29:04.140625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(76, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p3', 163008, '2022-01-01T00:29:02.609375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(77, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p4', 165320, '2022-01-01T00:29:38.734375Z', 39350, 35100, 1900, 4400, 'economy_analysis', '2026-12-06 21:20:16'),
(78, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamB_p0', 163414, '2022-01-01T00:29:08.953125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(79, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamB_p1', 158132, '2022-01-01T00:27:46.421875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(80, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamB_p2', 165268, '2022-01-01T00:29:37.921875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(81, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamB_p3', 159065, '2022-01-01T00:28:01.000000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(82, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamB_p4', 157650, '2022-01-01T00:27:38.890625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(83, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamA_p0', 182052, '2022-01-01T00:34:10.000000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(84, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamA_p1', 181936, '2022-01-01T00:34:08.187500Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(85, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamA_p2', 181916, '2022-01-01T00:34:07.875000Z', 40350, 35750, 2100, 5000, 'economy_analysis', '2026-12-06 21:20:16'),
(86, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamA_p3', 182055, '2022-01-01T00:34:10.046875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(87, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamA_p4', 181916, '2022-01-01T00:34:07.875000Z', 42850, 38900, 3800, 7350, 'economy_analysis', '2026-12-06 21:20:16'),
(88, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamB_p0', 182004, '2022-01-01T00:34:09.250000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(89, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamB_p1', 174923, '2022-01-01T00:32:18.609375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(90, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamB_p2', 174563, '2022-01-01T00:32:12.984375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(91, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamB_p3', 181916, '2022-01-01T00:34:07.875000Z', 42300, 29700, 5900, 5000, 'economy_analysis', '2026-12-06 21:20:16'),
(92, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamB_p4', 181916, '2022-01-01T00:34:07.875000Z', 43200, 36800, 5700, 5900, 'economy_analysis', '2026-12-06 21:20:16'),
(93, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamA_p0', 256748, '2022-01-01T00:35:46.593750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(94, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamA_p1', 255940, '2022-01-01T00:35:33.968750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(95, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamA_p2', 255723, '2022-01-01T00:35:30.578125Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(96, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamA_p3', 259904, '2022-01-01T00:36:35.906250Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(97, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamA_p4', 260213, '2022-01-01T00:36:40.734375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(98, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p0', 256084, '2022-01-01T00:35:36.218750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(99, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p1', 260809, '2022-01-01T00:36:50.046875Z', 58450, 46800, 800, 3100, 'economy_analysis', '2026-12-06 21:20:16'),
(100, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p2', 255822, '2022-01-01T00:35:32.125000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(101, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p3', 255781, '2022-01-01T00:35:31.484375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(102, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p4', 260809, '2022-01-01T00:36:50.046875Z', 55850, 48600, 700, 700, 'economy_analysis', '2026-12-06 21:20:16'),
(103, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamA_p0', 298287, '2022-01-01T00:42:04.859375Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(104, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamA_p1', 289401, '2022-01-01T00:39:46.015625Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(105, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamA_p2', 298907, '2022-01-01T00:42:14.546875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(106, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamA_p3', 298120, '2022-01-01T00:42:02.250000Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(107, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamA_p4', 298366, '2022-01-01T00:42:06.093750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(108, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamB_p0', 299507, '2022-01-01T00:42:23.921875Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(109, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamB_p1', 298230, '2022-01-01T00:42:03.968750Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(110, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamB_p2', 299514, '2022-01-01T00:42:24.031250Z', NULL, NULL, NULL, NULL, 'economy_analysis', '2026-12-06 21:20:16'),
(111, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamB_p3', 299259, '2022-01-01T00:42:20.046875Z', 58400, 46200, 500, 4600, 'economy_analysis', '2026-12-06 21:20:16'),
(112, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamB_p4', 299259, '2022-01-01T00:42:20.046875Z', 61400, 55200, 4400, 4600, 'economy_analysis', '2026-12-06 21:20:16');

-- --------------------------------------------------------

--
-- Table structure for table `metric_kd_ratio`
--

CREATE TABLE `metric_kd_ratio` (
  `id` bigint(20) NOT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `match_id` varchar(100) DEFAULT NULL,
  `player_id` varchar(100) DEFAULT NULL,
  `kills` bigint(20) DEFAULT NULL,
  `deaths` bigint(20) DEFAULT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `kd_ratio` double DEFAULT NULL,
  `metric_name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metric_kd_ratio`
--

INSERT INTO `metric_kd_ratio` (`id`, `batch_id`, `match_id`, `player_id`, `kills`, `deaths`, `team_name`, `kd_ratio`, `metric_name`, `created_at`) VALUES
(1, 2, 'fluxo-vs-g2-m1-dust2', 'teamA_p0', 3, 27, NULL, 0.1111111111111111, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(2, 2, 'fluxo-vs-g2-m1-dust2', 'teamA_p1', 9, 27, NULL, 0.3333333333333333, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(3, 2, 'fluxo-vs-g2-m1-dust2', 'teamA_p2', 18, 27, NULL, 0.6666666666666666, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(4, 2, 'fluxo-vs-g2-m1-dust2', 'teamA_p3', 21, 30, NULL, 0.7, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(5, 2, 'fluxo-vs-g2-m1-dust2', 'teamA_p4', 12, 27, NULL, 0.4444444444444444, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(6, 2, 'fluxo-vs-g2-m1-dust2', 'teamB_p0', 15, 15, NULL, 1, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(7, 2, 'fluxo-vs-g2-m1-dust2', 'teamB_p1', 36, 15, NULL, 2.4, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(8, 2, 'fluxo-vs-g2-m1-dust2', 'teamB_p2', 24, 18, NULL, 1.3333333333333333, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(9, 2, 'fluxo-vs-g2-m1-dust2', 'teamB_p3', 21, 6, NULL, 3.5, 'elimination_to_death_ratio', '2026-12-06 21:20:19'),
(10, 2, 'fluxo-vs-g2-m1-dust2', 'teamB_p4', 42, 9, NULL, 4.666666666666667, 'elimination_to_death_ratio', '2026-12-06 21:20:19');

-- --------------------------------------------------------

--
-- Table structure for table `metric_momentum`
--

CREATE TABLE `metric_momentum` (
  `id` bigint(20) NOT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `match_id` varchar(100) DEFAULT NULL,
  `round` bigint(20) DEFAULT NULL,
  `team_key` varchar(100) DEFAULT NULL,
  `window_start_seconds` bigint(20) DEFAULT NULL,
  `momentum_score` bigint(20) DEFAULT NULL,
  `kills` bigint(20) DEFAULT NULL,
  `deaths` bigint(20) DEFAULT NULL,
  `previous_momentum` bigint(20) DEFAULT NULL,
  `momentum_change` bigint(20) DEFAULT NULL,
  `metric_name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metric_momentum`
--

INSERT INTO `metric_momentum` (`id`, `batch_id`, `match_id`, `round`, `team_key`, `window_start_seconds`, `momentum_score`, `kills`, `deaths`, `previous_momentum`, `momentum_change`, `metric_name`, `created_at`) VALUES
(1, 2, 'fluxo-vs-g2-m1-dust2', 1, 'UNKNOWN', 60, 0, 15, 15, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(2, 2, 'fluxo-vs-g2-m1-dust2', 2, 'UNKNOWN', 180, 0, 18, 18, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(3, 2, 'fluxo-vs-g2-m1-dust2', 2, 'UNKNOWN', 300, 0, 3, 3, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(4, 2, 'fluxo-vs-g2-m1-dust2', 3, 'UNKNOWN', 420, 0, 15, 15, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(5, 2, 'fluxo-vs-g2-m1-dust2', 3, 'UNKNOWN', 480, 0, 3, 3, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(6, 2, 'fluxo-vs-g2-m1-dust2', 4, 'UNKNOWN', 540, 0, 15, 15, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(7, 2, 'fluxo-vs-g2-m1-dust2', 4, 'UNKNOWN', 660, 0, 6, 6, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(8, 2, 'fluxo-vs-g2-m1-dust2', 5, 'UNKNOWN', 840, 0, 3, 3, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(9, 2, 'fluxo-vs-g2-m1-dust2', 5, 'UNKNOWN', 900, 0, 12, 12, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(10, 2, 'fluxo-vs-g2-m1-dust2', 7, 'UNKNOWN', 1080, 0, 3, 3, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(11, 2, 'fluxo-vs-g2-m1-dust2', 7, 'UNKNOWN', 1140, 0, 3, 3, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(12, 2, 'fluxo-vs-g2-m1-dust2', 7, 'UNKNOWN', 1200, 0, 15, 15, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(13, 2, 'fluxo-vs-g2-m1-dust2', 10, 'UNKNOWN', 1380, 0, 6, 6, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(14, 2, 'fluxo-vs-g2-m1-dust2', 10, 'UNKNOWN', 1440, 0, 15, 15, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(15, 2, 'fluxo-vs-g2-m1-dust2', 11, 'UNKNOWN', 1620, 0, 6, 6, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(16, 2, 'fluxo-vs-g2-m1-dust2', 11, 'UNKNOWN', 1680, 0, 3, 3, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(17, 2, 'fluxo-vs-g2-m1-dust2', 11, 'UNKNOWN', 1740, 0, 12, 12, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(18, 2, 'fluxo-vs-g2-m1-dust2', 12, 'UNKNOWN', 1920, 0, 6, 6, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(19, 2, 'fluxo-vs-g2-m1-dust2', 16, 'UNKNOWN', 2100, 0, 18, 18, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(20, 2, 'fluxo-vs-g2-m1-dust2', 16, 'UNKNOWN', 2160, 0, 6, 6, 0, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(21, 2, 'fluxo-vs-g2-m1-dust2', 18, 'UNKNOWN', 2340, 0, 3, 3, NULL, 0, 'momentum_swings', '2026-12-06 21:20:20'),
(22, 2, 'fluxo-vs-g2-m1-dust2', 18, 'UNKNOWN', 2520, 0, 15, 15, 0, 0, 'momentum_swings', '2026-12-06 21:20:20');

-- --------------------------------------------------------

--
-- Table structure for table `metric_objectives`
--

CREATE TABLE `metric_objectives` (
  `id` bigint(20) NOT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `match_id` varchar(100) DEFAULT NULL,
  `map_name` varchar(100) DEFAULT NULL,
  `round` bigint(20) DEFAULT NULL,
  `tick` bigint(20) DEFAULT NULL,
  `seconds_from_start` double DEFAULT NULL,
  `event_time` varchar(100) DEFAULT NULL,
  `event_type` varchar(50) DEFAULT NULL,
  `player_id` varchar(100) DEFAULT NULL,
  `team_side` varchar(20) DEFAULT NULL,
  `bomb_site_index` bigint(20) DEFAULT NULL,
  `metric_name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metric_objectives`
--

INSERT INTO `metric_objectives` (`id`, `batch_id`, `match_id`, `map_name`, `round`, `tick`, `seconds_from_start`, `event_time`, `event_type`, `player_id`, `team_side`, `bomb_site_index`, `metric_name`, `created_at`) VALUES
(1, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 101432, 1199.46875, '2022-01-01T00:19:59.468750Z', 'bomb_beginplant', 'teamA_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(2, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 101823, 1205.578125, '2022-01-01T00:20:05.578125Z', 'bomb_planted', 'teamA_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(3, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 104766, 1251.5625, '2022-01-01T00:20:51.562500Z', 'bomb_begindefuse', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(4, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 105405, 1261.546875, '2022-01-01T00:21:01.546875Z', 'bomb_defused', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(5, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 11, 160556, 1704.296875, '2022-01-01T00:28:24.296875Z', 'bomb_beginplant', 'teamA_p4', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(6, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 11, 160946, 1710.390625, '2022-01-01T00:28:30.390625Z', 'bomb_planted', 'teamA_p4', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(7, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 175779, 1951.984375, '2022-01-01T00:32:31.984375Z', 'bomb_beginplant', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(8, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 176169, 1958.078125, '2022-01-01T00:32:38.078125Z', 'bomb_planted', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(9, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 181418, 2040.09375, '2022-01-01T00:34:00.093750Z', 'bomb_exploded', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(10, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 16, 257148, 2152.84375, '2022-01-01T00:35:52.843750Z', 'bomb_beginplant', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(11, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 16, 257538, 2158.9375, '2022-01-01T00:35:58.937500Z', 'bomb_planted', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(12, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 18, 298742, 2531.96875, '2022-01-01T00:42:11.968750Z', 'bomb_beginplant', 'teamB_p2', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(13, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 18, 299132, 2538.0625, '2022-01-01T00:42:18.062500Z', 'bomb_planted', 'teamB_p2', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(14, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 101432, 1199.46875, '2022-01-01T00:19:59.468750Z', 'bomb_beginplant', 'teamA_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(15, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 101823, 1205.578125, '2022-01-01T00:20:05.578125Z', 'bomb_planted', 'teamA_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(16, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 104766, 1251.5625, '2022-01-01T00:20:51.562500Z', 'bomb_begindefuse', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(17, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 105405, 1261.546875, '2022-01-01T00:21:01.546875Z', 'bomb_defused', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(18, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 11, 160556, 1704.296875, '2022-01-01T00:28:24.296875Z', 'bomb_beginplant', 'teamA_p4', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(19, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 11, 160946, 1710.390625, '2022-01-01T00:28:30.390625Z', 'bomb_planted', 'teamA_p4', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(20, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 175779, 1951.984375, '2022-01-01T00:32:31.984375Z', 'bomb_beginplant', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(21, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 176169, 1958.078125, '2022-01-01T00:32:38.078125Z', 'bomb_planted', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(22, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 181418, 2040.09375, '2022-01-01T00:34:00.093750Z', 'bomb_exploded', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(23, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 16, 257148, 2152.84375, '2022-01-01T00:35:52.843750Z', 'bomb_beginplant', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(24, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 16, 257538, 2158.9375, '2022-01-01T00:35:58.937500Z', 'bomb_planted', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(25, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 18, 298742, 2531.96875, '2022-01-01T00:42:11.968750Z', 'bomb_beginplant', 'teamB_p2', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(26, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 18, 299132, 2538.0625, '2022-01-01T00:42:18.062500Z', 'bomb_planted', 'teamB_p2', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(27, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 101432, 1199.46875, '2022-01-01T00:19:59.468750Z', 'bomb_beginplant', 'teamA_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(28, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 101823, 1205.578125, '2022-01-01T00:20:05.578125Z', 'bomb_planted', 'teamA_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(29, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 104766, 1251.5625, '2022-01-01T00:20:51.562500Z', 'bomb_begindefuse', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(30, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 7, 105405, 1261.546875, '2022-01-01T00:21:01.546875Z', 'bomb_defused', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(31, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 11, 160556, 1704.296875, '2022-01-01T00:28:24.296875Z', 'bomb_beginplant', 'teamA_p4', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(32, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 11, 160946, 1710.390625, '2022-01-01T00:28:30.390625Z', 'bomb_planted', 'teamA_p4', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(33, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 175779, 1951.984375, '2022-01-01T00:32:31.984375Z', 'bomb_beginplant', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(34, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 176169, 1958.078125, '2022-01-01T00:32:38.078125Z', 'bomb_planted', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(35, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 12, 181418, 2040.09375, '2022-01-01T00:34:00.093750Z', 'bomb_exploded', 'teamA_p0', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(36, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 16, 257148, 2152.84375, '2022-01-01T00:35:52.843750Z', 'bomb_beginplant', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(37, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 16, 257538, 2158.9375, '2022-01-01T00:35:58.937500Z', 'bomb_planted', 'teamB_p1', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(38, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 18, 298742, 2531.96875, '2022-01-01T00:42:11.968750Z', 'bomb_beginplant', 'teamB_p2', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17'),
(39, 2, 'fluxo-vs-g2-m1-dust2', 'de_dust2', 18, 299132, 2538.0625, '2022-01-01T00:42:18.062500Z', 'bomb_planted', 'teamB_p2', NULL, NULL, 'objective_control_timestamps', '2026-12-06 21:20:17');

-- --------------------------------------------------------

--
-- Table structure for table `metric_player_streaks`
--

CREATE TABLE `metric_player_streaks` (
  `id` bigint(20) NOT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `match_id` varchar(100) DEFAULT NULL,
  `round` bigint(20) DEFAULT NULL,
  `player_id` varchar(100) DEFAULT NULL,
  `streak_group` bigint(20) DEFAULT NULL,
  `consecutive_kills` bigint(20) DEFAULT NULL,
  `streak_start_seconds` double DEFAULT NULL,
  `streak_end_seconds` double DEFAULT NULL,
  `metric_name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metric_player_streaks`
--

INSERT INTO `metric_player_streaks` (`id`, `batch_id`, `match_id`, `round`, `player_id`, `streak_group`, `consecutive_kills`, `streak_start_seconds`, `streak_end_seconds`, `metric_name`, `created_at`) VALUES
(1, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamB_p1', 1, 3, 71.578125, 71.578125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(2, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamB_p3', 1, 3, 83.09375, 83.09375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(3, 2, 'fluxo-vs-g2-m1-dust2', 1, 'teamB_p4', 1, 9, 63.5625, 70.765625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(4, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamA_p2', 1, 3, 196.390625, 196.390625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(5, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamA_p4', 1, 3, 220.984375, 220.984375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(6, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamB_p2', 1, 6, 190.5, 192.34375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(7, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamB_p3', 1, 6, 207.453125, 209.421875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(8, 2, 'fluxo-vs-g2-m1-dust2', 2, 'teamB_p4', 1, 3, 343.203125, 343.203125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(9, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamA_p4', 1, 3, 463.65625, 463.65625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(10, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p0', 1, 3, 438.390625, 438.390625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(11, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p1', 1, 6, 439.59375, 446.875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(12, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p2', 1, 3, 494.0625, 494.0625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(13, 2, 'fluxo-vs-g2-m1-dust2', 3, 'teamB_p4', 1, 3, 475.0625, 475.0625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(14, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamA_p2', 1, 3, 570.6875, 570.6875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(15, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamA_p3', 1, 3, 592.4375, 592.4375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(16, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p1', 1, 3, 581.453125, 581.453125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(17, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p2', 1, 3, 599.390625, 599.390625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(18, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p2', 2, 3, 679.625, 679.625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(19, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p3', 1, 3, 592.03125, 592.03125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(20, 2, 'fluxo-vs-g2-m1-dust2', 4, 'teamB_p4', 1, 3, 696.25, 696.25, 'standout_player_streaks', '2026-12-06 21:20:28'),
(21, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p1', 1, 3, 951.9375, 951.9375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(22, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p2', 1, 3, 863.25, 863.25, 'standout_player_streaks', '2026-12-06 21:20:28'),
(23, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p2', 2, 3, 931.59375, 931.59375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(24, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p4', 1, 3, 929.40625, 929.40625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(25, 2, 'fluxo-vs-g2-m1-dust2', 5, 'teamB_p4', 2, 3, 944.703125, 944.703125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(26, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamA_p2', 1, 3, 1245.359375, 1245.359375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(27, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamA_p3', 1, 3, 1182.46875, 1182.46875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(28, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p0', 1, 3, 1247.296875, 1247.296875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(29, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p1', 1, 6, 1240.5, 1242.9375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(30, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p3', 1, 3, 1098.609375, 1098.609375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(31, 2, 'fluxo-vs-g2-m1-dust2', 7, 'teamB_p4', 1, 3, 1243.515625, 1243.515625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(32, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamA_p2', 1, 3, 1480.09375, 1480.09375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(33, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamA_p3', 1, 3, 1437.328125, 1437.328125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(34, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamA_p3', 2, 3, 1454.21875, 1454.21875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(35, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p0', 1, 3, 1438.265625, 1438.265625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(36, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p1', 1, 3, 1453.671875, 1453.671875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(37, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p3', 1, 3, 1477.828125, 1477.828125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(38, 2, 'fluxo-vs-g2-m1-dust2', 10, 'teamB_p4', 1, 3, 1453.28125, 1453.28125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(39, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p0', 1, 3, 1777.921875, 1777.921875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(40, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p1', 1, 3, 1666.421875, 1666.421875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(41, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p1', 2, 3, 1748.953125, 1748.953125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(42, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p2', 1, 3, 1658.890625, 1658.890625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(43, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamA_p3', 1, 3, 1681, 1681, 'standout_player_streaks', '2026-12-06 21:20:28'),
(44, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamB_p0', 1, 3, 1744.140625, 1744.140625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(45, 2, 'fluxo-vs-g2-m1-dust2', 11, 'teamB_p2', 1, 3, 1742.609375, 1742.609375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(46, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamA_p2', 1, 3, 1932.984375, 1932.984375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(47, 2, 'fluxo-vs-g2-m1-dust2', 12, 'teamA_p3', 1, 3, 1938.609375, 1938.609375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(48, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamA_p1', 1, 3, 2132.125, 2132.125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(49, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamA_p3', 1, 3, 2131.484375, 2131.484375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(50, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamA_p4', 1, 3, 2136.21875, 2136.21875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(51, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p1', 1, 3, 2130.578125, 2130.578125, 'standout_player_streaks', '2026-12-06 21:20:28'),
(52, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p1', 2, 3, 2146.59375, 2146.59375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(53, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p1', 3, 6, 2195.90625, 2200.734375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(54, 2, 'fluxo-vs-g2-m1-dust2', 16, 'teamB_p4', 1, 3, 2133.96875, 2133.96875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(55, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamA_p4', 1, 3, 2523.96875, 2523.96875, 'standout_player_streaks', '2026-12-06 21:20:28'),
(56, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamB_p0', 1, 3, 2386.015625, 2386.015625, 'standout_player_streaks', '2026-12-06 21:20:28'),
(57, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamB_p3', 1, 3, 2526.09375, 2526.09375, 'standout_player_streaks', '2026-12-06 21:20:28'),
(58, 2, 'fluxo-vs-g2-m1-dust2', 18, 'teamB_p4', 1, 9, 2522.25, 2534.546875, 'standout_player_streaks', '2026-12-06 21:20:28');

-- --------------------------------------------------------

--
-- Table structure for table `metric_zone_efficiency`
--

CREATE TABLE `metric_zone_efficiency` (
  `id` bigint(20) NOT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `match_id` varchar(100) DEFAULT NULL,
  `round` bigint(20) DEFAULT NULL,
  `team_key` varchar(100) DEFAULT NULL,
  `team_identity_source` varchar(50) DEFAULT NULL,
  `zone_id` varchar(50) DEFAULT NULL,
  `zone_x` int(11) DEFAULT NULL,
  `zone_y` int(11) DEFAULT NULL,
  `players_observed` bigint(20) DEFAULT NULL,
  `telemetry_samples` bigint(20) DEFAULT NULL,
  `death_events` bigint(20) DEFAULT NULL,
  `avg_damage_taken` double DEFAULT NULL,
  `avg_equipment_value` double DEFAULT NULL,
  `metric_name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metric_zone_efficiency`
--

INSERT INTO `metric_zone_efficiency` (`id`, `batch_id`, `match_id`, `round`, `team_key`, `team_identity_source`, `zone_id`, `zone_x`, `zone_y`, `players_observed`, `telemetry_samples`, `death_events`, `avg_damage_taken`, `avg_equipment_value`, `metric_name`, `created_at`) VALUES
(1, 1, 'fluxo-vs-g2-m1-dust2', 1, 'T', 'team_side_fallback', 'GRID_0_2', 0, 2, 1, 1, 0, NULL, 200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:10'),
(2, 1, 'fluxo-vs-g2-m1-dust2', 1, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 1, 1, 0, NULL, 200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:10'),
(3, 2, 'fluxo-vs-g2-m1-dust2', 1, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 1, 3, 0, NULL, 400, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(4, 2, 'fluxo-vs-g2-m1-dust2', 1, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 2, 21, 0, NULL, 4350, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(5, 2, 'fluxo-vs-g2-m1-dust2', 2, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 5, 36, 0, NULL, 4070.8333333333335, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(6, 2, 'fluxo-vs-g2-m1-dust2', 3, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 3, 60, 0, NULL, 772.5, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(7, 2, 'fluxo-vs-g2-m1-dust2', 3, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 2, 6, 0, NULL, 2225, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(8, 2, 'fluxo-vs-g2-m1-dust2', 3, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 5, 51, 0, NULL, 1738.235294117647, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(9, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 5, 96, 0, NULL, 4614.0625, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(10, 2, 'fluxo-vs-g2-m1-dust2', 4, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 120, 0, NULL, 5450, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(11, 2, 'fluxo-vs-g2-m1-dust2', 5, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 99, 0, NULL, 5027.272727272727, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(12, 2, 'fluxo-vs-g2-m1-dust2', 5, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 3, 48, 0, NULL, 3246.875, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(13, 2, 'fluxo-vs-g2-m1-dust2', 7, 'T', 'team_side_fallback', 'GRID_2_1', 2, 1, 2, 15, 0, NULL, 2080, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(14, 2, 'fluxo-vs-g2-m1-dust2', 12, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 3, 66, 0, NULL, 5572.727272727273, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(15, 2, 'fluxo-vs-g2-m1-dust2', 16, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 108, 0, NULL, 3151.3888888888887, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(16, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 2, 6, 0, NULL, 200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(17, 2, 'fluxo-vs-g2-m1-dust2', 18, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 2, 12, 0, NULL, 3875, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(18, 2, 'fluxo-vs-g2-m1-dust2', 2, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 24, 0, NULL, 4437.5, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(19, 2, 'fluxo-vs-g2-m1-dust2', 2, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 5, 135, 0, NULL, 4803.333333333333, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(20, 2, 'fluxo-vs-g2-m1-dust2', 4, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 2, 81, 0, NULL, 5448.148148148148, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(21, 2, 'fluxo-vs-g2-m1-dust2', 12, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 3, 0, NULL, 5550, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(22, 2, 'fluxo-vs-g2-m1-dust2', 12, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 4, 48, 0, NULL, 4712.5, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(23, 2, 'fluxo-vs-g2-m1-dust2', 16, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 3, 15, 0, NULL, 3960, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(24, 2, 'fluxo-vs-g2-m1-dust2', 16, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 2, 18, 0, NULL, 4116.666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(25, 2, 'fluxo-vs-g2-m1-dust2', 1, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 2, 9, 0, NULL, 4100, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(26, 2, 'fluxo-vs-g2-m1-dust2', 3, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 1, 21, 0, NULL, 5900, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(27, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_0_2', 0, 2, 1, 6, 0, NULL, 5000, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(28, 2, 'fluxo-vs-g2-m1-dust2', 10, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 5, 132, 0, NULL, 6421.590909090909, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(29, 2, 'fluxo-vs-g2-m1-dust2', 11, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 12, 0, NULL, 5775, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(30, 2, 'fluxo-vs-g2-m1-dust2', 12, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 2, 45, 0, NULL, 5736.666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(31, 2, 'fluxo-vs-g2-m1-dust2', 12, 'T', 'team_side_fallback', 'GRID_0_2', 0, 2, 3, 36, 0, NULL, 4775, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(32, 2, 'fluxo-vs-g2-m1-dust2', 12, 'CT', 'team_side_fallback', 'GRID_1_0', 1, 0, 1, 12, 0, NULL, 5000, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(33, 2, 'fluxo-vs-g2-m1-dust2', 1, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 9, 0, NULL, 3850, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(34, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 1, 3, 0, NULL, 4600, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(35, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_1_2', 1, 2, 1, 12, 0, NULL, 6850, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(36, 2, 'fluxo-vs-g2-m1-dust2', 18, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 2, 69, 0, NULL, 4147.826086956522, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(37, 2, 'fluxo-vs-g2-m1-dust2', 2, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 9, 0, NULL, 4350, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(38, 2, 'fluxo-vs-g2-m1-dust2', 3, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 36, 0, NULL, 5770.833333333333, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(39, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 228, 0, NULL, 6034.868421052632, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(40, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_1_0', 1, 0, 1, 3, 0, NULL, 5600, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(41, 2, 'fluxo-vs-g2-m1-dust2', 10, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 5, 99, 0, NULL, 4416.666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(42, 2, 'fluxo-vs-g2-m1-dust2', 10, 'CT', 'team_side_fallback', 'GRID_0_1', 0, 1, 2, 9, 0, NULL, 5866.666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(43, 2, 'fluxo-vs-g2-m1-dust2', 10, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 27, 0, NULL, 4400, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(44, 2, 'fluxo-vs-g2-m1-dust2', 11, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 4, 63, 0, NULL, 2038.095238095238, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(45, 2, 'fluxo-vs-g2-m1-dust2', 11, 'T', 'team_side_fallback', 'GRID_1_2', 1, 2, 2, 21, 0, NULL, 4114.285714285715, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(46, 2, 'fluxo-vs-g2-m1-dust2', 12, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 87, 0, NULL, 4136.206896551724, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(47, 2, 'fluxo-vs-g2-m1-dust2', 16, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 12, 0, NULL, 4200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(48, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 2, 24, 0, NULL, 5000, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(49, 2, 'fluxo-vs-g2-m1-dust2', 5, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 2, 111, 0, NULL, 5251.351351351352, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(50, 2, 'fluxo-vs-g2-m1-dust2', 11, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 138, 0, NULL, 5506.521739130435, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(51, 2, 'fluxo-vs-g2-m1-dust2', 11, 'T', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 51, 0, NULL, 4164.705882352941, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(52, 2, 'fluxo-vs-g2-m1-dust2', 18, 'T', 'team_side_fallback', 'GRID_2_1', 2, 1, 4, 138, 0, NULL, 3647.8260869565215, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(53, 2, 'fluxo-vs-g2-m1-dust2', 2, 'CT', 'team_side_fallback', 'GRID_0_1', 0, 1, 1, 3, 0, NULL, 5200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(54, 2, 'fluxo-vs-g2-m1-dust2', 4, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 2, 9, 0, NULL, 5466.666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(55, 2, 'fluxo-vs-g2-m1-dust2', 5, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 9, 0, NULL, 5600, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(56, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 18, 0, NULL, 5700, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(57, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_2_1', 2, 1, 1, 21, 0, NULL, 700, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(58, 2, 'fluxo-vs-g2-m1-dust2', 18, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 5, 240, 0, NULL, 3498.75, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(59, 2, 'fluxo-vs-g2-m1-dust2', 1, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 3, 0, NULL, 400, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(60, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 78, 0, NULL, 6517.307692307692, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(61, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_0_1', 0, 1, 1, 9, 0, NULL, 5600, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(62, 2, 'fluxo-vs-g2-m1-dust2', 12, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 2, 27, 0, NULL, 5933.333333333333, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(63, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_1_2', 1, 2, 1, 3, 0, NULL, 3100, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(64, 2, 'fluxo-vs-g2-m1-dust2', 1, 'T', 'team_side_fallback', 'GRID_2_1', 2, 1, 3, 18, 0, NULL, 200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(65, 2, 'fluxo-vs-g2-m1-dust2', 1, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 2, 12, 0, NULL, 4262.5, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(66, 2, 'fluxo-vs-g2-m1-dust2', 2, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 120, 0, NULL, 4522.5, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(67, 2, 'fluxo-vs-g2-m1-dust2', 2, 'T', 'team_side_fallback', 'GRID_0_2', 0, 2, 3, 15, 0, NULL, 4440, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(68, 2, 'fluxo-vs-g2-m1-dust2', 5, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 4, 99, 0, NULL, 936.3636363636364, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(69, 2, 'fluxo-vs-g2-m1-dust2', 5, 'T', 'team_side_fallback', 'GRID_1_2', 1, 2, 4, 36, 0, NULL, 2154.1666666666665, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(70, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 5, 75, 0, NULL, 5822, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(71, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 2, 9, 0, NULL, 5800, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(72, 2, 'fluxo-vs-g2-m1-dust2', 7, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 3, 9, 0, NULL, 1533.3333333333333, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(73, 2, 'fluxo-vs-g2-m1-dust2', 7, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 4, 48, 0, NULL, 1553.125, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(74, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_2_0', 2, 0, 1, 3, 0, NULL, 5600, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(75, 2, 'fluxo-vs-g2-m1-dust2', 10, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 117, 0, NULL, 6205.128205128205, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(76, 2, 'fluxo-vs-g2-m1-dust2', 10, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 2, 9, 0, NULL, 5216.666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(77, 2, 'fluxo-vs-g2-m1-dust2', 11, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 4, 54, 0, NULL, 3400, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(78, 2, 'fluxo-vs-g2-m1-dust2', 12, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 4, 93, 0, NULL, 5090.322580645161, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(79, 2, 'fluxo-vs-g2-m1-dust2', 12, 'T', 'team_side_fallback', 'GRID_1_2', 1, 2, 3, 54, 0, NULL, 4577.777777777777, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(80, 2, 'fluxo-vs-g2-m1-dust2', 12, 'CT', 'team_side_fallback', 'GRID_2_0', 2, 0, 1, 3, 0, NULL, 5000, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(81, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 5, 84, 0, NULL, 271.42857142857144, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(82, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 1, 3, 0, NULL, 700, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(83, 2, 'fluxo-vs-g2-m1-dust2', 16, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 1, 9, 0, NULL, 4050, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(84, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 3, 18, 0, NULL, 366.6666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(85, 2, 'fluxo-vs-g2-m1-dust2', 18, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 3, 15, 0, NULL, 4530, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(86, 2, 'fluxo-vs-g2-m1-dust2', 18, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 4, 24, 0, NULL, 4100, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(87, 2, 'fluxo-vs-g2-m1-dust2', 1, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 1, 3, 0, NULL, 400, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(88, 2, 'fluxo-vs-g2-m1-dust2', 2, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 5, 60, 0, NULL, 4425, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(89, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 2, 6, 0, NULL, 5000, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(90, 2, 'fluxo-vs-g2-m1-dust2', 5, 'T', 'team_side_fallback', 'GRID_2_1', 2, 1, 1, 3, 0, NULL, 2000, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(91, 2, 'fluxo-vs-g2-m1-dust2', 7, 'T', 'team_side_fallback', 'GRID_0_2', 0, 2, 4, 75, 0, NULL, 2396, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(92, 2, 'fluxo-vs-g2-m1-dust2', 10, 'T', 'team_side_fallback', 'GRID_2_2', 2, 2, 2, 18, 0, NULL, 4533.333333333333, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(93, 2, 'fluxo-vs-g2-m1-dust2', 11, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 3, 24, 0, NULL, 6043.75, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(94, 2, 'fluxo-vs-g2-m1-dust2', 18, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 2, 30, 0, NULL, 5480, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(95, 2, 'fluxo-vs-g2-m1-dust2', 2, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 2, 21, 0, NULL, 4728.571428571428, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(96, 2, 'fluxo-vs-g2-m1-dust2', 10, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 1, 12, 0, NULL, 4400, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(97, 2, 'fluxo-vs-g2-m1-dust2', 10, 'T', 'team_side_fallback', 'GRID_1_2', 1, 2, 1, 6, 0, NULL, 4400, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(98, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 2, 6, 0, NULL, 200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(99, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_0_2', 0, 2, 2, 6, 0, NULL, 200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(100, 2, 'fluxo-vs-g2-m1-dust2', 18, 'CT', 'team_side_fallback', 'GRID_0_1', 0, 1, 2, 21, 0, NULL, 4914.285714285715, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(101, 2, 'fluxo-vs-g2-m1-dust2', 18, 'T', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 24, 0, NULL, 3450, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(102, 2, 'fluxo-vs-g2-m1-dust2', 4, 'CT', 'team_side_fallback', 'GRID_0_1', 0, 1, 1, 6, 0, NULL, 5150, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(103, 2, 'fluxo-vs-g2-m1-dust2', 4, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 1, 3, 0, NULL, 5700, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(104, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_2_2', 2, 2, 1, 6, 0, NULL, 6850, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(105, 2, 'fluxo-vs-g2-m1-dust2', 16, 'T', 'team_side_fallback', 'GRID_2_2', 2, 2, 1, 21, 0, NULL, 3100, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(106, 2, 'fluxo-vs-g2-m1-dust2', 1, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 5, 71, 0, NULL, 233.80281690140845, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(107, 2, 'fluxo-vs-g2-m1-dust2', 1, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 99, 0, NULL, 2486.3636363636365, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(108, 2, 'fluxo-vs-g2-m1-dust2', 1, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 2, 17, 0, NULL, 235.2941176470588, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(109, 2, 'fluxo-vs-g2-m1-dust2', 2, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 4, 69, 0, NULL, 3706.521739130435, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(110, 2, 'fluxo-vs-g2-m1-dust2', 2, 'T', 'team_side_fallback', 'GRID_1_2', 1, 2, 1, 9, 0, NULL, 4350, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(111, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 3, 24, 0, NULL, 5618.75, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(112, 2, 'fluxo-vs-g2-m1-dust2', 5, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 3, 24, 0, NULL, 1656.25, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(113, 2, 'fluxo-vs-g2-m1-dust2', 5, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 93, 0, NULL, 6296.774193548387, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(114, 2, 'fluxo-vs-g2-m1-dust2', 5, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 4, 96, 0, NULL, 2100, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(115, 2, 'fluxo-vs-g2-m1-dust2', 10, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 2, 42, 0, NULL, 5650, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(116, 2, 'fluxo-vs-g2-m1-dust2', 11, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 2, 21, 0, NULL, 4042.8571428571427, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(117, 2, 'fluxo-vs-g2-m1-dust2', 11, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 1, 15, 0, NULL, 5600, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(118, 2, 'fluxo-vs-g2-m1-dust2', 11, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 5, 57, 0, NULL, 4005.2631578947367, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(119, 2, 'fluxo-vs-g2-m1-dust2', 11, 'T', 'team_side_fallback', 'GRID_2_1', 2, 1, 3, 15, 0, NULL, 3460, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(120, 2, 'fluxo-vs-g2-m1-dust2', 12, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 5, 90, 0, NULL, 5356.666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(121, 2, 'fluxo-vs-g2-m1-dust2', 12, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 4, 42, 0, NULL, 4935.714285714285, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(122, 2, 'fluxo-vs-g2-m1-dust2', 18, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 291, 0, NULL, 4361.855670103093, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(123, 2, 'fluxo-vs-g2-m1-dust2', 18, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 2, 51, 0, NULL, 1688.235294117647, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(124, 2, 'fluxo-vs-g2-m1-dust2', 3, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 2, 36, 0, NULL, 1362.5, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(125, 2, 'fluxo-vs-g2-m1-dust2', 3, 'CT', 'team_side_fallback', 'GRID_1_2', 1, 2, 5, 132, 0, NULL, 5268.181818181818, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(126, 2, 'fluxo-vs-g2-m1-dust2', 3, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 2, 24, 0, NULL, 5625, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(127, 2, 'fluxo-vs-g2-m1-dust2', 5, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 1, 12, 0, NULL, 1350, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(128, 2, 'fluxo-vs-g2-m1-dust2', 5, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 3, 63, 0, NULL, 5859.523809523809, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(129, 2, 'fluxo-vs-g2-m1-dust2', 7, 'T', 'team_side_fallback', 'GRID_1_0', 1, 0, 5, 207, 0, NULL, 1056.5217391304348, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(130, 2, 'fluxo-vs-g2-m1-dust2', 7, 'T', 'team_side_fallback', 'GRID_2_0', 2, 0, 1, 6, 0, NULL, 1950, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(131, 2, 'fluxo-vs-g2-m1-dust2', 7, 'T', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 12, 0, NULL, 2850, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(132, 2, 'fluxo-vs-g2-m1-dust2', 7, 'CT', 'team_side_fallback', 'GRID_0_0', 0, 0, 1, 6, 0, NULL, 5600, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(133, 2, 'fluxo-vs-g2-m1-dust2', 10, 'T', 'team_side_fallback', 'GRID_2_1', 2, 1, 4, 111, 0, NULL, 4922.972972972973, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(134, 2, 'fluxo-vs-g2-m1-dust2', 10, 'CT', 'team_side_fallback', 'GRID_2_1', 2, 1, 2, 18, 0, NULL, 5925, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(135, 2, 'fluxo-vs-g2-m1-dust2', 10, 'T', 'team_side_fallback', 'GRID_0_0', 0, 0, 1, 18, 0, NULL, 4400, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(136, 2, 'fluxo-vs-g2-m1-dust2', 11, 'T', 'team_side_fallback', 'GRID_0_1', 0, 1, 1, 9, 0, NULL, 3700, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(137, 2, 'fluxo-vs-g2-m1-dust2', 4, 'CT', 'team_side_fallback', 'GRID_1_1', 1, 1, 1, 3, 0, NULL, 5150, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(138, 2, 'fluxo-vs-g2-m1-dust2', 4, 'T', 'team_side_fallback', 'GRID_2_1', 2, 1, 1, 3, 0, NULL, 4600, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(139, 2, 'fluxo-vs-g2-m1-dust2', 10, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 1, 12, 0, NULL, 6200, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(140, 2, 'fluxo-vs-g2-m1-dust2', 12, 'CT', 'team_side_fallback', 'GRID_2_2', 2, 2, 3, 105, 0, NULL, 6738.571428571428, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25'),
(141, 2, 'fluxo-vs-g2-m1-dust2', 11, 'CT', 'team_side_fallback', 'GRID_0_2', 0, 2, 2, 18, 0, NULL, 5866.666666666667, 'team_efficiency_across_map_zones', '2026-12-06 21:20:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `metric_apm`
--
ALTER TABLE `metric_apm`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `metric_economy`
--
ALTER TABLE `metric_economy`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `metric_kd_ratio`
--
ALTER TABLE `metric_kd_ratio`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `metric_momentum`
--
ALTER TABLE `metric_momentum`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `metric_objectives`
--
ALTER TABLE `metric_objectives`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `metric_player_streaks`
--
ALTER TABLE `metric_player_streaks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `metric_zone_efficiency`
--
ALTER TABLE `metric_zone_efficiency`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `metric_apm`
--
ALTER TABLE `metric_apm`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=310;

--
-- AUTO_INCREMENT for table `metric_economy`
--
ALTER TABLE `metric_economy`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT for table `metric_kd_ratio`
--
ALTER TABLE `metric_kd_ratio`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `metric_momentum`
--
ALTER TABLE `metric_momentum`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `metric_objectives`
--
ALTER TABLE `metric_objectives`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `metric_player_streaks`
--
ALTER TABLE `metric_player_streaks`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `metric_zone_efficiency`
--
ALTER TABLE `metric_zone_efficiency`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
