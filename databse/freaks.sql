-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Gegenereerd op: 27 apr 2025 om 11:43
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
('DoctrineMigrations\\Version20250427092437', '2025-04-27 11:24:41', 9);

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
(5, 'Zuigers', 'https://www.wbtuning.nl/c/87-category_default/zuigers.jpg', 'cilinder'),
(6, 'Cilinder buitenkop', 'https://www.wbtuning.nl/c/88-category_default/cilinder-buitenkop.jpg', 'cilinder'),
(7, 'Cilinder binnenkop', 'https://www.wbtuning.nl/c/89-category_default/cilinder-binnenkop.jpg', 'cilinder'),
(8, 'Cilinder pakkingen', 'https://www.wbtuning.nl/c/90-category_default/cilinder-pakkingen.jpg', 'cilinder'),
(9, 'Cilinder toebehoren', 'https://www.wbtuning.nl/c/91-category_default/cilinder-toebehoren.jpg', 'cilinder'),
(15, 'Krukassen', 'https://www.wbtuning.nl/c/92-category_default/krukassen.jpg', 'krukas'),
(16, 'Krukas lagers & keerringen', 'https://www.wbtuning.nl/c/93-category_default/krukas-lagers-keerringen.jpg', 'krukas'),
(17, 'Krukas toebehoren', 'https://www.wbtuning.nl/c/95-category_default/krukas-toebehoren.jpg', 'krukas'),
(21, 'Carburateurs', 'https://www.wbtuning.nl/c/100-category_default/carburateurs.jpg', 'carburateur'),
(22, 'Spruitstukken', 'https://www.wbtuning.nl/c/101-category_default/spruitstukken.jpg', 'carburateur'),
(23, 'Membranen\r\n', 'https://www.wbtuning.nl/c/102-category_default/membranen.jpg', 'carburateur'),
(24, 'Inlaat adapters\r\n', 'https://www.wbtuning.nl/c/103-category_default/inlaat-adapters.jpg', 'carburateur'),
(25, 'Sproeiers', 'https://www.wbtuning.nl/c/104-category_default/sproeiers.jpg', 'carburateur'),
(26, 'Benzinefilters', 'https://www.wbtuning.nl/c/105-category_default/benzinefilters.jpg', 'carburateur'),
(27, 'Luchtfilters', 'https://www.wbtuning.nl/c/106-category_default/luchtfilters.jpg', 'carburateur'),
(28, 'Benzinekranen', 'https://www.wbtuning.nl/c/107-category_default/benzinekranen.jpg', 'carburateur'),
(29, 'Carburateur en inlaat toebehoren', 'https://www.wbtuning.nl/c/108-category_default/carburateur-en-inlaat-toebehoren.jpg', 'carburateur');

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
-- Indexen voor tabel `subcategorie`
--
ALTER TABLE `subcategorie`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `messenger_messages`
--
ALTER TABLE `messenger_messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `subcategorie`
--
ALTER TABLE `subcategorie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
