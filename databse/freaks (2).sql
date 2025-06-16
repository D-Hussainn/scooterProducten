-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 16, 2025 at 07:02 PM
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
-- Database: `freaks`
--
CREATE DATABASE IF NOT EXISTS `freaks` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `freaks`;

-- --------------------------------------------------------

--
-- Table structure for table `doctrine_migration_versions`
--

DROP TABLE IF EXISTS `doctrine_migration_versions`;
CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `doctrine_migration_versions`
--

INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
('DoctrineMigrations\\Version20250427091858', '2025-04-27 11:19:05', 90),
('DoctrineMigrations\\Version20250427092437', '2025-04-27 11:24:41', 9),
('DoctrineMigrations\\Version20250501102058', '2025-05-01 12:21:03', 64),
('DoctrineMigrations\\Version20250501102253', '2025-05-01 12:22:56', 10),
('DoctrineMigrations\\Version20250501102505', '2025-05-01 12:25:08', 13),
('DoctrineMigrations\\Version20250501102610', '2025-05-01 12:26:38', 12),
('DoctrineMigrations\\Version20250519123844', '2025-05-19 14:39:03', 27),
('DoctrineMigrations\\Version20250519133026', '2025-05-19 15:30:32', 13),
('DoctrineMigrations\\Version20250519175528', '2025-05-19 19:55:33', 53),
('DoctrineMigrations\\Version20250612130626', '2025-06-12 15:06:39', 84),
('DoctrineMigrations\\Version20250616121949', '2025-06-16 14:19:56', 72);

-- --------------------------------------------------------

--
-- Table structure for table `messenger_messages`
--

DROP TABLE IF EXISTS `messenger_messages`;
CREATE TABLE `messenger_messages` (
  `id` bigint(20) NOT NULL,
  `body` longtext NOT NULL,
  `headers` longtext NOT NULL,
  `queue_name` varchar(190) NOT NULL,
  `created_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)',
  `available_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)',
  `delivered_at` datetime DEFAULT NULL COMMENT '(DC2Type:datetime_immutable)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `brand` varchar(255) NOT NULL,
  `number` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `image`, `brand`, `number`, `category_id`, `price`) VALUES
