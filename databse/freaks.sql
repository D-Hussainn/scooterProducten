-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Gegenereerd op: 19 mei 2025 om 11:09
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
('DoctrineMigrations\\Version20250501102610', '2025-05-01 12:26:38', 12);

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
  `price` decimal(7,2) NOT NULL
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
(29, 'Carburateur en inlaat toebehoren', 'https://www.wbtuning.nl/c/108-category_default/carburateur-en-inlaat-toebehoren.jpg', 'carburateur'),
(39, 'Cartersets', 'https://www.wbtuning.nl/c/127-category_default/cartersets.jpg', 'carter'),
(40, 'Kickstartdeksels', 'https://www.wbtuning.nl/c/128-category_default/kickstartdeksels.jpg', 'carter'),
(41, 'Waterpomp', 'https://www.wbtuning.nl/c/129-category_default/waterpomp.jpg', 'carter'),
(42, 'Oliepomp', 'https://www.wbtuning.nl/c/130-category_default/oliepomp.jpg', 'carter'),
(43, 'Braces', 'https://www.wbtuning.nl/c/155-category_default/braces.jpg', 'carter'),
(44, 'Benzinefilters', 'https://www.wbtuning.nl/c/156-category_default/kickstart-delen.jpg', 'carter'),
(45, 'Kickstart delen', 'https://www.wbtuning.nl/c/106-category_default/luchtfilters.jpg', 'carter'),
(46, 'Standaard & Paddocks', 'https://www.wbtuning.nl/c/157-category_default/standaard-paddocks.jpg', 'carter'),
(47, 'Startmotor', 'https://www.wbtuning.nl/c/194-category_default/startmotor.jpg', 'carter'),
(48, 'Carters toebehoren', 'https://www.wbtuning.nl/c/131-category_default/carters-toebehoren.jpg', 'carter'),
(59, 'Race uitlaten', 'https://www.wbtuning.nl/c/96-category_default/race-uitlaten.jpg', 'uitlaat'),
(60, 'Standaard uitlaten', 'https://www.wbtuning.nl/c/97-category_default/standaard-uitlaten.jpg', 'uitlaat'),
(61, 'Uitlaat bochten', 'https://www.wbtuning.nl/c/98-category_default/uitlaat-bochten.jpg', 'uitlaat'),
(62, 'Uitlaat toebehoren', 'https://www.wbtuning.nl/c/99-category_default/uitlaat-toebehoren.jpg', 'uitlaat'),
(63, 'Variateuren', 'https://www.wbtuning.nl/c/109-category_default/variateuren.jpg', 'overbrenging'),
(64, 'V-snaren', 'https://www.wbtuning.nl/c/110-category_default/v-snaren.jpg', 'overbrenging'),
(65, 'Rollensets', 'https://www.wbtuning.nl/c/111-category_default/rollensets.jpg', 'overbrenging'),
(66, 'Halfpoulie', 'https://www.wbtuning.nl/c/112-category_default/halfpoulie.jpg', 'overbrenging'),
(67, 'Shimsets', 'https://www.wbtuning.nl/c/113-category_default/shimsets.jpg', 'overbrenging'),
(68, 'Variateur en v-snaren toebehoren', 'https://www.wbtuning.nl/c/114-category_default/variateur-en-v-snaren-toebehoren.jpg', 'overbrenging'),
(69, 'Race ontsteking', 'https://www.wbtuning.nl/c/132-category_default/race-ontsteking.jpg', 'ontsteking'),
(70, 'Standaard ontsteking', 'https://www.wbtuning.nl/c/133-category_default/standaard-ontsteking.jpg', 'ontsteking'),
(71, 'Bougie', 'https://www.wbtuning.nl/c/134-category_default/bougie.jpg', 'ontsteking'),
(72, 'Bougiedop & bougiekabel', 'https://www.wbtuning.nl/c/135-category_default/bougiedop-bougiekabel.jpg', 'ontsteking'),
(73, 'Bobine & CDI', 'https://www.wbtuning.nl/c/136-category_default/bobine-cdi.jpg', 'ontsteking'),
(74, 'Ontsteking toebehoren', 'https://www.wbtuning.nl/c/137-category_default/ontsteking-toebehoren.jpg', 'ontsteking'),
(75, 'Vertanding', 'https://www.wbtuning.nl/c/121-category_default/vertanding.jpg', 'vertanding'),
(76, 'Vertandingsdeksels', 'https://www.wbtuning.nl/c/122-category_default/vertandingsdeksels.jpg', 'vertanding'),
(77, 'Keerringen', 'https://www.wbtuning.nl/c/123-category_default/keerringen.jpg', 'vertanding'),
(78, 'Lagers', 'https://www.wbtuning.nl/c/124-category_default/lagers.jpg', 'vertanding'),
(79, 'Vertandingsolie', 'https://www.wbtuning.nl/c/125-category_default/vertandingsolie.jpg', 'vertanding'),
(80, 'Vertanding toebehoren', 'https://www.wbtuning.nl/c/126-category_default/vertanding-toebehoren.jpg', 'vertanding'),
(81, 'Schokbrekers', 'https://www.wbtuning.nl/c/56-category_default/schokbrekers.jpg', 'frame'),
(82, 'Voorvork', 'https://www.wbtuning.nl/c/57-category_default/voorvork.jpg', 'frame'),
(83, 'Subframe & swingarm', 'https://www.wbtuning.nl/c/58-category_default/subframe-swingarm.jpg', 'frame'),
(84, 'Ballhoofd & stuur', 'https://www.wbtuning.nl/c/59-category_default/ballhoofd-stuur.jpg', 'frame'),
(85, 'Spiegels', 'https://www.wbtuning.nl/c/158-category_default/spiegels.jpg', 'frame'),
(86, 'Contactslot', 'https://www.wbtuning.nl/c/161-category_default/contactslot.jpg', 'frame'),
(87, 'Framedelen toebehoren', 'https://www.wbtuning.nl/c/60-category_default/framedelen-toebehoren.jpg', 'frame'),
(88, 'Valbeugels', 'https://www.wbtuning.nl/c/195-category_default/valbeugels.jpg', 'frame'),
(89, 'Remklauwen', 'https://www.wbtuning.nl/c/72-category_default/remklauwen.jpg', 'rem'),
(90, 'Remschijven', 'https://www.wbtuning.nl/c/73-category_default/remschijven.jpg', 'rem'),
(91, 'Remblokken', 'https://www.wbtuning.nl/c/74-category_default/remblokken.jpg', 'rem'),
(92, 'Remleidingen', 'https://www.wbtuning.nl/c/75-category_default/remleidingen.jpg', 'rem'),
(93, 'Remsegmenten', 'https://www.wbtuning.nl/c/76-category_default/remsegmenten.jpg', 'rem'),
(94, 'Rempompen', 'https://www.wbtuning.nl/c/77-category_default/rempompen.jpg', 'rem'),
(95, 'Rem kits', 'https://www.wbtuning.nl/c/162-category_default/rem-kits.jpg', 'rem'),
(96, 'Rem toebehoren', 'https://www.wbtuning.nl/c/78-category_default/rem-toebehoren.jpg', 'rem'),
(97, 'Revisiesets', 'https://www.wbtuning.nl/c/82-category_default/revisiesets.jpg', 'revisieset'),
(98, 'Lagers', 'https://www.wbtuning.nl/c/83-category_default/lagers.jpg', 'revisieset'),
(99, 'O-ringen', 'https://www.wbtuning.nl/c/180-category_default/o-ringen.jpg', 'revisieset'),
(100, 'Keerringen', 'https://www.wbtuning.nl/c/84-category_default/keerringen.jpg', 'revisieset'),
(101, 'Rubbers', 'https://www.wbtuning.nl/c/85-category_default/rubbers.jpg', 'revisieset'),
(102, 'Koppelingen', 'https://www.wbtuning.nl/c/115-category_default/koppelingen.jpg', 'koppeling'),
(103, 'Koppelingshuizen', 'https://www.wbtuning.nl/c/116-category_default/koppelingshuizen.jpg', 'koppeling'),
(104, 'Poulies', 'https://www.wbtuning.nl/c/117-category_default/poulies.jpg', 'koppeling'),
(105, 'Trekveren', 'https://www.wbtuning.nl/c/118-category_default/trekveren.jpg', 'koppeling'),
(106, 'Drukveren', 'https://www.wbtuning.nl/c/119-category_default/drukveren.jpg', 'koppeling'),
(107, 'Koppeling toebehoren', 'https://www.wbtuning.nl/c/120-category_default/koppeling-toebehoren.jpg', 'koppeling'),
(108, 'Losse kapdelen', 'https://www.wbtuning.nl/c/79-category_default/losse-kapdelen.jpg', 'beplating'),
(109, 'Spatborden', 'https://www.wbtuning.nl/c/80-category_default/spatborden.jpg', 'beplating'),
(110, 'Bouten, moeren en schroeven', 'https://www.wbtuning.nl/c/159-category_default/bouten-moeren-en-schroeven.jpg', 'beplating'),
(111, 'Speednut clips', 'https://www.wbtuning.nl/c/160-category_default/speednut-clips.jpg', 'beplating'),
(112, 'Carbon onderdelen', 'https://www.wbtuning.nl/1867-home_default/forged-carbon-schokbrekerkap-piaggio-zip-sp.jpg', 'beplating'),
(113, 'Kappensets', 'https://www.wbtuning.nl/2007-home_default/kappenset-piaggio-zip-2000-sp-look-5delig-polini.jpg', 'beplating');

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `subcategorie`
--
ALTER TABLE `subcategorie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
