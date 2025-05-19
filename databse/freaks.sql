-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Gegenereerd op: 19 mei 2025 om 20:50
-- Serverversie: 10.4.32-MariaDB
-- PHP-versie: 8.2.12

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
-- Tabelstructuur voor tabel `doctrine_migration_versions`
--

CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `doctrine_migration_versions`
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
('DoctrineMigrations\\Version20250519175528', '2025-05-19 19:55:33', 53);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `messenger_messages`
--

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
-- Tabelstructuur voor tabel `products`
--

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
-- Gegevens worden geëxporteerd voor tabel `products`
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
(54, 'Ophoogplaat Stage 6 5mm voor Gilera & Piaggio 125cc – 180cc', 'https://www.wbtuning.nl/1460-large_default/ophoogplaat-stage-6-5mm-voor-gilera-piaggio-125cc-180cc.jpg', 'Stage 6', 'S6-80141ET03', 6, 15.26);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `subcategorie`
--

CREATE TABLE `subcategorie` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `subcategorie`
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
-- Tabelstructuur voor tabel `user`
--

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
-- Gegevens worden geëxporteerd voor tabel `user`
--

INSERT INTO `user` (`id`, `email`, `roles`, `password`, `first_name`, `last_name`, `phone_number`, `address`, `zip_code`) VALUES
(1, 'daantjeyannick@gmail.com', '[]', '$2y$13$PWaTsO/C8MC3oMJNW55yMegd2rM0uU3juXPaoavuqkY4GXtoYJQvO', 'Yannick', 'Daantje', '0613665333', 'Hellingen21', '3086EK');

--
-- Indexen voor geëxporteerde tabellen
--

--
-- Indexen voor tabel `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Indexen voor tabel `messenger_messages`
--
ALTER TABLE `messenger_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_75EA56E0FB7336F0` (`queue_name`),
  ADD KEY `IDX_75EA56E0E3BD61CE` (`available_at`),
  ADD KEY `IDX_75EA56E016BA31DB` (`delivered_at`);

--
-- Indexen voor tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexen voor tabel `subcategorie`
--
ALTER TABLE `subcategorie`
  ADD PRIMARY KEY (`id`);

--
-- Indexen voor tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_8D93D649E7927C74` (`email`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `messenger_messages`
--
ALTER TABLE `messenger_messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT voor een tabel `subcategorie`
--
ALTER TABLE `subcategorie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT voor een tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