(1, 'Cilinder PM Tuning – Pro Street 1 - 172cc – Piaggio / Gilera 125cc 180cc 2T', 'https://www.wbtuning.nl/1753-large_default/cilinder-pm-tuning-pro-street-1-172cc-piaggio-gilera-125cc-180cc-2t.jpg', ' PM Tuning', 'PMCK0009', 1, 782.95),
(2, 'Gilardoni Cilinder Piaggio 180cc', 'https://www.wbtuning.nl/550-large_default/gilardoni-cilinder-piaggio-180cc-origineel.jpg', 'Piaggio', '487638', 1, 310.50),
(3, 'Malossi Cilinder Piaggio 172cc Piaggio 125-180cc', 'https://www.wbtuning.nl/548-large_default/malossi-cilinder-piaggio-172cc-piaggio-125-180cc.jpg', 'MALOSSI', '3111139', 1, 296.55),
(4, 'Malossi Cilinder Piaggio 172cc (met kop) Piaggio 125-180cc', 'https://www.wbtuning.nl/1153-large_default/malossi-cilinder-piaggio-172cc-met-kop-piaggio-125-180cc.jpg', 'MALOSSI', '3111140', 1, 315.00),
(5, 'Cilinder MALOSSI 172cc AC luchtgekoeld zonder kop', 'https://www.wbtuning.nl/1845-large_default/cilinder-malossi-172cc-ac-luchtgekoeld-zonder-kop-318236-.jpg', 'MALOSSI', '318236', 1, 305.10),
(6, 'Cilinder MALOSSI 172cc AC luchtgekoeld', 'https://www.wbtuning.nl/547-large_default/cilinder-malossi-172-cc-ac-luchtgekoeld.jpg', 'MALOSSI', '318237', 1, 341.99),
(7, 'Cilinderkit 8.1 100cc voor carter 8.1 en Malossi', 'https://www.wbtuning.nl/451-large_default/cilinderkit-81-100cc-voor-carter-81-en-malossi.jpg', 'Ottopuntouno', 'OT-NGN095', 1, 629.10),
(8, 'Cilinder MALOSSI 94cc Testa Rossa Flange Mount - GILERA/PIAGGIO/Minarelli LC 2-takt', 'https://www.wbtuning.nl/1554-large_default/cilinder-malossi-94cc-testa-rossa-flange-mount-gilerapiaggiominarelli-lc-2-takt.jpg', 'MALOSSI', 'M3115883', 1, 431.96),
(9, 'Cilinderkit imitatie 172cc Piaggio / Gilera 125cc - 180cc LC', 'https://www.wbtuning.nl/1456-large_default/cilinderkit-imitatie-172cc-piaggio-gilera-125cc-180cc-lc.jpg', 'Piaggio', 'JDDR1003', 1, 220.50),
(10, 'Malossi 100cc Testa Rossa Cilinder kit - Flange mount - ø 52', 'https://www.wbtuning.nl/2229-large_default/malossi-100cc-testa-rossa-cilinder-kit-flange-mount-o-52.jpg', 'MALOSSI', '3118679', 1, 494.95),
(11, 'Gilardoni 180cc cilinder STAGE 1 tuning', 'https://www.wbtuning.nl/2571-large_default/gilardoni-180cc-stage-1-tuning.jpg', 'RAZE', '487638-RAZE1', 2, 382.50),
(12, 'Gilardoni 180cc cilinder STAGE 2 tuning', 'https://www.wbtuning.nl/2558-large_default/gilardoni-180cc-stage-2-tuning.jpg', 'RAZE', '487638-RAZE2', 2, 485.96),
(13, 'Gilardoni 180cc cilinder STAGE 3 tuning', 'https://www.wbtuning.nl/2565-large_default/gilardoni-180cc-cilinder-stage-3-tuning.jpg', 'RAZE', '487638-RAZE3', 2, 575.96),
(14, 'Malossi 172cc cilinder STAGE 1 tuning', 'https://www.wbtuning.nl/2575-large_default/malossi-172cc-cilinder-stage-1-tuning.jpg', 'RAZE', '3111139-RAZE1', 2, 449.10),
(15, 'Malossi 172cc cilinder STAGE 2 tuning', 'https://www.wbtuning.nl/2578-large_default/malossi-172cc-cilinder-stage-2-tuning.jpg', 'RAZE', '3111139-RAZE2', 2, 530.10),
(16, 'Malossi 172cc cilinder STAGE 3 tuning', 'https://www.wbtuning.nl/2581-large_default/malossi-172cc-cilinder-stage-3-tuning.jpg', 'RAZE', '3111139-RAZE3', 2, 611.10),
(17, 'Malossi 172cc AC cilinder STAGE AC tuning', 'https://www.wbtuning.nl/2225-large_default/malossi-172cc-ac-cilinder-stage-ac-tuning.jpg', 'RAZE', '318237-RAZE2', 2, 539.99),
(18, 'Zuiger 172cc maat 0 - LC & AC', 'https://www.wbtuning.nl/1019-large_default/zuiger-172cc-maat-0-lc-ac.jpg', 'MALOSSI', '348512', 3, 94.50),
(19, 'Zuiger 172cc maat A - LC & AC', 'https://www.wbtuning.nl/1019-large_default/zuiger-172cc-maat-0-lc-ac.jpg', 'MALOSSI', '348512.A0', 3, 94.50),
(20, 'Zuiger 172cc maat B - LC & AC', 'https://www.wbtuning.nl/1019-large_default/zuiger-172cc-maat-0-lc-ac.jpg', 'MALOSSI', '348512.B0', 3, 96.75),
(21, 'Zuiger 172cc maat C - LC & AC', 'https://www.wbtuning.nl/1019-large_default/zuiger-172cc-maat-0-lc-ac.jpg', 'MALOSSI', '348512.C0', 3, 89.99),
(22, 'Zuiger 172cc maat D - LC & AC', 'https://www.wbtuning.nl/1019-large_default/zuiger-172cc-maat-0-lc-ac.jpg', 'MALOSSI', '348512.D0', 3, 89.99),
(23, 'Zuigerveerset Malossi 172cc AC & LC Piaggio 125-180CC 2T', 'https://www.wbtuning.nl/1024-large_default/zuigerveerset-malossi-172cc-ac-lc-piaggio-125-180cc-2t.jpg', 'MALOSSI', '354554', 3, 47.25),
(24, 'Zuiger Gilardoni 180cc maat A (Cat 2 - M) Piaggio & Gilera 180CC 2T', 'https://www.wbtuning.nl/1025-large_default/zuiger-gilardoni-180cc-maat-a-cat-2-m-piaggio-gilera-180cc-2t.jpg', 'MALOSSI', '4876390002', 3, 89.10),
(25, 'Zuiger Gilardoni 180cc maat B (Cat 3 - O)', 'https://www.wbtuning.nl/1025-large_default/zuiger-gilardoni-180cc-maat-a-cat-2-m-piaggio-gilera-180cc-2t.jpg', 'MALOSSI', '4876390003', 3, 80.99),
(26, 'Zuiger Gilardoni 180cc maat C (Cat 4 - P)', 'https://www.wbtuning.nl/1025-large_default/zuiger-gilardoni-180cc-maat-a-cat-2-m-piaggio-gilera-180cc-2t.jpg', 'MALOSSI', '4876390004', 3, 80.99),
(27, 'Cilinderkopset 52 slag Piaggio & Gilera 125cc - 180cc LC', 'https://www.wbtuning.nl/1816-large_default/cilinderkopset-52-slag-piaggio-gilera-125cc-180cc-lc.jpg', 'Toronda', 'TRND.030552', 4, 251.10),
(28, 'Cilinderkopset 55 slag Piaggio & Gilera 125cc - 180cc LC', 'https://www.wbtuning.nl/1816-large_default/cilinderkopset-52-slag-piaggio-gilera-125cc-180cc-lc.jpg', 'Toronda', 'TRND.030552', 4, 242.99),
(29, 'HT Cilinderkop V1.1+ Goud 125-180cc', 'https://www.wbtuning.nl/1607-large_default/cilinderkop-v11-ht-goud.jpg', 'HT Parts', 'HT-04221-G', 4, 166.46),
(30, 'HT Cilinderkop V1.1+ Rood 125-180cc', 'https://www.wbtuning.nl/1609-large_default/cilinderkop-v11-ht-rood.jpg', 'HT Parts', 'HT-04221-R', 4, 166.46),
(31, 'HT Cilinderkop V1.1+ Blauw 125-180cc', 'https://www.wbtuning.nl/1608-large_default/cilinderkop-v11-ht-blauw.jpg', 'HT Parts', 'HT-04221-B', 4, 166.46),
(32, 'HT Cilinderkop V1.0 Aluminum', 'https://www.wbtuning.nl/736-large_default/cilinderkop-v10-ht-aluminum.jpg', 'HT Parts', 'HT-0301-Z', 4, 137.66),
(33, 'HT Cilinderkop V1.0 Goud', 'https://www.wbtuning.nl/739-large_default/cilinderkop-v10-ht-goud.jpg', 'HT Parts', 'HT-0301-G', 4, 137.66),
(34, 'HT Cilinderkop V1.0 Rood', 'https://www.wbtuning.nl/748-large_default/cilinderkop-v10-ht-rood.jpg', 'HT Parts', 'HT-0301-R', 4, 137.66),
(35, 'HT Cilinderkop V1.0 Blauw', 'https://www.wbtuning.nl/756-large_default/cilinderkop-v10-ht-blauw.jpg', 'HT Parts', 'HT-0301-R', 4, 137.66),
(36, 'Buitenkop voor Piaggio 125 - 180cc LC', 'https://www.wbtuning.nl/1167-large_default/-buitenkop-voor-piaggio-125-180cc-lc.jpg', 'Piaggio', '826009', 4, 31.50),
(37, 'AC Hoge druk kop - 125cc', 'https://www.wbtuning.nl/1536-large_default/ht-ac-hoge-druk-kop-125cc.jpg', 'HT Parts', '04341', 4, 202.50),
(38, 'AC Hoge druk kop - 172cc - 52 slag', 'https://www.wbtuning.nl/1536-large_default/ht-ac-hoge-druk-kop-125cc.jpg', 'HT Parts', '04341', 4, 202.50),
(39, 'AC Hoge druk kop - 172cc - 55 slag', 'https://www.wbtuning.nl/1536-large_default/ht-ac-hoge-druk-kop-125cc.jpg', 'HT Parts', '04341', 4, 202.50),
(40, 'DDL Cilinderkop buiten LC Runner 180cc 2T zwart', 'https://www.wbtuning.nl/1677-large_default/ddl-cilinderkop-buiten-lc-runner-180cc-2t-zwart.jpg', 'DDL Tuning', '72992', 4, 164.65),
(41, 'HT Hoge druk binnenkop 125-180cc 52-55 slag\r\n', 'https://www.wbtuning.nl/251-large_default/hoge-druk-binnenkop-125-180cc-52-55-slag.jpg', 'HT Parts', 'HT-030452', 5, 92.25),
(42, 'DDL Hoge druk binnenkop 125-180cc 52-55 slag', 'https://www.wbtuning.nl/251-large_default/hoge-druk-binnenkop-125-180cc-52-55-slag.jpg', 'HT Parts', 'HT-030452', 5, 92.25),
(43, 'Toronda Hoge druk binnenkop 125-180cc 52 slag', 'https://www.wbtuning.nl/773-large_default/toronda-hoge-druk-binnenkop-125-180cc-52-slag.jpg', 'Toronda', 'TRND.030205', 5, 96.75),
(44, 'KÜBLER Hoge druk binnenkop 125-180cc 52 slag', 'https://www.wbtuning.nl/779-large_default/kuebler-hoge-druk-binnenkop-125-180cc-52-55-slag.jpg', 'ZIP sp', '7673666', 5, 110.25),
(45, 'PM Tuning Hoge druk binnenkop 125-180cc 52 slag', 'https://www.wbtuning.nl/787-large_default/pm-tuning-hoge-druk-binnenkop-125-180cc-52-slag.jpg', 'PM Tuning', 'SC-PMT998', 5, 170.96),
(46, 'Cilinderkop / binnenkop Malossi Gilera & Piaggio 125cc - 180cc (172cc)', 'https://www.wbtuning.nl/1451-large_default/cilinderkop-binnenkop-malossi-gilera-piaggio-125cc-180cc-172cc.jpg', 'MALOSSI', '3819718', 5, 62.95),
(47, 'Pakkingset Piaggio & Gilera 180cc LC', 'https://www.wbtuning.nl/791-large_default/pakkingset-piaggio-gilera-180cc-lc.jpg', 'Piaggio', 'BGM1207Z', 6, 16.15),
(48, 'Buitenste koppakking Piaggio 125cc - 180cc', 'https://www.wbtuning.nl/856-large_default/buitenste-koppakking-piaggio-125cc-180cc.jpg', 'Piaggio', '432975', 6, 7.15),
(49, 'Pakkingset orgineel Piaggio & Gilera 125-180cc 2-takt LC (Met O-ringen)', 'https://www.wbtuning.nl/1169-large_default/-pakkingset-orgineel-piaggio-gilera-125-180cc-2-takt-lc-met-o-ringen-.jpg', 'Piaggio', '494705', 6, 31.46),
(50, 'Pakkingset Malossi 172cc AC Piaggio 125cc 180cc', 'https://www.wbtuning.nl/1351-large_default/pakkingset-malossi-172cc-ac-piaggio-125cc-180cc.jpg', 'MALOSSI', '118762', 6, 8.95),
(51, 'Pakkingset Malossi 172cc LC Piaggio 125cc 180cc', 'https://www.wbtuning.nl/1351-large_default/pakkingset-malossi-172cc-ac-piaggio-125cc-180cc.jpg', 'MALOSSI', '118337', 6, 11.66),
(52, 'Cilinderkop spacer 1mm voor Gilera & Piaggio 125cc – 180cc', 'https://www.wbtuning.nl/1459-large_default/cilinderkop-spacer-1mm-voor-gilera-piaggio-125cc-180cc.jpg', 'Stage 6', 'S6-80141ET01', 6, 15.26),
(53, 'Pakkingset Toronda binnenkop 52 slag', 'https://www.wbtuning.nl/1479-large_default/pakkingset-toronda-binnenkop-52-slag.jpg', 'Toronda', 'TRND.031206', 6, 13.46),
(54, 'Ophoogplaat Stage 6 5mm voor Gilera & Piaggio 125cc – 180cc', 'https://www.wbtuning.nl/1460-large_default/ophoogplaat-stage-6-5mm-voor-gilera-piaggio-125cc-180cc.jpg', 'Stage 6', 'S6-80141ET03', 6, 15.26),
(55, 'Piaggio Gilera 125cc 180cc cilinder buiten kop M6 bout, zeskant, met flens (set van 4)', 'https://www.wbtuning.nl/100-large_default/piaggio-125cc-180cc-cilinder-buiten-kop-m6-bout-zeskant-met-flens-set-van-4.jpg', 'Piaggio', '434359', 7, 8.99),
(56, 'Temperatuursensor 1-polig Gilera & Piaggio 125 – 180cc 2 takt LC origineel', 'https://www.wbtuning.nl/551-large_default/temperatuursensor-1-polig-gilera-piaggio-125-180cc-2-takt-lc-origineel.jpg', 'Piaggio', '82622R', 7, 8.95),
(57, 'Cilinderkopbout set CNC staal - Piaggio & Gilera 125cc - 180cc', 'https://www.wbtuning.nl/799-large_default/cilinderkopbout-set-cnc-staal-piaggio-gilera-125cc-180cc.jpg', 'Toronda', 'TRND.031212', 7, 13.46),
(58, 'Thermostaat Piaggio 50cc - 125cc - 180cc', 'https://www.wbtuning.nl/855-large_default/thermostaat-piaggio-125cc-180cc.jpg', 'Piaggio', '093620', 7, 13.46),
(59, 'Koelvloeistofslang van cilinder naar blok piaggio', 'https://www.wbtuning.nl/877-large_default/koelvloeistofslang-van-cilinder-naar-blok-piaggio-434381.jpg', 'Piaggio', '434381', 7, 11.25),
(60, 'Pistonpen Clip POLINI - 172cc - 180cc', 'https://www.wbtuning.nl/2476-large_default/pistonpen-clip-polini-.jpg', 'Polini', '272.0100', 7, 2.03),
(61, 'Bougie NGK BR9ES Ontstoord (lange schacht)', 'https://www.wbtuning.nl/933-large_default/bougie-ngk-br9es-ontstoord-lange-schacht.jpg', 'Piaggio', 'AP8206915', 7, 4.05),
(62, 'Bougie NGK Iridium BR9EIX Ontstoord (lange schacht)', 'https://www.wbtuning.nl/939-large_default/bougie-ngk-iridium-br9eix-ontstoord-lange-schacht.jpg', 'Piaggio', 'BR9EIX', 7, 17.95),
(63, 'Bougie NGK CR9E Ontstoord (lange schacht)', 'https://www.wbtuning.nl/1385-large_default/ngk-cr9e-ontstoord-lange-schacht.jpg', 'Piaggio', 'JD-NGKBR9ES', 7, 8.99),
(64, 'Bougie NGK Iridium CR9EIX Ontstoord (lange schacht)', 'https://www.wbtuning.nl/1394-large_default/bougie-ngk-iridium-cr9eix-ontstoord-lange-schacht.jpg', 'Piaggio', 'CR9EIX', 7, 17.06),
(65, 'Cilindertapeind set voor 55 slag Piaggio & Gilera 125cc 180cc', 'https://www.wbtuning.nl/1694-large_default/cilindertapeind-set-55-slag-piaggio-gilera-125cc-180cc.jpg', 'Toronda', 'TRND.031213', 7, 22.46),
(66, 'Cilinderkop Moer M8 Origineel Piaggio 125-180CC (per stuk)', 'https://www.wbtuning.nl/2489-large_default/cilinderkop-moer-m8-origineel-piaggio-125-180cc-per-stuk.jpg', 'Piaggio', '434078', 7, 2.25),
(67, 'Krukas BGM 52 slag', 'https://www.wbtuning.nl/200-large_default/krukas-bgm-52-slag.jpg', 'BGM', 'BGM030117', 8, 189.00),
(68, 'Krukas BGM 55 slag', 'https://www.wbtuning.nl/2206-large_default/krukas-bgm-55-slag.jpg', 'BGM', 'BGM038026', 8, 202.50),
(69, 'Krukas Stage 6 - 52 slag - Piaggio 125-180cc', 'https://www.wbtuning.nl/498-large_default/krukas-stage-6-52-slag-piaggio-125-180cc.jpg', 'Stage 6', 'S6-8014101', 8, 233.99),
(70, 'Krukas Jasil 52 slag - Piaggio 125-180cc', 'https://www.wbtuning.nl/553-large_default/krukas-jasil-52-slag-piaggio-125-180cc.jpg', 'Jasil', 'JA6030117', 8, 164.25),
(71, 'Krukas Jasil 55 slag - Piaggio 125-180cc', 'https://www.wbtuning.nl/552-large_default/krukas-jasil-55-slag-piaggio-125-180cc.jpg', 'Jasil', 'JA6030117', 8, 179.99),
(72, 'Malossi MHR Team 100cc krukas pin ø14 drijfstang 100mm slag 47 mm', 'https://www.wbtuning.nl/2282-large_default/malossi-mhr-team-100cc-krukas-pin-o14-drijfstang-100mm-slag-47-mm.jpg', 'MALOSSI', '5318730', 8, 641.25),
(73, 'NTN Krukaslager (25x68x12mm) Piaggio 125-180cc', 'https://www.wbtuning.nl/557-large_default/ntn-krukaslager-25x68x12mm-piaggio-125-180cc.jpg', 'Piaggio', '3710012', 9, 17.99),
(74, 'Krukaslagers & keerringset - Piaggio 125-180cc', 'https://www.wbtuning.nl/503-large_default/krukaslagers-keerringset-piaggio-125-180cc.jpg', 'BGM', 'BGM1104', 9, 49.50),
(75, 'Krukaslagers & keerringset WB - Piaggio 125-180cc', 'https://www.wbtuning.nl/927-large_default/krukaslagers-keerringset-wb-piaggio-125-180cc.jpg', 'ZIP SP', '483970', 9, 62.95),
(76, 'Naaldlager krukas Piaggio 125-180cc', 'https://www.wbtuning.nl/554-large_default/naaldlager-krukas-piaggio-125-180cc.jpg', 'Piaggio', '500511', 9, 6.75),
(77, 'Krukas keerring - Piaggio & Gilera 125cc 180cc', 'https://www.wbtuning.nl/1386-large_default/krukas-keerring-piaggio-gilera-125cc-180cc.jpg', 'Piaggio', '1434582', 9, 8.99),
(78, 'Aandrijftandwiel Waterpomp Oliepomp Piaggio 125cc - 180cc', 'https://www.wbtuning.nl/794-large_default/aandrijftandwiel-waterpomp-oliepomp-piaggio-125cc-180cc.jpg', 'Toronda', '829180', 10, 17.99),
(79, 'Borgclip / borgveer waterpomp Piaggio 50cc - 180cc', 'https://www.wbtuning.nl/904-large_default/borgclip-borgveer-waterpomp-piaggio-50cc-180cc.jpg', 'Piaggio', '289553', 10, 1.76),
(80, 'Vulring achter borgclip / borgveer waterpomp Piaggio 50cc - 180cc', 'https://www.wbtuning.nl/967-large_default/vulring-achter-borgclip-borgveer-waterpomp-piaggio-50cc-180cc.jpg', 'Piaggio', '289554', 10, 2.65),
(81, 'Krukasmoer 125cc - 180cc M12x1.25', 'https://www.wbtuning.nl/1002-large_default/krukasmoer-125cc-180cc-m12x125.jpg', 'RMS', '121850280', 10, 2.25),
(82, 'HT Aandrijftandwiel Waterpomp Oliepomp Piaggio 125cc - 180cc', 'https://www.wbtuning.nl/1331-large_default/ht-aandrijftandwiel-waterpomp-oliepomp-piaggio-125cc-180cc.jpg', 'HT Parts', '829180', 10, 26.96),
(83, 'HT Rollingnut Piaggio 125cc - 180cc', 'https://www.wbtuning.nl/1335-large_default/ht-rollingnut-piaggio-125cc-180cc.jpg', 'HT Parts', '03611', 10, 26.06),
(84, 'HT Schoep Waterpomp Oliepomp Piaggio 125cc - 180cc', 'https://www.wbtuning.nl/1343-large_default/ht-schoep-waterpomp-oliepomp-piaggio-125cc-180cc.jpg', 'HT Parts', '03578', 10, 29.25),
(85, 'Polini 24mm PWK carburateur met olie of vacuum aansluiting', 'https://www.wbtuning.nl/1352-large_default/polini-24mm-pwk-carburateur-met-olie-of-vacuum-aansluiting.jpg', 'Polini', '2010166', 11, 119.25),
(86, 'Polini 26mm PWK carburateur met olie of vacuum aansluiting', 'https://www.wbtuning.nl/1352-large_default/polini-24mm-pwk-carburateur-met-olie-of-vacuum-aansluiting.jpg', 'Polini', '2010166', 11, 119.25),
(87, 'Polini 28mm PWK carburateur met olie of vacuum aansluiting', 'https://www.wbtuning.nl/1352-large_default/polini-24mm-pwk-carburateur-met-olie-of-vacuum-aansluiting.jpg', 'Polini', '2010166', 11, 130.50),
(88, 'Polini 30mm PWK carburateur met olie of vacuum aansluiting', 'https://www.wbtuning.nl/1352-large_default/polini-24mm-pwk-carburateur-met-olie-of-vacuum-aansluiting.jpg', 'Polini', '2010166', 11, 119.25),
(89, 'Polini 32mm PWK carburateur met olie of vacuum aansluiting', 'https://www.wbtuning.nl/1355-large_default/polini-32mm-pwk-carburateur-met-olie-of-vacuum-aansluiting.jpg', 'Polini', '2010170', 11, 166.95),
(90, 'Carburator KEIHIN PWK 33mm manual choke', 'https://www.wbtuning.nl/259-large_default/carburator-keihin-pwk-33mm-manual-choke.jpg', 'Keihin', '61833000', 11, 359.99),
(91, 'Carburator -KEIHIN PWK Airstriker 35mm', 'https://www.wbtuning.nl/465-large_default/carburator-keihin-pwk-airstriker-38mm.jpg', 'Keihin', '7671383', 11, 359.99),
(92, 'Carburator -KEIHIN PWK Airstriker 38mm', 'https://www.wbtuning.nl/465-large_default/carburator-keihin-pwk-airstriker-38mm.jpg', 'Keihin', '7671383', 11, 382.50),
(93, 'BGM spruitstuk PRO TWIST 50-180cc', 'https://www.wbtuning.nl/193-large_default/bgm-spruitstuk-pro-twist-50-180cc.jpg', 'BGM', '7671264', 12, 17.99),
(94, 'WB V-FORCE 4 inlaat - Piaggio 125 - 180cc\r\n', 'https://www.wbtuning.nl/1396-large_default/wb-v-force-4-inlaat-piaggio-125-180cc.jpg', 'ZIP SP', 'WB-I00213', 12, 199.00),
(95, 'BGM spruitstuk PRO RECHT 50-180cc', 'https://www.wbtuning.nl/194-large_default/bgm-spruitstuk-pro-recht-50-180cc.jpg', 'BGM', 'BGM2516', 12, 16.20),
(96, 'BGM spruitstuk origineel 50-180cc', 'https://www.wbtuning.nl/195-large_default/bgm-spruitstuk-origineel-50-180cc.jpg', 'BGM', '203', 12, 13.46),
(97, 'BGM spruitstuk PRO RECHT 50-180cc', 'https://www.wbtuning.nl/194-large_default/bgm-spruitstuk-pro-recht-50-180cc.jpg', 'BGM', 'BGM2516', 12, 16.20),
(98, 'Spruitstuk Polini Draaibaar Ø21-24 x 25mm Piaggio & Gilera', 'https://www.wbtuning.nl/1358-large_default/spruitstuk-polini-draaibaar-o21-24x25mm-piaggio-gilera.jpg', 'Polini', '2150423', 12, 60.26),
(99, 'Spruitstuk Polini Draaibaar Ø24-26 x 28mm Gilera & Piaggio\r\n', 'https://www.wbtuning.nl/1359-large_default/spruitstuk-polini-draaibaar-o24-26x28mm-gilera-piaggio.jpg', 'Polini', '2150431', 12, 60.26),
(100, 'Spruitstuk Polini Draaibaar Ø30x33mm Piaggio & Gilera', 'https://www.wbtuning.nl/1359-large_default/spruitstuk-polini-draaibaar-o24-26x28mm-gilera-piaggio.jpg', 'Polini', '2150431', 12, 60.26),
(101, 'Spruitstuk POLINI EVO 50cc - 180cc Piaggio & Gilera', 'https://www.wbtuning.nl/1356-large_default/spruitstuk-polini-evo-50cc-180cc-piaggio-gilera.jpg', 'Polini', '2150437', 12, 74.25),
(102, 'Spruitstuk Piaggio 125cc - 180cc 2 Takt origineel', 'https://www.wbtuning.nl/1514-large_default/spruitstuk-piaggio-125cc-180cc-2-takt-origineel-.jpg', 'Piaggio', '430206', 12, 8.99),
(103, 'Malossi draaibaar spruitstuk Ø34mm (voor o.a. PWK 24-26-28-30mm) Piaggio & Gilera', 'https://www.wbtuning.nl/1659-large_default/malossi-draaibaar-spruitstuk-o34mm-voor-oa-pwk-24-26-28-30mm-piaggio-gilera.jpg', 'MALOSSI', '2013802', 12, 51.75),
(104, 'AVDM Spruitstuk 125-180cc', 'https://www.wbtuning.nl/2532-large_default/avdm-spruitstuk-125-180cc.jpg', 'AVDM Tuning', 'AVDM01', 12, 109.35),
(105, 'BGM Membraam 50-180cc', 'https://www.wbtuning.nl/192-large_default/bgm-membraam-50-180cc.jpg', 'BGM', 'BGM2519', 13, 29.25),
(106, 'Polini BIG Evolution membraan voor Piaggio &Gilera 50cc - 180cc', 'https://www.wbtuning.nl/1362-large_default/polini-big-evolution-membraan-voor-piaggio-gilera-50cc-180cc.jpg', 'Polini', '70876', 13, 62.99),
(107, 'VL11 membraan Malossi', 'https://www.wbtuning.nl/1364-large_default/vl11-membraan-malossi.jpg', 'MALOSSI', '277708C0', 13, 47.65),
(108, 'VL13 membraan Malossi', 'https://www.wbtuning.nl/835-large_default/vl13-membraan-malossi.jpg', 'MALOSSI', '279490C0', 13, 51.75),
(109, 'VL16 membraan Malossi', 'https://www.wbtuning.nl/836-large_default/vl16-membraan-malossi.jpg', 'MALOSSI', '2713719C0', 13, 56.25),
(110, 'VFORCE 3 Piaggio & Gilera 50-180cc', 'https://www.wbtuning.nl/1229-large_default/vforce-3-piaggio-gilera-50-180cc.jpg', 'Stage 6', 'S6-3219002', 13, 85.46),
(111, 'V-Force 4 membraan RZ350/RD350 (70x66x43mm) vforce', 'https://www.wbtuning.nl/202-large_default/vforce-4-membraam-rz350-rd350-70x66x43mm.jpg', 'Moto Tassinari', '7675121', 13, 146.25),
(112, 'V-Force 4 imitatie membraan RZ350/RD350 (70x66x43mm) vforce', 'https://www.wbtuning.nl/202-large_default/vforce-4-membraam-rz350-rd350-70x66x43mm.jpg', 'Moto Tassinari', '7675121', 13, 44.99),
(113, 'V-Force 3 Honda CR125R V301B', 'https://www.wbtuning.nl/2404-large_default/v-force-3-honda-cr125r-v301b.jpg', 'ZIP SP', 'V301B', 13, 170.99),
(114, 'DDL inlaatset 180cc PWK 38MM', 'https://www.wbtuning.nl/1689-large_default/ddl-inlaatset-180cc-pwk-38mm.jpg', 'DDL Tuning', 'DDL-73115', 14, 112.46),
(115, 'DDL inlaatset 180cc PWK 28MM', 'https://www.wbtuning.nl/1689-large_default/ddl-inlaatset-180cc-pwk-38mm.jpg', 'DDL Tuning', 'DDL-73115', 14, 96.75),
(116, 'DDL inlaatset 180cc PWK 35MM', 'https://www.wbtuning.nl/1689-large_default/ddl-inlaatset-180cc-pwk-38mm.jpg', 'DDL Tuning', 'DDL-73115', 14, 103.50),
(117, 'Inlaat kit Stage6 R/T 28mm oranje Piaggio 50-180cc', 'https://www.wbtuning.nl/1232-large_default/inlaat-kit-stage6-r-t-28mm-oranje-piaggio-50-180cc.jpg', 'Stage 6', 'S6-3314015/OR', 14, 80.06),
(118, 'HT Vforce 4 inlaat adapter', 'https://www.wbtuning.nl/240-large_default/ht-v-force-4-inlaat-adapter.jpg', 'HT Parts', 'HT-03598', 14, 116.96),
(119, 'HT Vforce 4 inlaat adapter - Rood - Piaggio 125-180cc', 'https://www.wbtuning.nl/288-large_default/ht-vforce-4-inlaat-adapter-rood-piaggio-125-180cc.jpg', 'HT Parts', 'HT-03598-Rood', 14, 121.46),
(120, 'HT Vforce 4 inlaat adapter - Zwart - Piaggio 125-180cc', 'https://www.wbtuning.nl/291-large_default/ht-vforce-4-inlaat-adapter-zwart-piaggio-125-180cc.jpg', 'HT Parts', 'HT-3598-Zwart', 14, 121.46),
(121, 'HT Vforce 4 inlaat adapter - Blauw - Piaggio 125-180cc', 'https://www.wbtuning.nl/294-large_default/ht-vforce-4-inlaat-adapter-blauw-piaggio-125-180cc.jpg', 'HT Parts', 'HT-03598-Blauw', 14, 121.46),
(122, 'HT Vforce 4 inlaat adapter - Goud - Piaggio 125-180cc', 'https://www.wbtuning.nl/297-large_default/ht-vforce-4-inlaat-adapter-goud-piaggio-125-180cc.jpg', 'HT Parts', 'HT-03598-Goud', 14, 121.46),
(123, 'HT inlaat adapter - Top Set V1 - 36mm - 40mm zilver', 'https://www.wbtuning.nl/246-large_default/ht-inlaat-adapter-top-set-v1.jpg', 'HT Parts', 'HT-03585', 14, 103.50),
(124, 'HT inlaat adapter - Top Set V1 - 36mm - 40mm blauw', 'https://www.wbtuning.nl/872-large_default/ht-inlaat-adapter-top-set-v1-36mm-40mm-blauw.jpg', 'HT Parts', 'HT-03585', 14, 112.46),
(125, 'HT inlaat adapter - Top Set V1 - 36mm - 40mm rood\r\n', 'https://www.wbtuning.nl/873-large_default/ht-inlaat-adapter-top-set-v1-36mm-40mm-rood.jpg', 'HT Parts', 'HT-03585', 14, 112.46),
(126, 'HT inlaat adapter - Top Set V1 - 36mm - 40mm zwart', 'https://www.wbtuning.nl/876-large_default/ht-inlaat-adapter-top-set-v1-36mm-40mm-zwart.jpg', 'HT Parts', 'HT-03585', 14, 112.46),
(127, 'HT inlaat adapter - Top Set V1 - 36mm - 40mm goud', 'https://www.wbtuning.nl/875-large_default/ht-inlaat-adapter-top-set-v1-36mm-40mm-goud.jpg', 'HT Parts', 'HT-03585', 14, 112.46),
(128, 'Sproeier Set 100-122 (Keihin & Polini PWK)', 'https://www.wbtuning.nl/1089-large_default/sproeier-set-100-118-keihin-polini-pwk.jpg', 'BGM', '2599103', 15, 20.25),
(129, 'Sproeier Set 125-148 (Keihin & Polini PWK)', 'https://www.wbtuning.nl/1089-large_default/sproeier-set-100-118-keihin-polini-pwk.jpg', 'BGM', '2599103', 15, 20.25),
(130, 'Sproeier Set 150-172 (Keihin & Polini PWK)', 'https://www.wbtuning.nl/1089-large_default/sproeier-set-100-118-keihin-polini-pwk.jpg', 'BGM', '2599103', 15, 15.75),
(131, 'Sproeier Set 160-178 (Keihin & Polini PWK)', 'https://www.wbtuning.nl/1089-large_default/sproeier-set-100-118-keihin-polini-pwk.jpg', 'BGM', '2599103', 15, 15.75),
(132, 'Dell\'orto groot (6mm) 60-82 sproeierset', 'https://www.wbtuning.nl/1215-large_default/dell-orto-groot-6mm-60-82-sproeierset.jpg', 'Stage 6', 'S6-28DEL6', 15, 22.45),
(133, 'Dell\'orto groot (6mm) 80-102 sproeierset', 'https://www.wbtuning.nl/1215-large_default/dell-orto-groot-6mm-60-82-sproeierset.jpg', 'Stage 6', 'S6-28DEL6', 15, 22.45),
(134, 'Dell\'orto groot (6mm) 88-110 sproeierset', 'https://www.wbtuning.nl/1215-large_default/dell-orto-groot-6mm-60-82-sproeierset.jpg', 'Stage 6', 'S6-28DEL6', 15, 22.45),
(135, 'Dell\'orto groot (6mm) 98-120 sproeierset', 'https://www.wbtuning.nl/1215-large_default/dell-orto-groot-6mm-60-82-sproeierset.jpg', 'Stage 6', 'S6-28DEL6', 15, 22.45),
(136, 'Dell\'orto groot (6mm) 112-135 sproeierset', 'https://www.wbtuning.nl/1215-large_default/dell-orto-groot-6mm-60-82-sproeierset.jpg', 'Stage 6', 'S6-28DEL6', 15, 22.45),
(137, 'Stationair Sproeier Set 30-52 (Keihin & Polini PWK)', 'https://www.wbtuning.nl/1895-large_default/stationair-sproeier-set-30-52-keihin-polini-pwk.jpg', 'BGM', '2599100A', 15, 16.15),
(138, 'Sproeier Set 175-198 (Keihin & Polini PWK)', 'https://www.wbtuning.nl/1899-large_default/sproeier-set-175-198-keihin-polini-pwk.jpg', 'ZIP SP', 'KMTKHH4', 15, 38.25),
(139, 'Sproeier Set 200-238 (Keihin & Polini PWK)', 'https://www.wbtuning.nl/1899-large_default/sproeier-set-175-198-keihin-polini-pwk.jpg', 'ZIP SP', 'KMTKHH4', 15, 38.25),
(140, 'Benzinefilter Malossi universeel', 'https://www.wbtuning.nl/1086-large_default/benzinefilter-malossi-o8mm.jpg', 'MALOSSI', '031381B', 16, 4.45),
(141, 'Benzinefilter Polini universeel', 'https://www.wbtuning.nl/1368-large_default/benzinefilter-polini-universeel.jpg', 'Polini', '245.91', 16, 4.45),
(142, 'Malossi Filter E13 Schuin 42 - 58.5MM', 'https://www.wbtuning.nl/674-large_default/malossi-filter-e13-schuin-42-585mm.jpg', 'MALOSSI', '0413527', 17, 42.75),
(143, 'Powerfilter Polini conisch 48mm', 'https://www.wbtuning.nl/1409-large_default/powerfilter-polini-conisch-48mm.jpg', 'Polini', 'P203.0150', 17, 31.50),
(144, 'TwinAir Powerfilter 50mm', 'https://www.wbtuning.nl/793-large_default/twinair-powerfilter-50mm.jpg', 'Jos Dijkman', 'JD-158711', 17, 26.96),
(145, 'Powerfilter Stage 6 zwart ovaal', 'https://www.wbtuning.nl/1412-large_default/powerfilter-stage-6-zwart-ovaal.jpg', 'Stage 6', 'S6-35021BK', 17, 42.75),
(146, 'Powerfilter Stage 6 rood ovaal', 'https://www.wbtuning.nl/1418-large_default/powerfilter-stage-6-rood-ovaal.jpg', 'Stage 6', 'S6-35021RO', 17, 42.75),
(147, 'Powerfilter Stage 6 oranje race', 'https://www.wbtuning.nl/1419-large_default/powerfilter-stage-6-oranje-race.jpg', 'Stage 6', 'S6-35058/OR', 17, 44.99),
(148, 'Powerfilter Stage 6 zwart race', 'https://www.wbtuning.nl/1420-large_default/powerfilter-stage-6-zwart-race.jpg', 'Stage 6', 'S6-35058/WH', 17, 44.99),
(149, 'Luchtfilterelement Polini Runner 125cc & 180cc 2T', 'https://www.wbtuning.nl/1172-large_default/luchtfilterelement-polini-runner-125cc-180cc-2t.jpg', 'Polini', ' P203.0126', 17, 7.65),
(150, 'Luchtfilterelement MALOSSI Runner 125cc & 180cc 2T', 'https://www.wbtuning.nl/1170-large_default/luchtfilterelement-malossi-runner-125cc-180cc-2t.jpg', 'MALOSSI', '1411424', 17, 7.19),
(151, 'Powerfilter zwart 46/49/52/55/58/62mm', 'https://www.wbtuning.nl/1919-large_default/powerfilter-zwart-464952555862mm.jpg', 'ZIP SP', '40232030', 17, 26.99),
(152, 'Benzine kraan 9mm Malossi', 'https://www.wbtuning.nl/255-large_default/benzine-kraan-9mm-malossi-fuel-tap.jpg', 'MALOSSI', '6511990B', 18, 26.99),
(153, 'Benzine kraan 9mm RMS', 'https://www.wbtuning.nl/257-large_default/benzine-kraan-9mm-rms.jpg', 'RMS', '1297560', 18, 8.99),
(154, 'Slangpilaar Benzine/Olietank\r\n', 'https://www.wbtuning.nl/1927-large_default/slangpilaar-benzineolietank.jpg', 'Piaggio', '574362', 18, 4.45),
(155, 'Benzinekraan (vacuum) Piaggio & Gilera', 'https://www.wbtuning.nl/1929-large_default/benzinekraan-vacuum-piaggio-gilera.jpg', 'Piaggio', '575321', 18, 11.25),
(156, 'Klem benzinetank Piaggio & Gilera 879888', 'https://www.wbtuning.nl/1933-large_default/klem-benzinetank-piaggio-gilera-879888.jpg', 'Piaggio', '879888', 18, 7.19),
(157, 'Luchtfilterslang Carburateur Gilera Runner 125cc 180cc Malossi', 'https://www.wbtuning.nl/101-large_default/luchtfilterslang-carburateur-gilera-runner-125cc-180cc-malossi.jpg', 'MALOSSI', '132561B', 19, 15.75),
(158, 'Stage 6 maatbeker', 'https://www.wbtuning.nl/901-large_default/stage-6-maatbeker-.jpg', 'Stage 6', 'S6-0222', 19, 4.45),
(159, 'Luchtfilterslang Runner 125cc 180cc', 'https://www.wbtuning.nl/106-large_default/luchtfilterslang-runner-125cc-180cc.jpg', 'Piaggio', 'PI432147', 19, 35.99),
(160, 'Luchtfilterslang Runner 50cc', 'https://www.wbtuning.nl/107-large_default/luchtfilterslang-runner-50cc.jpg', 'Piaggio', ' R14190', 19, 8.99),
(161, 'Verbindingsrubber 40mm', 'https://www.wbtuning.nl/232-large_default/verbindingsrubber-40mm-inlaat.jpg', 'Piaggio', 'BGM14040', 19, 15.75),
(162, 'Slangklem verbindingsrubber 32-50 mm', 'https://www.wbtuning.nl/234-large_default/slangklem-verbindingsrubber-32-50-mm.jpg', 'Piaggio', 'SC-40419000', 19, 4.45),
(163, 'Verbindingsrubber 45mm', 'https://www.wbtuning.nl/514-large_default/verbindingsrubber-45mm.jpg', 'Piaggio', '1110040', 19, 22.50),
(164, 'Benzineslang over tank Gilera Runner 50-180cc', 'https://www.wbtuning.nl/899-large_default/benzineslang-over-tank-gilera-runner-50-180cc.jpg', 'Piaggio', 'CM002205', 19, 11.25),
(165, 'Verbindingsrubber 35/40mm', 'https://www.wbtuning.nl/953-large_default/verbindingsrubber-3540mm.jpg', 'Piaggio', 'BGM13540', 19, 15.26),
(166, 'Membraamplaatjes carbon van Polini', 'https://www.wbtuning.nl/956-large_default/membraamplaatjes-carbon-van-polini.jpg', 'ZIP SP', 'P2130525', 19, 18.85),
(167, 'Luchtfilterslang frame Runner 125cc 180cc', 'https://www.wbtuning.nl/544-large_default/luchtfilterslang-frame-runner-125cc-180cc.jpg', 'Piaggio', '431863', 19, 24.75),
(168, 'Stage 6 Handmatige Choke + Kabel 50cm, universeel', 'https://www.wbtuning.nl/1225-large_default/stage-6-handmatige-choke-kabel-50cm-universeel.jpg', 'Stage 6', 'S6-3199901', 19, 24.75),
(169, 'Stage 6 Handmatige Choke + Kabel 150cm, universeel', 'https://www.wbtuning.nl/1227-large_default/stage-6-handmatige-choke-kabel-150cm-universeel.jpg', 'Stage 6', 'S6-3199900', 19, 24.75),
(170, 'Polini maatbeker\r\n', 'https://www.wbtuning.nl/1248-large_default/polini-maatbeker.jpg', 'Polini', 'P121.500', 19, 3.56),
(171, 'Olie nippel Polini M6x1', 'https://www.wbtuning.nl/1531-large_default/olie-nippel-polini-m6x1.jpg', 'Polini', 'P3110102', 19, 4.45),
(172, 'Vacuum nippel Polini M6x1\r\n', 'https://www.wbtuning.nl/1533-large_default/vacuum-nippel-polini-m6x1.jpg', 'Polini', 'P3110101', 19, 4.45),
(173, 'Carterset 8.1 CNC Piaggio 125-180cc', 'https://www.wbtuning.nl/447-large_default/carterset-81-cnc-piaggio-125-180cc.jpg', 'Ottopuntouno', 'OT-NGN06', 20, 1799.95),
(174, 'Carterset 8.1 Fireblade CNC Piaggio 70-100cc', 'https://www.wbtuning.nl/442-large_default/carterset-81-fireblade-cnc-piaggio-70-100cc.jpg', 'Ottopuntouno', 'OT-NGN04', 20, 1511.10),
(175, 'Carterset Malossi RC-One Piaggio', 'https://www.wbtuning.nl/457-large_default/carterset-malossi-rc-one-piaggio-.jpg', 'MALOSSI', '5715845', 20, 472.50),
(176, 'Complete motor kit MALOSSI RC-ONE 94cc for scooter PIAGGIO', 'https://www.wbtuning.nl/510-large_default/complete-motor-kit-malossi-rc-one-94cc-for-scooter-piaggio-.jpg', 'MALOSSI', '4917550', 20, 3599.99),
(177, 'Kickstartdeksel RC-one Piaggio 2-takt Malossi ', 'https://www.wbtuning.nl/1405-large_default/kickstartdeksel-rc-one-piaggio-2-takt-malossi-5717217.jpg', 'MALOSSI', '5717218', 21, 184.46);

