-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Hôte : database
-- Généré le : dim. 08 fév. 2026 à 15:06
-- Version du serveur : 8.0.45
-- Version de PHP : 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `GESTTRAVAUX`
--

-- --------------------------------------------------------

--
-- Structure de la table `bien`
--

CREATE TABLE `bien` (
  `id` int NOT NULL,
  `adresse` varchar(100) NOT NULL,
  `ville` varchar(50) NOT NULL,
  `code_postal` varchar(10) NOT NULL,
  `surface` decimal(6,2) NOT NULL,
  `id_proprietaire` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `bien`
--

INSERT INTO `bien` (`id`, `adresse`, `ville`, `code_postal`, `surface`, `id_proprietaire`) VALUES
(1, '45 rue de Turenne', 'Paris', '75003', 48.50, 1),
(2, '32 avenue Kléber', 'Paris', '75116', 115.00, 2),
(3, '2 allée des Jardins', 'Créteil', '94000', 82.00, 3),
(4, '10 boulevard Gallieni', 'Boulogne-Billancourt', '92100', 65.50, 4),
(5, '25 rue de la Villette', 'Montreuil', '93100', 78.20, 5),
(6, '18 rue Charles de Gaulle', 'Versailles', '78000', 52.00, 6),
(7, '7 place du 19 Mars 1962', 'Nanterre', '92000', 95.80, 7),
(8, '11 avenue du Général Leclerc', 'Colombes', '92700', 71.00, 8),
(9, '4 rue des Halles', 'Saint-Denis', '93200', 105.00, 9),
(10, '20 rue des Remparts', 'Argenteuil', '95100', 59.30, 10),
(11, '14 rue Saint-Lazare', 'Paris', '75009', 73.00, 1),
(12, '6 place Henri IV', 'Saint-Maur-des-Fossés', '94100', 88.50, 2),
(13, '50 rue de la République', 'Montigny-le-Bretonneux', '78180', 92.00, 3),
(14, '19 avenue de l\'Europe', 'Courbevoie', '92400', 62.00, 4),
(15, '8 rue de la Fontaine', 'Puteaux', '92800', 103.50, 5),
(31, '29 boulevard montaigut', 'Créteil', '94000', 50.00, 3);

-- --------------------------------------------------------

--
-- Structure de la table `categorie`
--

CREATE TABLE `categorie` (
  `id` int NOT NULL,
  `nom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `categorie`
--

INSERT INTO `categorie` (`id`, `nom`) VALUES
(20, 'Aménagement extérieur'),
(4, 'Carrelage'),
(8, 'Chauffage'),
(17, 'Climatisation'),
(14, 'Demolition'),
(22, 'Domotique'),
(2, 'Electricite'),
(21, 'Electricité basse tension'),
(19, 'Etanchéité'),
(18, 'Façade'),
(9, 'Isolation'),
(6, 'Maçonnerie'),
(5, 'Menuiserie'),
(13, 'Nettoyage'),
(3, 'Peinture'),
(1, 'Plomberie'),
(25, 'Pompe à chaleur'),
(15, 'Pose cuisine'),
(16, 'Pose salle de bain'),
(23, 'Rénovation globale'),
(11, 'Revêtement sol'),
(12, 'Serrurerie'),
(7, 'Toiture'),
(24, 'Traitement humidité'),
(10, 'Vitrerie');

-- --------------------------------------------------------

--
-- Structure de la table `chantier`
--

CREATE TABLE `chantier` (
  `id` int NOT NULL,
  `statut` varchar(50) DEFAULT 'A faire',
  `date_debut` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `date_creation` date NOT NULL,
  `id_inspecteur` int NOT NULL,
  `id_devis_type` int NOT NULL,
  `id_devis_entrepreneur_valide` int DEFAULT NULL,
  `id_bien` int NOT NULL,
  `id_entrepreneur` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `chantier`
--

INSERT INTO `chantier` (`id`, `statut`, `date_debut`, `date_fin`, `date_creation`, `id_inspecteur`, `id_devis_type`, `id_devis_entrepreneur_valide`, `id_bien`, `id_entrepreneur`) VALUES
(1, 'A faire', '2025-10-27', NULL, '2025-06-01', 1, 1, NULL, 1, NULL),
(2, 'A faire', '2025-10-27', NULL, '2025-06-01', 2, 2, NULL, 2, NULL),
(3, 'En cours', '2025-07-09', NULL, '2025-06-01', 3, 3, 3, 3, 6),
(4, 'Terminé', '2025-07-12', '2025-08-01', '2025-06-01', 4, 4, 4, 4, 4),
(5, 'En cours', '2025-07-15', NULL, '2025-06-01', 5, 5, 15, 5, 15),
(6, 'Interrompu', '2025-07-20', NULL, '2025-06-01', 6, 6, NULL, 6, NULL),
(7, 'A faire', '2025-07-22', NULL, '2025-06-01', 7, 7, NULL, 7, NULL),
(8, 'Terminé', '2025-07-25', '2025-08-10', '2025-06-01', 8, 8, 8, 8, 8),
(9, 'En cours', '2025-07-28', NULL, '2025-06-01', 9, 9, 9, 9, 11),
(10, 'A faire', '2025-08-01', NULL, '2025-06-01', 10, 10, NULL, 10, NULL),
(11, 'En cours', '2025-08-03', NULL, '2025-06-01', 11, 11, 11, 11, 1),
(12, 'Terminé', '2025-08-07', '2025-09-05', '2025-06-01', 12, 12, 12, 12, 2),
(13, 'A faire', '2025-08-10', NULL, '2025-06-01', 13, 13, NULL, 13, NULL),
(14, 'En cours', '2025-08-12', NULL, '2025-06-01', 14, 14, 14, 14, 28),
(15, 'Interrompu', '2025-08-15', NULL, '2025-06-01', 15, 15, NULL, 15, NULL),
(16, 'A faire', '2025-08-18', NULL, '2025-06-01', 16, 16, NULL, 1, NULL),
(17, 'En cours', '2025-08-20', NULL, '2025-06-01', 17, 17, 17, 2, 26),
(18, 'A faire', '2025-08-22', NULL, '2025-06-01', 18, 18, NULL, 5, NULL),
(19, 'Terminé', '2025-08-25', '2025-09-10', '2025-06-01', 19, 19, 19, 6, 6),
(20, 'En cours', '2025-10-27', NULL, '2025-06-01', 20, 20, 20, 10, 10);

-- --------------------------------------------------------

--
-- Structure de la table `constat_inspecteur`
--

CREATE TABLE `constat_inspecteur` (
  `id` int NOT NULL,
  `id_photo` int NOT NULL,
  `id_document` int NOT NULL,
  `id_chantier` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `constat_inspecteur`
--

INSERT INTO `constat_inspecteur` (`id`, `id_photo`, `id_document`, `id_chantier`) VALUES
(1, 1, 1, 3),
(2, 2, 2, 4),
(3, 3, 3, 5),
(4, 4, 4, 8),
(5, 5, 5, 9),
(6, 6, 6, 11),
(7, 7, 7, 12),
(8, 8, 8, 14),
(9, 9, 9, 17),
(10, 10, 10, 19);

-- --------------------------------------------------------

--
-- Structure de la table `devis_entrepreneur`
--

CREATE TABLE `devis_entrepreneur` (
  `id` int NOT NULL,
  `id_chantier` int NOT NULL,
  `id_entrepreneur` int NOT NULL,
  `date_proposition` date NOT NULL,
  `date_debut_chantier` date NOT NULL,
  `prix_total` decimal(15,2) DEFAULT '0.00',
  `statut` varchar(50) NOT NULL DEFAULT 'Proposé'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `devis_entrepreneur`
--

INSERT INTO `devis_entrepreneur` (`id`, `id_chantier`, `id_entrepreneur`, `date_proposition`, `date_debut_chantier`, `prix_total`, `statut`) VALUES
(1, 1, 1, '2025-11-02', '2025-11-15', 75.00, 'Proposé'),
(2, 1, 25, '2025-11-03', '2025-11-10', 85.00, 'Proposé'),
(3, 3, 6, '2025-07-08', '2025-07-09', 200.00, 'Validé'),
(4, 4, 4, '2025-07-13', '2025-07-14', 750.00, 'Validé'),
(5, 2, 29, '2025-11-04', '2025-11-25', 800.00, 'Proposé'),
(6, 2, 11, '2025-11-05', '2025-12-05', 900.00, 'Proposé'),
(7, 7, 2, '2025-11-01', '2025-11-20', 2000.00, 'Proposé'),
(8, 8, 8, '2025-07-26', '2025-07-28', NULL, 'Validé'),
(9, 9, 11, '2025-07-30', '2025-08-01', NULL, 'Validé'),
(11, 11, 1, '2025-08-05', '2025-08-07', NULL, 'Validé'),
(12, 12, 2, '2025-08-09', '2025-08-11', NULL, 'Validé'),
(14, 14, 28, '2025-08-14', '2025-08-16', NULL, 'Validé'),
(15, 5, 15, '2025-07-17', '2025-07-19', NULL, 'Validé'),
(17, 17, 26, '2025-08-22', '2025-08-24', NULL, 'Validé'),
(19, 19, 6, '2025-08-27', '2025-08-29', NULL, 'Validé'),
(20, 20, 10, '2025-09-01', '2025-09-03', NULL, 'Validé');

-- --------------------------------------------------------

--
-- Structure de la table `devis_entrepreneur_avoir_prestation`
--

CREATE TABLE `devis_entrepreneur_avoir_prestation` (
  `id_devis_entrepreneur` int NOT NULL,
  `id_prestation` int NOT NULL,
  `quantite` int NOT NULL,
  `prix_negocie` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `devis_entrepreneur_avoir_prestation`
--

INSERT INTO `devis_entrepreneur_avoir_prestation` (`id_devis_entrepreneur`, `id_prestation`, `quantite`, `prix_negocie`) VALUES
(1, 1, 1, 75.00),
(2, 1, 1, 85.00),
(3, 11, 1, 200.00),
(4, 5, 1, 200.00),
(4, 6, 1, 400.00),
(4, 46, 1, 150.00),
(5, 5, 1, 220.00),
(5, 6, 1, 430.00),
(5, 46, 1, 150.00),
(6, 5, 1, 250.00),
(6, 6, 1, 500.00),
(6, 46, 1, 150.00),
(7, 3, 1, 1000.00),
(7, 4, 1, 150.00),
(7, 37, 1, 100.00),
(7, 38, 1, 750.00);

-- --------------------------------------------------------

--
-- Structure de la table `devis_type`
--

CREATE TABLE `devis_type` (
  `id` int NOT NULL,
  `date_creation` date NOT NULL,
  `prix_total` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `devis_type`
--

INSERT INTO `devis_type` (`id`, `date_creation`, `prix_total`) VALUES
(1, '2025-07-01', 80.00),
(2, '2025-07-05', 830.00),
(3, '2025-07-10', 19050.00),
(4, '2025-07-12', 1320.00),
(5, '2025-07-15', 2180.00),
(6, '2025-07-20', 18750.00),
(7, '2025-07-22', 2200.00),
(8, '2025-07-25', 800.00),
(9, '2025-07-28', 3750.00),
(10, '2025-08-01', 700.00),
(11, '2025-08-03', 725.00),
(12, '2025-08-07', 1100.00),
(13, '2025-08-10', 7800.00),
(14, '2025-08-12', 3000.00),
(15, '2025-08-15', 9000.00),
(16, '2025-08-18', 2030.00),
(17, '2025-08-20', 1895.00),
(18, '2025-08-22', 3250.00),
(19, '2025-08-25', 2600.00),
(20, '2025-08-28', 12500.00);

-- --------------------------------------------------------

--
-- Structure de la table `devis_type_avoir_prestation`
--

CREATE TABLE `devis_type_avoir_prestation` (
  `id_devis_type` int NOT NULL,
  `id_prestation` int NOT NULL,
  `quantite` int NOT NULL,
  `prix` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `devis_type_avoir_prestation`
--

INSERT INTO `devis_type_avoir_prestation` (`id_devis_type`, `id_prestation`, `quantite`, `prix`) VALUES
(1, 1, 1, 80),
(2, 4, 1, 180),
(2, 17, 1, 570),
(2, 48, 2, 75),
(3, 11, 1, 1050),
(3, 39, 2, 9000),
(4, 8, 1, 1200),
(4, 46, 1, 120),
(5, 5, 1, 380),
(5, 9, 2, 900),
(6, 11, 4, 2200),
(6, 27, 1, 1150),
(6, 28, 4, 2200),
(7, 14, 1, 2200),
(8, 15, 1, 800),
(9, 5, 1, 150),
(9, 18, 3, 1200),
(10, 20, 1, 700),
(11, 22, 1, 1200),
(11, 46, 1, 125),
(12, 23, 5, 220),
(13, 25, 5, 150),
(13, 26, 1, 450),
(13, 33, 5, 1320),
(14, 32, 1, 3000),
(15, 29, 5, 1800),
(16, 30, 1, 950),
(16, 50, 1, 1080),
(17, 21, 1, 375),
(17, 37, 1, 120),
(17, 38, 2, 700),
(18, 35, 2, 900),
(18, 36, 2, 725),
(19, 40, 4, 650),
(20, 41, 1, 12500);

-- --------------------------------------------------------

--
-- Structure de la table `document`
--

CREATE TABLE `document` (
  `id` int NOT NULL,
  `nom` varchar(100) NOT NULL,
  `url` varchar(200) NOT NULL,
  `type` varchar(50) NOT NULL,
  `id_chantier` int NOT NULL,
  `id_inspecteur` int NOT NULL,
  `date_creation` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `document`
--

INSERT INTO `document` (`id`, `nom`, `url`, `type`, `id_chantier`, `id_inspecteur`, `date_creation`) VALUES
(1, 'Rapport initial - S.D', '/url1', 'PDF', 3, 3, '2025-07-09'),
(2, 'Certificat fin de travaux', '/url2', 'PDF', 4, 4, '2025-08-01'),
(3, 'Plan cuisine', '/url3', 'PNG', 5, 5, '2025-07-16'),
(4, 'Bon de livraison démolition', '/url4', 'PDF', 8, 8, '2025-07-26'),
(5, 'Compte rendu mi-chantier', '/url5', 'PDF', 9, 9, '2025-08-01'),
(6, 'Rapport plomberie', '/url6', 'PDF', 11, 11, '2025-08-04'),
(7, 'Fiche technique SdB', '/url7', 'PDF', 12, 12, '2025-08-08'),
(8, 'Autorisation démolition', '/url8', 'PDF', 14, 14, '2025-08-13'),
(9, 'Plan électricité', '/url9', 'PNG', 17, 17, '2025-08-21'),
(10, 'Certificat étanchéité', '/url10', 'PDF', 19, 19, '2025-09-10');

-- --------------------------------------------------------

--
-- Structure de la table `entrepreneur`
--

CREATE TABLE `entrepreneur` (
  `id` int NOT NULL,
  `nom` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `adresse` varchar(100) NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `ville` varchar(50) NOT NULL,
  `code_postal` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `entrepreneur`
--

INSERT INTO `entrepreneur` (`id`, `nom`, `email`, `adresse`, `telephone`, `ville`, `code_postal`) VALUES
(1, 'Sarl PlombPlus', 'contact@plombplus.fr', '4 rue du Canal', '0670000001', 'Paris', '75010'),
(2, 'ElecPro', 'contact@elecpro.fr', '12 avenue Ledru Rollin', '0670000002', 'Paris', '75012'),
(3, 'Peintures Dupont', 'info@peinturesdupont.fr', '6 rue de la Liberté', '0670000003', 'Montreuil', '93100'),
(4, 'Carrelage & Co', 'contact@carrelageco.fr', '3 allée des Arts', '0670000004', 'Nanterre', '92000'),
(5, 'Menuiserie Lemoine', 'contact@menuiserie-lemoine.fr', '10 rue des Ateliers', '0670000005', 'Versailles', '78000'),
(6, 'MaconPro', 'contact@maconpro.fr', '8 rue du Moulin Basset', '0670000006', 'Saint-Denis', '93200'),
(7, 'Toitures Renaud', 'contact@toituresrenaud.fr', '1 avenue des Tuileries', '0670000007', 'Asnières-sur-Seine', '92600'),
(8, 'Chauffage Express', 'contact@chauffexpress.fr', '5 rue des Frères Lumière', '0670000008', 'Colombes', '92700'),
(9, 'Isolation Plus', 'contact@isoplus.fr', '7 rue des Plantes', '0670000009', 'Courbevoie', '92400'),
(10, 'Vitrerie Laurent', 'contact@vitrerie-laurent.fr', '9 rue du Centre', '0670000010', 'Argenteuil', '95100'),
(11, 'Sols et Parquets', 'contact@solsparquets.fr', '14 rue du Parc', '0670000011', 'Clichy', '92110'),
(12, 'Serrurier 24/7', 'contact@serr24.fr', '2 place Victor Hugo', '0670000012', 'Boulogne-Billancourt', '92100'),
(13, 'NetPro', 'contact@netpro.fr', '18 rue du Commerce', '0670000013', 'Rueil-Malmaison', '92500'),
(14, 'DemoTech', 'contact@demotech.fr', '20 rue des Fleurs', '0670000014', 'Levallois-Perret', '92300'),
(15, 'Cuisines Modernes', 'contact@cuisinesmod.fr', '11 rue du Général Camou', '0670000015', 'Paris', '75007'),
(16, 'SdB Solutions', 'contact@sdbsolutions.fr', '6 place des Arts', '0670000016', 'Montreuil', '93100'),
(17, 'ClimExpert', 'contact@climexpert.fr', '3 avenue du Stade de France', '0670000017', 'Saint-Denis', '93200'),
(18, 'Façades Pro', 'contact@facadespro.fr', '8 rue du Faubourg Saint-Antoine', '0670000018', 'Paris', '75012'),
(19, 'EtancheTeam', 'contact@etancheteam.fr', '21 rue des Berges', '0670000019', 'Argenteuil', '95100'),
(20, 'Jardin & Co', 'contact@jardinco.fr', '5 rue des Tilleuls', '0670000020', 'Asnières-sur-Seine', '92600'),
(21, 'Domotique Auto', 'contact@domauto.fr', '13 rue de l\'Industrie', '0670000021', 'Saint-Ouen', '93400'),
(22, 'RenovGlobal', 'contact@renovglobal.fr', '17 rue Victor Hugo', '0670000022', 'Colombes', '92700'),
(23, 'Humidex', 'contact@humidex.fr', '4 rue des Sablons', '0670000023', 'Versailles', '78000'),
(24, 'Pompes & Confort', 'contact@pompesconfort.fr', '6 rue du Lac', '0670000024', 'Puteaux', '92800'),
(25, 'Express Plomb', 'contact@expressplomb.fr', '2 rue des Oiseaux', '0670000025', 'Créteil', '94000'),
(26, 'Artisan Electric', 'contact@artisan-elec.fr', '9 rue Pasteur', '0670000026', 'Ivry-sur-Seine', '94200'),
(27, 'Atelier Menuiserie', 'contact@atelier-menuis.fr', '12 rue des Artisans', '0670000027', 'Argenteuil', '95100'),
(28, 'Carrelages Modernes', 'contact@carrelagesmodernes.fr', '14 rue du Marché', '0670000028', 'Courbevoie', '92400'),
(29, 'Peintures & Fils', 'contact@peinturesfils.fr', '10 rue du Moulin', '0670000029', 'Rueil-Malmaison', '92500'),
(30, 'Chantier Express', 'contact@chantierexpress.fr', '1 rue de la Gare', '0670000030', 'Colombes', '92700'),
(31, 'sika', 'avital', '29 bd montaigut', '0767265322', 'Créteil', '94000'),
(32, 'eden1', 'eden@gmail.com', '7 allée du Bouvreuil', '0768631083', 'Limeil-Brevannes', '94450'),
(33, 'Levana', 'levana@gmail.com', '29 rue de la liberté', '0699885816', 'Paris', '75019'),
(34, 'chiche', 'adam@gmail.com', '28 rue du Bouvreuil', '0699785913', 'Limeil-Brevannes', '94450'),
(35, 'rap', 'lenny@gmail.com', '56 rue de valenton', '0688553377', 'Creteil', '94000');

-- --------------------------------------------------------

--
-- Structure de la table `entrepreneur_appartenir_categorie`
--

CREATE TABLE `entrepreneur_appartenir_categorie` (
  `id_categorie` int NOT NULL,
  `id_entrepreneur` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `entrepreneur_appartenir_categorie`
--

INSERT INTO `entrepreneur_appartenir_categorie` (`id_categorie`, `id_entrepreneur`) VALUES
(1, 12),
(1, 22),
(1, 26),
(1, 34),
(2, 4),
(2, 13),
(2, 17),
(2, 18),
(2, 20),
(2, 22),
(2, 23),
(2, 26),
(2, 33),
(2, 34),
(3, 12),
(3, 14),
(3, 18),
(3, 21),
(3, 22),
(3, 26),
(3, 29),
(3, 34),
(3, 35),
(4, 13),
(4, 17),
(4, 18),
(4, 20),
(4, 21),
(4, 22),
(4, 24),
(4, 26),
(4, 28),
(4, 31),
(4, 33),
(4, 34),
(4, 35),
(5, 12),
(5, 20),
(5, 22),
(5, 26),
(5, 27),
(5, 29),
(5, 31),
(5, 34),
(5, 35),
(6, 17),
(6, 22),
(6, 26),
(6, 34),
(6, 35),
(7, 17),
(7, 22),
(7, 26),
(7, 34),
(7, 35),
(8, 22),
(8, 26),
(8, 33),
(8, 34),
(8, 35),
(9, 22),
(9, 26),
(9, 27),
(9, 34),
(9, 35),
(10, 22),
(10, 26),
(10, 34),
(10, 35),
(11, 22),
(11, 23),
(11, 26),
(11, 28),
(11, 34),
(11, 35),
(12, 22),
(12, 23),
(12, 26),
(12, 34),
(12, 35),
(13, 22),
(13, 26),
(13, 34),
(13, 35),
(14, 12),
(14, 21),
(14, 22),
(14, 23),
(14, 26),
(14, 35),
(15, 15),
(15, 22),
(15, 26),
(15, 35),
(16, 12),
(16, 16),
(16, 21),
(16, 22),
(16, 26),
(16, 35),
(17, 22),
(17, 26),
(17, 35),
(18, 22),
(18, 26),
(18, 35),
(19, 22),
(19, 26),
(19, 35),
(20, 22),
(20, 26),
(20, 35),
(21, 19),
(21, 22),
(21, 26),
(21, 32),
(21, 35),
(22, 22),
(22, 26),
(22, 32),
(22, 35),
(23, 12),
(23, 19),
(23, 22),
(23, 26),
(23, 30),
(23, 32),
(23, 35),
(24, 12),
(24, 22),
(24, 26),
(24, 30),
(25, 19),
(25, 22),
(25, 26),
(25, 30);

-- --------------------------------------------------------

--
-- Structure de la table `envoi_chantier_entrepreneur`
--

CREATE TABLE `envoi_chantier_entrepreneur` (
  `id_chantier` int NOT NULL,
  `id_entrepreneur` int NOT NULL,
  `date_envoi` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `envoi_chantier_entrepreneur`
--

INSERT INTO `envoi_chantier_entrepreneur` (`id_chantier`, `id_entrepreneur`, `date_envoi`) VALUES
(1, 1, '2025-10-30'),
(1, 12, '2025-10-30'),
(1, 25, '2025-10-30'),
(2, 3, '2025-10-30'),
(2, 11, '2025-10-30'),
(2, 29, '2025-10-30'),
(7, 2, '2025-10-30'),
(7, 21, '2025-10-30'),
(7, 26, '2025-10-30');

-- --------------------------------------------------------

--
-- Structure de la table `inspecteur`
--

CREATE TABLE `inspecteur` (
  `id` int NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `adresse` varchar(100) NOT NULL,
  `ville` varchar(50) NOT NULL,
  `code_postal` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `inspecteur`
--

INSERT INTO `inspecteur` (`id`, `nom`, `prenom`, `email`, `telephone`, `adresse`, `ville`, `code_postal`) VALUES
(1, 'Legrand', 'Éric', 'eric.legrand@inspec.com', '0611001100', '18 rue Paul Bert', 'Paris', '75011'),
(2, 'Morel', 'Isabelle', 'isabelle.morel@inspec.com', '0611001101', '4 rue de Sèvres', 'Boulogne-Billancourt', '92100'),
(3, 'Gauthier', 'Olivier', 'olivier.gauthier@inspec.com', '0611001102', '9 avenue Jean Jaurès', 'Nanterre', '92000'),
(4, 'Faure', 'Sophie', 'sophie.faure@inspec.com', '0611001103', '2 rue de la Mairie', 'Saint-Denis', '93200'),
(5, 'Petit', 'Luc', 'luc.petit@inspec.com', '0611001104', '27 rue Victor Hugo', 'Montreuil', '93100'),
(6, 'Renaud', 'Marine', 'marine.renaud@inspec.com', '0611001105', '11 rue Nationale', 'Versailles', '78000'),
(7, 'Marchand', 'Antoine', 'antoine.marchand@inspec.com', '0611001106', '6 rue du Commerce', 'Colombes', '92700'),
(8, 'Collet', 'Nathalie', 'nathalie.collet@inspec.com', '0611001107', '14 rue de la Gare', 'Argenteuil', '95100'),
(9, 'Girard', 'Julien', 'julien.girard@inspec.com', '0611001108', '3 rue des Ecoles', 'Asnières-sur-Seine', '92600'),
(10, 'Boucher', 'Claire', 'claire.boucher@inspec.com', '0611001109', '20 avenue Foch', 'Rueil-Malmaison', '92500'),
(11, 'Perrin', 'Marc', 'marc.perrin@inspec.com', '0611001110', '8 rue Paul Vaillant', 'Courbevoie', '92400'),
(12, 'Lemoine', 'Aline', 'aline.lemoine@inspec.com', '0611001111', '5 rue des Lilas', 'Saint-Ouen', '93400'),
(13, 'Fontaine', 'Guy', 'guy.fontaine@inspec.com', '0611001112', '13 rue du Château', 'Suresnes', '92150'),
(14, 'Roux', 'Emma', 'emma.roux@inspec.com', '0611001113', '1 rue des Tilleuls', 'Ivry-sur-Seine', '94200'),
(15, 'Mercier', 'Paul', 'paul.mercier@inspec.com', '0611001114', '7 rue des Rosiers', 'Levallois-Perret', '92300'),
(16, 'Bertrand', 'Julie', 'julie.bertrand@inspec.com', '0611001115', '2 avenue Gambetta', 'Clichy', '92110'),
(17, 'Dupont', 'Henri', 'henri.dupont@inspec.com', '0611001116', '10 rue du Parc', 'Saint-Maur-des-Fossés', '94100'),
(18, 'Garnier', 'Laura', 'laura.garnier@inspec.com', '0611001117', '22 rue du Bois', 'Santeny', '94440'),
(19, 'Blanc', 'Hugo', 'hugo.blanc@inspec.com', '0611001118', '15 rue Victor Hugo', 'Montigny-le-Bretonneux', '78180'),
(20, 'Leclerc', 'Ana', 'ana.leclerc@inspec.com', '0611001119', '9 rue des Fleurs', 'Puteaux', '92800');

-- --------------------------------------------------------

--
-- Structure de la table `photo`
--

CREATE TABLE `photo` (
  `id` int NOT NULL,
  `url` varchar(200) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `date_creation` date NOT NULL,
  `id_chantier` int NOT NULL,
  `id_inspecteur` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `photo`
--

INSERT INTO `photo` (`id`, `url`, `nom`, `date_creation`, `id_chantier`, `id_inspecteur`) VALUES
(1, 'url/chantier_3/debut.jpg', 'Etat initial plomberie', '2025-07-09', 3, 3),
(2, 'url/chantier_4/fin.jpg', 'Carrelage final', '2025-08-01', 4, 4),
(3, 'url/chantier_5/cuisine_en_cours.jpg', 'Pose cuisine en cours', '2025-07-20', 5, 5),
(4, 'url/chantier_8/apres_demol.jpg', 'Après démolition', '2025-07-25', 8, 8),
(5, 'url/chantier_9/facade_en_cours.jpg', 'Isolation en cours', '2025-08-15', 9, 9),
(6, 'url/chantier_11/fuite_reparee.jpg', 'Fuite réparée', '2025-08-03', 11, 11),
(7, 'url/chantier_12/sdb_finie.jpg', 'Salle de bain terminée', '2025-09-05', 12, 12),
(8, 'url/chantier_14/demolition_mur.jpg', 'Démolition cloison', '2025-08-14', 14, 14),
(9, 'url/chantier_17/elec_cab.jpg', 'Câblage électrique', '2025-08-20', 17, 17),
(10, 'url/chantier_19/toiture_finie.jpg', 'Toiture rénovée', '2025-09-10', 19, 19);

-- --------------------------------------------------------

--
-- Structure de la table `prestation`
--

CREATE TABLE `prestation` (
  `id` int NOT NULL,
  `nom` varchar(100) NOT NULL,
  `prix` decimal(10,2) NOT NULL,
  `id_categorie` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `prestation`
--

INSERT INTO `prestation` (`id`, `nom`, `prix`, `id_categorie`) VALUES
(1, 'Réparation fuite simple', 80.00, 1),
(2, 'Remplacement colonne PVC', 150.00, 1),
(3, 'Remplacement tableau électrique', 1200.00, 2),
(4, 'Installation prise + disjoncteur', 180.00, 2),
(5, 'Peinture chambre 12m2', 250.00, 3),
(6, 'Peinture salon 25m2', 450.00, 3),
(7, 'Pose carrelage 10m2', 600.00, 4),
(8, 'Pose carrelage salle de bain 12m2', 1200.00, 4),
(9, 'Fabrication meuble sur mesure', 900.00, 5),
(10, 'Pose porte intérieure', 350.00, 5),
(11, 'Réparation mur porteur', 2200.00, 6),
(12, 'Extension muret extérieur', 1500.00, 6),
(13, 'Réfection toit partiel', 1200.00, 7),
(14, 'Réfection toiture complète', 3000.00, 7),
(15, 'Installation chaudière gaz', 800.00, 8),
(16, 'Remplacement chaudière', 2200.00, 8),
(17, 'Isolation combles', 600.00, 9),
(18, 'Isolation murs par l\'intérieur', 1200.00, 9),
(19, 'Remplacement vitre simple', 200.00, 10),
(20, 'Double vitrage sur mesure', 500.00, 10),
(21, 'Pose parquet stratifié 15m2', 450.00, 11),
(22, 'Pose parquet massif 20m2', 1200.00, 11),
(23, 'Serrure multipoints pose', 180.00, 12),
(24, 'Remplacement cylindre', 60.00, 12),
(25, 'Nettoyage chantier', 150.00, 13),
(26, 'Décapage et nettoyage façade', 400.00, 18),
(27, 'Démolition cloison 10m2', 800.00, 14),
(28, 'Démolition structurelle', 2200.00, 14),
(29, 'Pose cuisine complète', 1800.00, 15),
(30, 'Pose douche + bac', 950.00, 16),
(31, 'Installation climatisation split', 1200.00, 17),
(32, 'Installation climatisation multi-splits', 5000.00, 17),
(33, 'Ravalement façade 50m2', 1400.00, 18),
(34, 'Réparation étanchéité balcon', 600.00, 19),
(35, 'Aménagement terrasse bois 12m2', 900.00, 20),
(36, 'Création allée gravillonnée', 300.00, 20),
(37, 'Mise en place éclairage basse tension', 120.00, 21),
(38, 'Installation domotique de base', 700.00, 22),
(39, 'Rénovation globale appartement 50m2', 9000.00, 23),
(40, 'Traitement humidité ascendante pièce', 600.00, 24),
(41, 'Installation pompe à chaleur air/eau', 8000.00, 25),
(42, 'Réparation fuite toiture', 250.00, 7),
(43, 'Remplacement chauffe-eau', 450.00, 8),
(44, 'Petite réparation carrelage', 120.00, 4),
(45, 'Peinture extérieure portail', 350.00, 3),
(46, 'Pose plinthes et finitions', 130.00, 11),
(47, 'Remplacement double vitrage', 220.00, 10),
(48, 'Débouchage canalisation', 75.00, 1),
(49, 'Installation ballon eau chaude', 500.00, 8),
(50, 'Pose salle de bain complète', 1100.00, 16);

-- --------------------------------------------------------

--
-- Structure de la table `proprietaire`
--

CREATE TABLE `proprietaire` (
  `id` int NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `adresse` varchar(100) NOT NULL,
  `ville` varchar(50) NOT NULL,
  `code_postal` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `proprietaire`
--

INSERT INTO `proprietaire` (`id`, `nom`, `prenom`, `email`, `telephone`, `adresse`, `ville`, `code_postal`) VALUES
(1, 'Durand', 'Marc', 'marc.durand@example.com', '0612345678', '45 rue de Turenne', 'Paris', '75003'),
(2, 'Petit', 'Sophie', 'sophie.petit@example.com', '0623456789', '32 avenue Kléber', 'Paris', '75116'),
(3, 'Martin', 'Paul', 'paul.martin@example.com', '0634567890', '2 allée des Jardins', 'Créteil', '94000'),
(4, 'Nguyen', 'Linh', 'linh.nguyen@example.com', '0645678901', '10 boulevard Gallieni', 'Boulogne-Billancourt', '92100'),
(5, 'Lefevre', 'Claire', 'claire.lefevre@example.com', '0656789012', '25 rue de la Villette', 'Montreuil', '93100'),
(6, 'Moreau', 'Alexandre', 'alex.moreau@example.com', '0667890123', '18 rue Charles de Gaulle', 'Versailles', '78000'),
(7, 'Rossi', 'Giulia', 'giulia.rossi@example.com', '0678901234', '7 place du 19 Mars 1962', 'Nanterre', '92000'),
(8, 'Khan', 'Samir', 'samir.khan@example.com', '0689012345', '11 avenue du Général Leclerc', 'Colombes', '92700'),
(9, 'Dubois', 'Emma', 'emma.dubois@example.com', '0690123456', '4 rue des Halles', 'Saint-Denis', '93200'),
(10, 'Bernard', 'Thomas', 'thomas.bernard@example.com', '0601122334', '20 rue des Remparts', 'Argenteuil', '95100');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

CREATE TABLE `utilisateur` (
  `id` int NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `login` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL,
  `date_creation` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`id`, `nom`, `prenom`, `login`, `email`, `mot_de_passe`, `role`, `date_creation`) VALUES
(1, 'pechberty', 'julien', 'julien.pechberty', 'julien.PECHBERTY@ormontreuil.fr', '$2a$10$Wx65fpII6X7kmbn15JpOoeWQ3jSsA3Hm9wXZJSNtLADQHLhJRiqme', 'gestionnaire', '2025-11-02'),
(2, 'sika', 'avital', 'avital.sika', 'avital.sika@ortmontreuil.fr', '$2a$10$pprkDX2C00u7Lmci1VCnYebB8NL9Gkh8bFDWs3ex4qnJoJooTRWGe', 'administrateur', '2025-11-02'),
(3, 'assant', 'eden', 'eden.assant', 'eden.assant1@ortmontreuil.fr', '$2a$10$wdLAlD8ddf2osqdAqOi9Y.0J2P/KQDK0N5eOKd7WQq4lSN.35oaGW', 'administrateur', '2025-11-02'),
(4, 'dadoun', 'elsa', 'elsa.dadoun', 'elsa.dadoun1@ortmontreuil.fr', '$2a$10$TTvmq32aXNYCGntaKFpsyuqW31G7KVvWrmh8x3Ei9f55pht3mX/3a', 'administrateur', '2025-11-02'),
(5, 'buffeteau', 'jacques', 'jacques.buffeteau', 'jacques.BUFFETEAU@ortmontreuil.fr', '$2a$10$CcV2i5l7ybOMg0yyGmbAlO.jrCpjWe86ieJy6G1mCo.2PcWPHA3Ju', 'gestionnaire', '2025-11-02'),
(6, 'Morel', 'Isabelle', 'Misabelle', 'isabelle.morel@inspec.com', '$2y$10$pqJ3ln3JB1ddIq/BnRgy5eq./0AI1oMO6GE5wFcdjGbGB3971Wxki', 'inspecteur', '2026-02-03'),
(7, 'Legrand', 'Éric', 'ericLegrand', 'eric.legrand@inspec.com', '$2y$10$hPmMFZSzfdWgghnGyV.rieoEbr5Moq6gKMvBJrjzQk/soxidYXI3.', 'inspecteur', '2026-02-03'),
(8, 'mimoun', 'isaac', 'mimoun.isaac', 'isaacmimoun243@gmail.com', '$2y$10$hs.20Nimm16SaBYnHfLZ5OCvxnDNXJmbWUJuluXQv6mEtl9yAI5pu', 'inspecteur', '2026-02-08');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `bien`
--
ALTER TABLE `bien`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_proprietaire` (`id_proprietaire`);

--
-- Index pour la table `categorie`
--
ALTER TABLE `categorie`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nom` (`nom`);

--
-- Index pour la table `chantier`
--
ALTER TABLE `chantier`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_devis_type` (`id_devis_type`),
  ADD UNIQUE KEY `id_devis_entrepreneur_valide` (`id_devis_entrepreneur_valide`),
  ADD KEY `id_inspecteur` (`id_inspecteur`),
  ADD KEY `id_bien` (`id_bien`),
  ADD KEY `id_entrepreneur` (`id_entrepreneur`);

--
-- Index pour la table `constat_inspecteur`
--
ALTER TABLE `constat_inspecteur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_photo` (`id_photo`),
  ADD UNIQUE KEY `id_document` (`id_document`),
  ADD KEY `id_chantier` (`id_chantier`);

--
-- Index pour la table `devis_entrepreneur`
--
ALTER TABLE `devis_entrepreneur`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_entrepreneur` (`id_entrepreneur`),
  ADD KEY `fk_devis_chantier` (`id_chantier`);

--
-- Index pour la table `devis_entrepreneur_avoir_prestation`
--
ALTER TABLE `devis_entrepreneur_avoir_prestation`
  ADD PRIMARY KEY (`id_devis_entrepreneur`,`id_prestation`),
  ADD KEY `id_prestation` (`id_prestation`);

--
-- Index pour la table `devis_type`
--
ALTER TABLE `devis_type`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `devis_type_avoir_prestation`
--
ALTER TABLE `devis_type_avoir_prestation`
  ADD PRIMARY KEY (`id_devis_type`,`id_prestation`),
  ADD KEY `id_prestation` (`id_prestation`);

--
-- Index pour la table `document`
--
ALTER TABLE `document`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `url` (`url`),
  ADD KEY `id_chantier` (`id_chantier`),
  ADD KEY `id_inspecteur` (`id_inspecteur`);

--
-- Index pour la table `entrepreneur`
--
ALTER TABLE `entrepreneur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nom` (`nom`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `telephone` (`telephone`);

--
-- Index pour la table `entrepreneur_appartenir_categorie`
--
ALTER TABLE `entrepreneur_appartenir_categorie`
  ADD PRIMARY KEY (`id_entrepreneur`,`id_categorie`),
  ADD KEY `id_categorie` (`id_categorie`);

--
-- Index pour la table `envoi_chantier_entrepreneur`
--
ALTER TABLE `envoi_chantier_entrepreneur`
  ADD PRIMARY KEY (`id_chantier`,`id_entrepreneur`),
  ADD KEY `id_entrepreneur` (`id_entrepreneur`);

--
-- Index pour la table `inspecteur`
--
ALTER TABLE `inspecteur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `telephone` (`telephone`);

--
-- Index pour la table `photo`
--
ALTER TABLE `photo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `url` (`url`),
  ADD KEY `id_chantier` (`id_chantier`),
  ADD KEY `id_inspecteur` (`id_inspecteur`);

--
-- Index pour la table `prestation`
--
ALTER TABLE `prestation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nom` (`nom`),
  ADD KEY `id_categorie` (`id_categorie`);

--
-- Index pour la table `proprietaire`
--
ALTER TABLE `proprietaire`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `telephone` (`telephone`);

--
-- Index pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `login` (`login`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `bien`
--
ALTER TABLE `bien`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT pour la table `categorie`
--
ALTER TABLE `categorie`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `chantier`
--
ALTER TABLE `chantier`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT pour la table `constat_inspecteur`
--
ALTER TABLE `constat_inspecteur`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `devis_entrepreneur`
--
ALTER TABLE `devis_entrepreneur`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT pour la table `devis_type`
--
ALTER TABLE `devis_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT pour la table `document`
--
ALTER TABLE `document`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `entrepreneur`
--
ALTER TABLE `entrepreneur`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT pour la table `inspecteur`
--
ALTER TABLE `inspecteur`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT pour la table `photo`
--
ALTER TABLE `photo`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `prestation`
--
ALTER TABLE `prestation`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT pour la table `proprietaire`
--
ALTER TABLE `proprietaire`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `bien`
--
ALTER TABLE `bien`
  ADD CONSTRAINT `bien_ibfk_1` FOREIGN KEY (`id_proprietaire`) REFERENCES `proprietaire` (`id`);

--
-- Contraintes pour la table `chantier`
--
ALTER TABLE `chantier`
  ADD CONSTRAINT `chantier_ibfk_1` FOREIGN KEY (`id_inspecteur`) REFERENCES `inspecteur` (`id`),
  ADD CONSTRAINT `chantier_ibfk_2` FOREIGN KEY (`id_devis_type`) REFERENCES `devis_type` (`id`),
  ADD CONSTRAINT `chantier_ibfk_3` FOREIGN KEY (`id_bien`) REFERENCES `bien` (`id`),
  ADD CONSTRAINT `chantier_ibfk_4` FOREIGN KEY (`id_entrepreneur`) REFERENCES `entrepreneur` (`id`),
  ADD CONSTRAINT `fk_chantier_devis_valide` FOREIGN KEY (`id_devis_entrepreneur_valide`) REFERENCES `devis_entrepreneur` (`id`);

--
-- Contraintes pour la table `constat_inspecteur`
--
ALTER TABLE `constat_inspecteur`
  ADD CONSTRAINT `constat_inspecteur_ibfk_1` FOREIGN KEY (`id_document`) REFERENCES `document` (`id`),
  ADD CONSTRAINT `constat_inspecteur_ibfk_2` FOREIGN KEY (`id_chantier`) REFERENCES `chantier` (`id`),
  ADD CONSTRAINT `constat_inspecteur_ibfk_3` FOREIGN KEY (`id_photo`) REFERENCES `photo` (`id`);

--
-- Contraintes pour la table `devis_entrepreneur`
--
ALTER TABLE `devis_entrepreneur`
  ADD CONSTRAINT `devis_entrepreneur_ibfk_1` FOREIGN KEY (`id_entrepreneur`) REFERENCES `entrepreneur` (`id`),
  ADD CONSTRAINT `fk_devis_chantier` FOREIGN KEY (`id_chantier`) REFERENCES `chantier` (`id`);

--
-- Contraintes pour la table `devis_entrepreneur_avoir_prestation`
--
ALTER TABLE `devis_entrepreneur_avoir_prestation`
  ADD CONSTRAINT `devis_entrepreneur_avoir_prestation_ibfk_1` FOREIGN KEY (`id_devis_entrepreneur`) REFERENCES `devis_entrepreneur` (`id`),
  ADD CONSTRAINT `devis_entrepreneur_avoir_prestation_ibfk_2` FOREIGN KEY (`id_prestation`) REFERENCES `prestation` (`id`);

--
-- Contraintes pour la table `devis_type_avoir_prestation`
--
ALTER TABLE `devis_type_avoir_prestation`
  ADD CONSTRAINT `devis_type_avoir_prestation_ibfk_1` FOREIGN KEY (`id_devis_type`) REFERENCES `devis_type` (`id`),
  ADD CONSTRAINT `devis_type_avoir_prestation_ibfk_2` FOREIGN KEY (`id_prestation`) REFERENCES `prestation` (`id`);

--
-- Contraintes pour la table `document`
--
ALTER TABLE `document`
  ADD CONSTRAINT `document_ibfk_1` FOREIGN KEY (`id_chantier`) REFERENCES `chantier` (`id`),
  ADD CONSTRAINT `document_ibfk_2` FOREIGN KEY (`id_inspecteur`) REFERENCES `inspecteur` (`id`);

--
-- Contraintes pour la table `entrepreneur_appartenir_categorie`
--
ALTER TABLE `entrepreneur_appartenir_categorie`
  ADD CONSTRAINT `entrepreneur_appartenir_categorie_ibfk_1` FOREIGN KEY (`id_entrepreneur`) REFERENCES `entrepreneur` (`id`),
  ADD CONSTRAINT `entrepreneur_appartenir_categorie_ibfk_2` FOREIGN KEY (`id_categorie`) REFERENCES `categorie` (`id`);

--
-- Contraintes pour la table `envoi_chantier_entrepreneur`
--
ALTER TABLE `envoi_chantier_entrepreneur`
  ADD CONSTRAINT `envoi_chantier_entrepreneur_ibfk_1` FOREIGN KEY (`id_chantier`) REFERENCES `chantier` (`id`),
  ADD CONSTRAINT `envoi_chantier_entrepreneur_ibfk_2` FOREIGN KEY (`id_entrepreneur`) REFERENCES `entrepreneur` (`id`);

--
-- Contraintes pour la table `photo`
--
ALTER TABLE `photo`
  ADD CONSTRAINT `photo_ibfk_1` FOREIGN KEY (`id_chantier`) REFERENCES `chantier` (`id`),
  ADD CONSTRAINT `photo_ibfk_2` FOREIGN KEY (`id_inspecteur`) REFERENCES `inspecteur` (`id`);

--
-- Contraintes pour la table `prestation`
--
ALTER TABLE `prestation`
  ADD CONSTRAINT `prestation_ibfk_1` FOREIGN KEY (`id_categorie`) REFERENCES `categorie` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