-- --------------------------------------------------------

--
-- Table structure for table `purchase`
--

DROP TABLE IF EXISTS `purchase`;
CREATE TABLE `purchase` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date` datetime NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase`
--

INSERT INTO `purchase` (`id`, `user_id`, `date`, `status`) VALUES
(1, 1, '2025-06-16 14:14:18', ''),
(2, 1, '2025-06-16 14:23:08', 'We have received your order');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_line`
--

DROP TABLE IF EXISTS `purchase_line`;
CREATE TABLE `purchase_line` (
  `id` int(11) NOT NULL,
  `purchase_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_line`
--

INSERT INTO `purchase_line` (`id`, `purchase_id`, `product_id`, `quantity`) VALUES
(1, 1, 2, 1),
(2, 1, 1, 1),
(3, 2, 17, 1);

-- --------------------------------------------------------

--
-- Table structure for table `subcategorie`
--

DROP TABLE IF EXISTS `subcategorie`;
CREATE TABLE `subcategorie` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategorie`
--

INSERT INTO `subcategorie` (`id`, `name`, `image`, `category`) VALUES
(1, 'Standaard cilinders', 'https://www.wbtuning.nl/c/86-category_default/cilinder-kits.jpg', 'cilinder'),
(2, 'Getunede cilinders', 'https://www.wbtuning.nl/c/163-category_default/getunede-cilinders.jpg', 'cilinder'),
(3, 'Zuigers', 'https://www.wbtuning.nl/c/87-category_default/zuigers.jpg', 'cilinder'),
(4, 'Cilinder buitenkop', 'https://www.wbtuning.nl/c/88-category_default/cilinder-buitenkop.jpg', 'cilinder'),
(5, 'Cilinder binnenkop', 'https://www.wbtuning.nl/c/89-category_default/cilinder-binnenkop.jpg', 'cilinder'),
(6, 'Cilinder pakkingen', 'https://www.wbtuning.nl/c/90-category_default/cilinder-pakkingen.jpg', 'cilinder'),
(7, 'Cilinder toebehoren', 'https://www.wbtuning.nl/c/91-category_default/cilinder-toebehoren.jpg', 'cilinder'),
(8, 'Krukassen', 'https://www.wbtuning.nl/c/92-category_default/krukassen.jpg', 'krukas'),
(9, 'Krukas lagers & keerringen', 'https://www.wbtuning.nl/c/93-category_default/krukas-lagers-keerringen.jpg', 'krukas'),
(10, 'Krukas toebehoren', 'https://www.wbtuning.nl/c/95-category_default/krukas-toebehoren.jpg', 'krukas'),
(11, 'Carburateurs', 'https://www.wbtuning.nl/c/100-category_default/carburateurs.jpg', 'carburateur'),
(12, 'Spruitstukken', 'https://www.wbtuning.nl/c/101-category_default/spruitstukken.jpg', 'carburateur'),
(13, 'Membranen\r\n', 'https://www.wbtuning.nl/c/102-category_default/membranen.jpg', 'carburateur'),
(14, 'Inlaat adapters\r\n', 'https://www.wbtuning.nl/c/103-category_default/inlaat-adapters.jpg', 'carburateur'),
(15, 'Sproeiers', 'https://www.wbtuning.nl/c/104-category_default/sproeiers.jpg', 'carburateur'),
(16, 'Benzinefilters', 'https://www.wbtuning.nl/c/105-category_default/benzinefilters.jpg', 'carburateur'),
(17, 'Luchtfilters', 'https://www.wbtuning.nl/c/106-category_default/luchtfilters.jpg', 'carburateur'),
(18, 'Benzinekranen', 'https://www.wbtuning.nl/c/107-category_default/benzinekranen.jpg', 'carburateur'),
(19, 'Carburateur en inlaat toebehoren', 'https://www.wbtuning.nl/c/108-category_default/carburateur-en-inlaat-toebehoren.jpg', 'carburateur'),
(20, 'Cartersets', 'https://www.wbtuning.nl/c/127-category_default/cartersets.jpg', 'carter'),
(21, 'Kickstartdeksels', 'https://www.wbtuning.nl/c/128-category_default/kickstartdeksels.jpg', 'carter'),
(22, 'Waterpomp', 'https://www.wbtuning.nl/c/129-category_default/waterpomp.jpg', 'carter'),
(23, 'Oliepomp', 'https://www.wbtuning.nl/c/130-category_default/oliepomp.jpg', 'carter'),
(24, 'Braces', 'https://www.wbtuning.nl/c/155-category_default/braces.jpg', 'carter'),
(25, 'Benzinefilters', 'https://www.wbtuning.nl/c/156-category_default/kickstart-delen.jpg', 'carter'),
(26, 'Kickstart delen', 'https://www.wbtuning.nl/c/106-category_default/luchtfilters.jpg', 'carter'),
(27, 'Standaard & Paddocks', 'https://www.wbtuning.nl/c/157-category_default/standaard-paddocks.jpg', 'carter'),
(28, 'Startmotor', 'https://www.wbtuning.nl/c/194-category_default/startmotor.jpg', 'carter'),
(29, 'Carters toebehoren', 'https://www.wbtuning.nl/c/131-category_default/carters-toebehoren.jpg', 'carter'),
(30, 'Race uitlaten', 'https://www.wbtuning.nl/c/96-category_default/race-uitlaten.jpg', 'uitlaat'),
(31, 'Standaard uitlaten', 'https://www.wbtuning.nl/c/97-category_default/standaard-uitlaten.jpg', 'uitlaat'),
(32, 'Uitlaat bochten', 'https://www.wbtuning.nl/c/98-category_default/uitlaat-bochten.jpg', 'uitlaat'),
(33, 'Uitlaat toebehoren', 'https://www.wbtuning.nl/c/99-category_default/uitlaat-toebehoren.jpg', 'uitlaat'),
(34, 'Variateuren', 'https://www.wbtuning.nl/c/109-category_default/variateuren.jpg', 'overbrenging'),
(35, 'V-snaren', 'https://www.wbtuning.nl/c/110-category_default/v-snaren.jpg', 'overbrenging'),
(36, 'Rollensets', 'https://www.wbtuning.nl/c/111-category_default/rollensets.jpg', 'overbrenging'),
(37, 'Halfpoulie', 'https://www.wbtuning.nl/c/112-category_default/halfpoulie.jpg', 'overbrenging'),
(38, 'Shimsets', 'https://www.wbtuning.nl/c/113-category_default/shimsets.jpg', 'overbrenging'),
(39, 'Variateur en v-snaren toebehoren', 'https://www.wbtuning.nl/c/114-category_default/variateur-en-v-snaren-toebehoren.jpg', 'overbrenging'),
(40, 'Race ontsteking', 'https://www.wbtuning.nl/c/132-category_default/race-ontsteking.jpg', 'ontsteking'),
(41, 'Standaard ontsteking', 'https://www.wbtuning.nl/c/133-category_default/standaard-ontsteking.jpg', 'ontsteking'),
(42, 'Bougie', 'https://www.wbtuning.nl/c/134-category_default/bougie.jpg', 'ontsteking'),
(43, 'Bougiedop & bougiekabel', 'https://www.wbtuning.nl/c/135-category_default/bougiedop-bougiekabel.jpg', 'ontsteking'),
(44, 'Bobine & CDI', 'https://www.wbtuning.nl/c/136-category_default/bobine-cdi.jpg', 'ontsteking'),
(45, 'Ontsteking toebehoren', 'https://www.wbtuning.nl/c/137-category_default/ontsteking-toebehoren.jpg', 'ontsteking'),
(46, 'Vertanding', 'https://www.wbtuning.nl/c/121-category_default/vertanding.jpg', 'vertanding'),
(47, 'Vertandingsdeksels', 'https://www.wbtuning.nl/c/122-category_default/vertandingsdeksels.jpg', 'vertanding'),
(48, 'Keerringen', 'https://www.wbtuning.nl/c/123-category_default/keerringen.jpg', 'vertanding'),
(49, 'Lagers', 'https://www.wbtuning.nl/c/124-category_default/lagers.jpg', 'vertanding'),
(50, 'Vertandingsolie', 'https://www.wbtuning.nl/c/125-category_default/vertandingsolie.jpg', 'vertanding'),
(51, 'Vertanding toebehoren', 'https://www.wbtuning.nl/c/126-category_default/vertanding-toebehoren.jpg', 'vertanding'),
(52, 'Schokbrekers', 'https://www.wbtuning.nl/c/56-category_default/schokbrekers.jpg', 'frame'),
(53, 'Voorvork', 'https://www.wbtuning.nl/c/57-category_default/voorvork.jpg', 'frame'),
(54, 'Subframe & swingarm', 'https://www.wbtuning.nl/c/58-category_default/subframe-swingarm.jpg', 'frame'),
(55, 'Ballhoofd & stuur', 'https://www.wbtuning.nl/c/59-category_default/ballhoofd-stuur.jpg', 'frame'),
(56, 'Spiegels', 'https://www.wbtuning.nl/c/158-category_default/spiegels.jpg', 'frame'),
(57, 'Contactslot', 'https://www.wbtuning.nl/c/161-category_default/contactslot.jpg', 'frame'),
(58, 'Framedelen toebehoren', 'https://www.wbtuning.nl/c/60-category_default/framedelen-toebehoren.jpg', 'frame'),
(59, 'Valbeugels', 'https://www.wbtuning.nl/c/195-category_default/valbeugels.jpg', 'frame'),
(60, 'Remklauwen', 'https://www.wbtuning.nl/c/72-category_default/remklauwen.jpg', 'rem'),
(61, 'Remschijven', 'https://www.wbtuning.nl/c/73-category_default/remschijven.jpg', 'rem'),
(62, 'Remblokken', 'https://www.wbtuning.nl/c/74-category_default/remblokken.jpg', 'rem'),
(63, 'Remleidingen', 'https://www.wbtuning.nl/c/75-category_default/remleidingen.jpg', 'rem'),
(64, 'Remsegmenten', 'https://www.wbtuning.nl/c/76-category_default/remsegmenten.jpg', 'rem'),
(65, 'Rempompen', 'https://www.wbtuning.nl/c/77-category_default/rempompen.jpg', 'rem'),
(66, 'Rem kits', 'https://www.wbtuning.nl/c/162-category_default/rem-kits.jpg', 'rem'),
(67, 'Rem toebehoren', 'https://www.wbtuning.nl/c/78-category_default/rem-toebehoren.jpg', 'rem'),
(68, 'Revisiesets', 'https://www.wbtuning.nl/c/82-category_default/revisiesets.jpg', 'revisieset'),
(69, 'Lagers', 'https://www.wbtuning.nl/c/83-category_default/lagers.jpg', 'revisieset'),
(70, 'O-ringen', 'https://www.wbtuning.nl/c/180-category_default/o-ringen.jpg', 'revisieset'),
(71, 'Keerringen', 'https://www.wbtuning.nl/c/84-category_default/keerringen.jpg', 'revisieset'),
(72, 'Rubbers', 'https://www.wbtuning.nl/c/85-category_default/rubbers.jpg', 'revisieset'),
(73, 'Koppelingen', 'https://www.wbtuning.nl/c/115-category_default/koppelingen.jpg', 'koppeling'),
(74, 'Koppelingshuizen', 'https://www.wbtuning.nl/c/116-category_default/koppelingshuizen.jpg', 'koppeling'),
(75, 'Poulies', 'https://www.wbtuning.nl/c/117-category_default/poulies.jpg', 'koppeling'),
(76, 'Trekveren', 'https://www.wbtuning.nl/c/118-category_default/trekveren.jpg', 'koppeling'),
(77, 'Drukveren', 'https://www.wbtuning.nl/c/119-category_default/drukveren.jpg', 'koppeling'),
(78, 'Koppeling toebehoren', 'https://www.wbtuning.nl/c/120-category_default/koppeling-toebehoren.jpg', 'koppeling'),
(79, 'Losse kapdelen', 'https://www.wbtuning.nl/c/79-category_default/losse-kapdelen.jpg', 'beplating'),
(80, 'Spatborden', 'https://www.wbtuning.nl/c/80-category_default/spatborden.jpg', 'beplating'),
(81, 'Bouten, moeren en schroeven', 'https://www.wbtuning.nl/c/159-category_default/bouten-moeren-en-schroeven.jpg', 'beplating'),
(82, 'Speednut clips', 'https://www.wbtuning.nl/c/160-category_default/speednut-clips.jpg', 'beplating'),
(83, 'Carbon onderdelen', 'https://www.wbtuning.nl/1867-home_default/forged-carbon-schokbrekerkap-piaggio-zip-sp.jpg', 'beplating'),
(84, 'Kappensets', 'https://www.wbtuning.nl/2007-home_default/kappenset-piaggio-zip-2000-sp-look-5delig-polini.jpg', 'beplating');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(180) NOT NULL,
  `roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '(DC2Type:json)' CHECK (json_valid(`roles`)),
  `password` varchar(255) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `zip_code` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `email`, `roles`, `password`, `first_name`, `last_name`, `phone_number`, `address`, `zip_code`) VALUES
(1, 'daantjeyannick@gmail.com', '[]', '$2y$13$PWaTsO/C8MC3oMJNW55yMegd2rM0uU3juXPaoavuqkY4GXtoYJQvO', 'Yannick', 'Daantje', '0613665333', 'Hellingen21', '3086EK'),
(2, 'admin@admin.com', '[\"ROLE_ADMIN\"]', '$2y$13$dwCO2YaBaMRw33u.dXPmfum9As1nYBhf65NR135CiZFDLc/A.IxqO', 'admin', 'adim', '05123456789', 'denhaag', '3086EK');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Indexes for table `messenger_messages`
--
ALTER TABLE `messenger_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_75EA56E0FB7336F0` (`queue_name`),
  ADD KEY `IDX_75EA56E0E3BD61CE` (`available_at`),
  ADD KEY `IDX_75EA56E016BA31DB` (`delivered_at`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase`
--
ALTER TABLE `purchase`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_6117D13BA76ED395` (`user_id`);

--
-- Indexes for table `purchase_line`
--
ALTER TABLE `purchase_line`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_A1A77C95558FBEB9` (`purchase_id`),
  ADD KEY `IDX_A1A77C954584665A` (`product_id`);

--
-- Indexes for table `subcategorie`
--
ALTER TABLE `subcategorie`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_8D93D649E7927C74` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `messenger_messages`
--
ALTER TABLE `messenger_messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- AUTO_INCREMENT for table `purchase`
--
ALTER TABLE `purchase`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `purchase_line`
--
ALTER TABLE `purchase_line`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `subcategorie`
--
ALTER TABLE `subcategorie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `purchase`
--
ALTER TABLE `purchase`
  ADD CONSTRAINT `FK_6117D13BA76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);

--
-- Constraints for table `purchase_line`
--
ALTER TABLE `purchase_line`
  ADD CONSTRAINT `FK_A1A77C954584665A` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `FK_A1A77C95558FBEB9` FOREIGN KEY (`purchase_id`) REFERENCES `purchase` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
