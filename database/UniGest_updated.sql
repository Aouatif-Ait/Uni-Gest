-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: UniGest
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.5

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `Administrateur`
--

DROP TABLE IF EXISTS `Administrateur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Administrateur` (
  `IDADMIN` int NOT NULL AUTO_INCREMENT,
  `IDUSER` int NOT NULL,
  PRIMARY KEY (`IDADMIN`),
  UNIQUE KEY `IDUSER` (`IDUSER`),
  CONSTRAINT `Administrateur_ibfk_1` FOREIGN KEY (`IDUSER`) REFERENCES `Utilisateur` (`IDUSER`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Administrateur`
--

LOCK TABLES `Administrateur` WRITE;
/*!40000 ALTER TABLE `Administrateur` DISABLE KEYS */;
INSERT INTO `Administrateur` VALUES (1,1),(2,2),(3,3);
/*!40000 ALTER TABLE `Administrateur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Affectation`
--

DROP TABLE IF EXISTS `Affectation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Affectation` (
  `IDENSG` int NOT NULL,
  `IDMODULE` int NOT NULL,
  `IDANNEE` int NOT NULL,
  PRIMARY KEY (`IDENSG`,`IDMODULE`,`IDANNEE`),
  KEY `IDMODULE` (`IDMODULE`),
  KEY `IDANNEE` (`IDANNEE`),
  CONSTRAINT `Affectation_ibfk_1` FOREIGN KEY (`IDENSG`) REFERENCES `Enseignant` (`IDENSG`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Affectation_ibfk_2` FOREIGN KEY (`IDMODULE`) REFERENCES `Module` (`IDMODULE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Affectation_ibfk_3` FOREIGN KEY (`IDANNEE`) REFERENCES `Anneeuniv` (`IDANNEE`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Affectation`
--

LOCK TABLES `Affectation` WRITE;
/*!40000 ALTER TABLE `Affectation` DISABLE KEYS */;
INSERT INTO `Affectation` VALUES (1,1,1),(1,1,2),(2,2,1),(2,2,2),(3,3,1),(3,3,2),(4,4,1),(4,4,2),(5,5,1),(5,5,2),(6,6,1),(6,6,2),(7,7,1),(7,7,2),(8,8,1),(8,8,2),(9,9,1),(9,9,2),(10,10,1),(10,10,2),(1,11,1),(1,11,2),(2,12,1),(2,12,2),(3,13,1),(3,13,2),(4,14,1),(4,14,2),(5,15,1),(5,15,2),(11,16,1),(11,16,2),(12,17,1),(12,17,2),(13,18,1),(13,18,2),(14,19,1),(14,19,2),(15,20,1),(15,20,2),(16,21,1),(16,21,2),(17,22,1),(17,22,2),(18,23,1),(18,23,2),(19,24,1),(19,24,2),(20,25,1),(20,25,2),(11,26,1),(11,26,2),(12,27,1),(12,27,2),(13,28,1),(13,28,2),(14,29,1),(14,29,2),(15,30,1),(15,30,2);
/*!40000 ALTER TABLE `Affectation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Anneeuniv`
--

DROP TABLE IF EXISTS `Anneeuniv`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Anneeuniv` (
  `IDANNEE` int NOT NULL AUTO_INCREMENT,
  `libelle` char(9) NOT NULL,
  `date_debut` date NOT NULL,
  `date_fin` date NOT NULL,
  PRIMARY KEY (`IDANNEE`),
  UNIQUE KEY `libelle` (`libelle`),
  CONSTRAINT `Anneeuniv_chk_1` CHECK ((regexp_like(`libelle`,_utf8mb4'^[0-9]{4}/[0-9]{4}$') and (cast(substr(`libelle`,6,4) as unsigned) = (cast(substr(`libelle`,1,4) as unsigned) + 1)))),
  CONSTRAINT `Anneeuniv_chk_2` CHECK ((`date_fin` > `date_debut`))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Anneeuniv`
--

LOCK TABLES `Anneeuniv` WRITE;
/*!40000 ALTER TABLE `Anneeuniv` DISABLE KEYS */;
INSERT INTO `Anneeuniv` VALUES (1,'2025/2026','2025-09-15','2026-07-15'),(2,'2026/2027','2026-09-15','2027-07-15');
/*!40000 ALTER TABLE `Anneeuniv` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Annonce`
--

DROP TABLE IF EXISTS `Annonce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Annonce` (
  `IDANNONCE` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(200) NOT NULL,
  `contenu` text NOT NULL,
  `date_pub` date DEFAULT (curdate()),
  `IDADMIN` int NOT NULL,
  PRIMARY KEY (`IDANNONCE`),
  KEY `IDADMIN` (`IDADMIN`),
  CONSTRAINT `Annonce_ibfk_1` FOREIGN KEY (`IDADMIN`) REFERENCES `Administrateur` (`IDADMIN`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Annonce`
--

LOCK TABLES `Annonce` WRITE;
/*!40000 ALTER TABLE `Annonce` DISABLE KEYS */;
INSERT INTO `Annonce` VALUES (1,'Rentree universitaire 2026/2027','La rentree est fixee au 15 septembre 2026. Consultez vos emplois du temps sur la plateforme.','2026-11-02',1),(2,'Calendrier des examens - session de janvier','Les examens des semestres impairs auront lieu du 11 au 29 janvier 2027. Les convocations sont disponibles en ligne.','2026-11-02',2),(3,'Depot des candidatures aux sujets de PFE','Les etudiants peuvent candidater a trois sujets de PFE proposes par des encadrants differents.','2026-11-02',3);
/*!40000 ALTER TABLE `Annonce` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Candidature`
--

DROP TABLE IF EXISTS `Candidature`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Candidature` (
  `IDSUJET` int NOT NULL,
  `IDETUD` int NOT NULL,
  `statut` char(15) NOT NULL DEFAULT 'en attente',
  `date_cond` date DEFAULT (curdate()),
  PRIMARY KEY (`IDSUJET`,`IDETUD`),
  KEY `IDETUD` (`IDETUD`),
  CONSTRAINT `Candidature_ibfk_1` FOREIGN KEY (`IDSUJET`) REFERENCES `Sujetpfe` (`IDSUJET`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Candidature_ibfk_2` FOREIGN KEY (`IDETUD`) REFERENCES `Etudiant` (`IDETUD`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Candidature_chk_1` CHECK ((`statut` in (_utf8mb4'en attente',_utf8mb4'acceptee',_utf8mb4'refusee')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Candidature`
--

LOCK TABLES `Candidature` WRITE;
/*!40000 ALTER TABLE `Candidature` DISABLE KEYS */;
INSERT INTO `Candidature` VALUES (1,3,'acceptee','2026-02-01'),(1,4,'acceptee','2026-02-01'),(1,5,'acceptee','2026-02-01'),(1,66,'refusee','2026-02-01'),(1,67,'refusee','2026-02-01'),(1,78,'refusee','2026-02-01'),(1,80,'refusee','2026-02-01'),(1,83,'refusee','2026-02-01'),(2,6,'acceptee','2026-02-01'),(2,7,'acceptee','2026-02-01'),(2,8,'acceptee','2026-02-01'),(3,1,'en attente','2026-02-02'),(3,2,'en attente','2026-02-02'),(3,18,'en attente','2026-02-02'),(3,33,'en attente','2026-02-02'),(3,34,'en attente','2026-02-02'),(3,49,'en attente','2026-02-02'),(3,63,'en attente','2026-02-02'),(3,77,'en attente','2026-02-02'),(3,93,'en attente','2026-02-02'),(3,96,'en attente','2026-02-02'),(3,97,'en attente','2026-02-02'),(3,98,'en attente','2026-02-02'),(4,3,'refusee','2026-02-01'),(4,4,'refusee','2026-02-01'),(4,6,'refusee','2026-02-01'),(4,19,'acceptee','2026-02-01'),(4,20,'acceptee','2026-02-01'),(4,21,'acceptee','2026-02-01'),(4,67,'refusee','2026-02-01'),(4,78,'refusee','2026-02-01'),(5,22,'acceptee','2026-02-01'),(5,23,'acceptee','2026-02-01'),(5,24,'acceptee','2026-02-01'),(6,1,'en attente','2026-02-02'),(6,2,'en attente','2026-02-02'),(6,18,'en attente','2026-02-02'),(6,33,'en attente','2026-02-02'),(6,34,'en attente','2026-02-02'),(6,49,'en attente','2026-02-02'),(6,77,'en attente','2026-02-02'),(6,91,'en attente','2026-02-02'),(6,92,'en attente','2026-02-02'),(6,93,'en attente','2026-02-02'),(6,97,'en attente','2026-02-02'),(6,98,'en attente','2026-02-02'),(7,4,'refusee','2026-02-01'),(7,6,'refusee','2026-02-01'),(7,22,'refusee','2026-02-01'),(7,24,'refusee','2026-02-01'),(7,35,'acceptee','2026-02-01'),(7,36,'acceptee','2026-02-01'),(7,37,'acceptee','2026-02-01'),(8,38,'acceptee','2026-02-01'),(8,39,'acceptee','2026-02-01'),(8,40,'acceptee','2026-02-01'),(9,2,'en attente','2026-02-02'),(9,17,'en attente','2026-02-02'),(9,18,'en attente','2026-02-02'),(9,33,'en attente','2026-02-02'),(9,34,'en attente','2026-02-02'),(9,49,'en attente','2026-02-02'),(9,91,'en attente','2026-02-02'),(9,93,'en attente','2026-02-02'),(9,97,'en attente','2026-02-02'),(9,98,'en attente','2026-02-02'),(10,22,'refusee','2026-02-01'),(10,35,'refusee','2026-02-01'),(10,36,'refusee','2026-02-01'),(10,37,'refusee','2026-02-01'),(10,38,'refusee','2026-02-01'),(10,39,'refusee','2026-02-01'),(10,40,'refusee','2026-02-01'),(10,50,'acceptee','2026-02-01'),(10,51,'acceptee','2026-02-01'),(10,52,'acceptee','2026-02-01'),(11,53,'acceptee','2026-02-01'),(11,54,'acceptee','2026-02-01'),(11,55,'acceptee','2026-02-01'),(12,64,'acceptee','2026-02-01'),(12,65,'acceptee','2026-02-01'),(12,66,'acceptee','2026-02-01'),(13,37,'refusee','2026-02-01'),(13,51,'refusee','2026-02-01'),(13,53,'refusee','2026-02-01'),(13,54,'refusee','2026-02-01'),(13,64,'refusee','2026-02-01'),(13,65,'refusee','2026-02-01'),(13,66,'refusee','2026-02-01'),(13,67,'acceptee','2026-02-01'),(13,68,'acceptee','2026-02-01'),(13,69,'acceptee','2026-02-01'),(14,78,'acceptee','2026-02-01'),(14,79,'acceptee','2026-02-01'),(14,80,'acceptee','2026-02-01'),(15,81,'acceptee','2026-02-01'),(15,82,'acceptee','2026-02-01'),(15,83,'acceptee','2026-02-01'),(16,11,'acceptee','2026-10-05'),(16,12,'acceptee','2026-10-05'),(16,13,'acceptee','2026-10-05'),(16,57,'refusee','2026-10-05'),(16,59,'refusee','2026-10-05'),(16,61,'refusee','2026-10-05'),(16,72,'refusee','2026-10-05'),(16,74,'refusee','2026-10-05'),(16,75,'refusee','2026-10-05'),(16,86,'refusee','2026-10-05'),(16,87,'refusee','2026-10-05'),(16,88,'refusee','2026-10-05'),(17,14,'acceptee','2026-10-05'),(17,15,'acceptee','2026-10-05'),(17,16,'acceptee','2026-10-05'),(18,10,'en attente','2026-10-06'),(18,25,'en attente','2026-10-06'),(18,26,'en attente','2026-10-06'),(18,41,'en attente','2026-10-06'),(18,42,'en attente','2026-10-06'),(18,56,'en attente','2026-10-06'),(18,70,'en attente','2026-10-06'),(18,94,'en attente','2026-10-06'),(18,95,'en attente','2026-10-06'),(18,99,'en attente','2026-10-06'),(19,12,'refusee','2026-10-05'),(19,13,'refusee','2026-10-05'),(19,15,'refusee','2026-10-05'),(19,27,'acceptee','2026-10-05'),(19,28,'acceptee','2026-10-05'),(19,29,'acceptee','2026-10-05'),(19,74,'refusee','2026-10-05'),(20,30,'acceptee','2026-10-05'),(20,31,'acceptee','2026-10-05'),(20,32,'acceptee','2026-10-05'),(21,9,'en attente','2026-10-06'),(21,26,'en attente','2026-10-06'),(21,42,'en attente','2026-10-06'),(21,56,'en attente','2026-10-06'),(21,70,'en attente','2026-10-06'),(21,94,'en attente','2026-10-06'),(21,100,'en attente','2026-10-06'),(22,12,'refusee','2026-10-05'),(22,15,'refusee','2026-10-05'),(22,27,'refusee','2026-10-05'),(22,28,'refusee','2026-10-05'),(22,29,'refusee','2026-10-05'),(22,31,'refusee','2026-10-05'),(22,43,'acceptee','2026-10-05'),(22,44,'acceptee','2026-10-05'),(22,45,'acceptee','2026-10-05'),(23,46,'acceptee','2026-10-05'),(23,47,'acceptee','2026-10-05'),(23,48,'acceptee','2026-10-05'),(24,10,'en attente','2026-10-06'),(24,25,'en attente','2026-10-06'),(24,26,'en attente','2026-10-06'),(24,42,'en attente','2026-10-06'),(24,56,'en attente','2026-10-06'),(24,70,'en attente','2026-10-06'),(24,84,'en attente','2026-10-06'),(24,94,'en attente','2026-10-06'),(24,100,'en attente','2026-10-06'),(25,27,'refusee','2026-10-05'),(25,28,'refusee','2026-10-05'),(25,29,'refusee','2026-10-05'),(25,43,'refusee','2026-10-05'),(25,44,'refusee','2026-10-05'),(25,45,'refusee','2026-10-05'),(25,46,'refusee','2026-10-05'),(25,47,'refusee','2026-10-05'),(25,48,'refusee','2026-10-05'),(25,57,'acceptee','2026-10-05'),(25,58,'acceptee','2026-10-05'),(25,59,'acceptee','2026-10-05'),(26,60,'acceptee','2026-10-05'),(26,61,'acceptee','2026-10-05'),(26,62,'acceptee','2026-10-05'),(27,71,'acceptee','2026-10-05'),(27,72,'acceptee','2026-10-05'),(27,73,'acceptee','2026-10-05'),(28,43,'refusee','2026-10-05'),(28,46,'refusee','2026-10-05'),(28,57,'refusee','2026-10-05'),(28,58,'refusee','2026-10-05'),(28,59,'refusee','2026-10-05'),(28,60,'refusee','2026-10-05'),(28,61,'refusee','2026-10-05'),(28,62,'refusee','2026-10-05'),(28,71,'refusee','2026-10-05'),(28,72,'refusee','2026-10-05'),(28,73,'refusee','2026-10-05'),(28,74,'acceptee','2026-10-05'),(28,75,'acceptee','2026-10-05'),(28,76,'acceptee','2026-10-05'),(29,85,'acceptee','2026-10-05'),(29,86,'acceptee','2026-10-05'),(29,87,'acceptee','2026-10-05'),(30,88,'acceptee','2026-10-05'),(30,89,'acceptee','2026-10-05'),(30,90,'acceptee','2026-10-05');
/*!40000 ALTER TABLE `Candidature` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Convocation`
--

DROP TABLE IF EXISTS `Convocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Convocation` (
  `IDETUD` int NOT NULL,
  `IDEXAMEN` int NOT NULL,
  `IDSALLE` int NOT NULL,
  `numero_place` int NOT NULL,
  `date_emission` date DEFAULT (curdate()),
  PRIMARY KEY (`IDETUD`,`IDEXAMEN`),
  UNIQUE KEY `IDEXAMEN` (`IDEXAMEN`,`IDSALLE`,`numero_place`),
  KEY `IDSALLE` (`IDSALLE`),
  CONSTRAINT `Convocation_ibfk_1` FOREIGN KEY (`IDETUD`) REFERENCES `Etudiant` (`IDETUD`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Convocation_ibfk_2` FOREIGN KEY (`IDEXAMEN`) REFERENCES `Examen` (`IDEXAMEN`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Convocation_ibfk_3` FOREIGN KEY (`IDSALLE`) REFERENCES `Salle` (`IDSALLE`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Convocation`
--

LOCK TABLES `Convocation` WRITE;
/*!40000 ALTER TABLE `Convocation` DISABLE KEYS */;
INSERT INTO `Convocation` VALUES (9,1,1,1,'2026-11-02'),(9,2,1,1,'2026-11-02'),(9,3,2,1,'2026-11-02'),(9,4,3,1,'2026-11-02'),(9,5,2,1,'2026-11-02'),(10,1,1,2,'2026-11-02'),(10,2,1,2,'2026-11-02'),(10,3,2,2,'2026-11-02'),(10,4,3,2,'2026-11-02'),(10,5,2,2,'2026-11-02'),(11,1,1,3,'2026-11-02'),(11,2,1,3,'2026-11-02'),(11,3,2,3,'2026-11-02'),(11,4,3,3,'2026-11-02'),(11,5,2,3,'2026-11-02'),(12,1,1,4,'2026-11-02'),(12,2,1,4,'2026-11-02'),(12,3,2,4,'2026-11-02'),(12,4,3,4,'2026-11-02'),(12,5,2,4,'2026-11-02'),(13,1,1,5,'2026-11-02'),(13,2,1,5,'2026-11-02'),(13,3,2,5,'2026-11-02'),(13,4,3,5,'2026-11-02'),(13,5,2,5,'2026-11-02'),(14,1,1,6,'2026-11-02'),(14,2,1,6,'2026-11-02'),(14,3,2,6,'2026-11-02'),(14,4,3,6,'2026-11-02'),(14,5,2,6,'2026-11-02'),(15,1,1,7,'2026-11-02'),(15,2,1,7,'2026-11-02'),(15,3,2,7,'2026-11-02'),(15,4,3,7,'2026-11-02'),(15,5,2,7,'2026-11-02'),(16,1,1,8,'2026-11-02'),(16,2,1,8,'2026-11-02'),(16,3,2,8,'2026-11-02'),(16,4,3,8,'2026-11-02'),(16,5,2,8,'2026-11-02'),(25,6,1,1,'2026-11-02'),(25,7,3,1,'2026-11-02'),(25,8,2,1,'2026-11-02'),(25,9,3,1,'2026-11-02'),(25,10,1,1,'2026-11-02'),(26,6,1,2,'2026-11-02'),(26,7,3,2,'2026-11-02'),(26,8,2,2,'2026-11-02'),(26,9,3,2,'2026-11-02'),(26,10,1,2,'2026-11-02'),(27,6,1,3,'2026-11-02'),(27,7,3,3,'2026-11-02'),(27,8,2,3,'2026-11-02'),(27,9,3,3,'2026-11-02'),(27,10,1,3,'2026-11-02'),(28,6,1,4,'2026-11-02'),(28,7,3,4,'2026-11-02'),(28,8,2,4,'2026-11-02'),(28,9,3,4,'2026-11-02'),(28,10,1,4,'2026-11-02'),(29,6,1,5,'2026-11-02'),(29,7,3,5,'2026-11-02'),(29,8,2,5,'2026-11-02'),(29,9,3,5,'2026-11-02'),(29,10,1,5,'2026-11-02'),(30,6,1,6,'2026-11-02'),(30,7,3,6,'2026-11-02'),(30,8,2,6,'2026-11-02'),(30,9,3,6,'2026-11-02'),(30,10,1,6,'2026-11-02'),(31,6,1,7,'2026-11-02'),(31,7,3,7,'2026-11-02'),(31,8,2,7,'2026-11-02'),(31,9,3,7,'2026-11-02'),(31,10,1,7,'2026-11-02'),(32,6,1,8,'2026-11-02'),(32,7,3,8,'2026-11-02'),(32,8,2,8,'2026-11-02'),(32,9,3,8,'2026-11-02'),(32,10,1,8,'2026-11-02'),(41,11,1,1,'2026-11-02'),(41,12,2,1,'2026-11-02'),(41,13,2,1,'2026-11-02'),(41,14,3,1,'2026-11-02'),(41,15,3,1,'2026-11-02'),(42,11,1,2,'2026-11-02'),(42,12,2,2,'2026-11-02'),(42,13,2,2,'2026-11-02'),(42,14,3,2,'2026-11-02'),(42,15,3,2,'2026-11-02'),(43,11,1,3,'2026-11-02'),(43,12,2,3,'2026-11-02'),(43,13,2,3,'2026-11-02'),(43,14,3,3,'2026-11-02'),(43,15,3,3,'2026-11-02'),(44,11,1,4,'2026-11-02'),(44,12,2,4,'2026-11-02'),(44,13,2,4,'2026-11-02'),(44,14,3,4,'2026-11-02'),(44,15,3,4,'2026-11-02'),(45,11,1,5,'2026-11-02'),(45,12,2,5,'2026-11-02'),(45,13,2,5,'2026-11-02'),(45,14,3,5,'2026-11-02'),(45,15,3,5,'2026-11-02'),(46,11,1,6,'2026-11-02'),(46,12,2,6,'2026-11-02'),(46,13,2,6,'2026-11-02'),(46,14,3,6,'2026-11-02'),(46,15,3,6,'2026-11-02'),(47,11,1,7,'2026-11-02'),(47,12,2,7,'2026-11-02'),(47,13,2,7,'2026-11-02'),(47,14,3,7,'2026-11-02'),(47,15,3,7,'2026-11-02'),(48,11,1,8,'2026-11-02'),(48,12,2,8,'2026-11-02'),(48,13,2,8,'2026-11-02'),(48,14,3,8,'2026-11-02'),(48,15,3,8,'2026-11-02'),(56,16,13,1,'2026-11-02'),(56,17,8,1,'2026-11-02'),(56,18,4,1,'2026-11-02'),(56,19,5,1,'2026-11-02'),(56,20,9,1,'2026-11-02'),(57,16,13,2,'2026-11-02'),(57,17,8,2,'2026-11-02'),(57,18,4,2,'2026-11-02'),(57,19,5,2,'2026-11-02'),(57,20,9,2,'2026-11-02'),(58,16,13,3,'2026-11-02'),(58,17,8,3,'2026-11-02'),(58,18,4,3,'2026-11-02'),(58,19,5,3,'2026-11-02'),(58,20,9,3,'2026-11-02'),(59,16,13,4,'2026-11-02'),(59,17,8,4,'2026-11-02'),(59,18,4,4,'2026-11-02'),(59,19,5,4,'2026-11-02'),(59,20,9,4,'2026-11-02'),(60,16,13,5,'2026-11-02'),(60,17,8,5,'2026-11-02'),(60,18,4,5,'2026-11-02'),(60,19,5,5,'2026-11-02'),(60,20,9,5,'2026-11-02'),(61,16,13,6,'2026-11-02'),(61,17,8,6,'2026-11-02'),(61,18,4,6,'2026-11-02'),(61,19,5,6,'2026-11-02'),(61,20,9,6,'2026-11-02'),(62,16,13,7,'2026-11-02'),(62,17,8,7,'2026-11-02'),(62,18,4,7,'2026-11-02'),(62,19,5,7,'2026-11-02'),(62,20,9,7,'2026-11-02'),(70,21,6,1,'2026-11-02'),(70,22,10,1,'2026-11-02'),(70,23,7,1,'2026-11-02'),(70,24,8,1,'2026-11-02'),(70,25,11,1,'2026-11-02'),(71,21,6,2,'2026-11-02'),(71,22,10,2,'2026-11-02'),(71,23,7,2,'2026-11-02'),(71,24,8,2,'2026-11-02'),(71,25,11,2,'2026-11-02'),(72,21,6,3,'2026-11-02'),(72,22,10,3,'2026-11-02'),(72,23,7,3,'2026-11-02'),(72,24,8,3,'2026-11-02'),(72,25,11,3,'2026-11-02'),(73,21,6,4,'2026-11-02'),(73,22,10,4,'2026-11-02'),(73,23,7,4,'2026-11-02'),(73,24,8,4,'2026-11-02'),(73,25,11,4,'2026-11-02'),(74,21,6,5,'2026-11-02'),(74,22,10,5,'2026-11-02'),(74,23,7,5,'2026-11-02'),(74,24,8,5,'2026-11-02'),(74,25,11,5,'2026-11-02'),(75,21,6,6,'2026-11-02'),(75,22,10,6,'2026-11-02'),(75,23,7,6,'2026-11-02'),(75,24,8,6,'2026-11-02'),(75,25,11,6,'2026-11-02'),(76,21,6,7,'2026-11-02'),(76,22,10,7,'2026-11-02'),(76,23,7,7,'2026-11-02'),(76,24,8,7,'2026-11-02'),(76,25,11,7,'2026-11-02'),(84,26,9,1,'2026-11-02'),(84,27,12,1,'2026-11-02'),(84,28,10,1,'2026-11-02'),(84,29,11,1,'2026-11-02'),(84,30,13,1,'2026-11-02'),(85,26,9,2,'2026-11-02'),(85,27,12,2,'2026-11-02'),(85,28,10,2,'2026-11-02'),(85,29,11,2,'2026-11-02'),(85,30,13,2,'2026-11-02'),(86,26,9,3,'2026-11-02'),(86,27,12,3,'2026-11-02'),(86,28,10,3,'2026-11-02'),(86,29,11,3,'2026-11-02'),(86,30,13,3,'2026-11-02'),(87,26,9,4,'2026-11-02'),(87,27,12,4,'2026-11-02'),(87,28,10,4,'2026-11-02'),(87,29,11,4,'2026-11-02'),(87,30,13,4,'2026-11-02'),(88,26,9,5,'2026-11-02'),(88,27,12,5,'2026-11-02'),(88,28,10,5,'2026-11-02'),(88,29,11,5,'2026-11-02'),(88,30,13,5,'2026-11-02'),(89,26,9,6,'2026-11-02'),(89,27,12,6,'2026-11-02'),(89,28,10,6,'2026-11-02'),(89,29,11,6,'2026-11-02'),(89,30,13,6,'2026-11-02'),(90,26,9,7,'2026-11-02'),(90,27,12,7,'2026-11-02'),(90,28,10,7,'2026-11-02'),(90,29,11,7,'2026-11-02'),(90,30,13,7,'2026-11-02');
/*!40000 ALTER TABLE `Convocation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cours`
--

DROP TABLE IF EXISTS `Cours`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cours` (
  `IDCOURS` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(200) NOT NULL,
  `type_cours` char(10) NOT NULL,
  `chemin_fichier` varchar(255) NOT NULL,
  `date_pub` date DEFAULT (curdate()),
  `IDMODULE` int NOT NULL,
  `IDENSG` int NOT NULL,
  PRIMARY KEY (`IDCOURS`),
  UNIQUE KEY `chemin_fichier` (`chemin_fichier`),
  KEY `IDMODULE` (`IDMODULE`),
  KEY `IDENSG` (`IDENSG`),
  CONSTRAINT `Cours_ibfk_1` FOREIGN KEY (`IDMODULE`) REFERENCES `Module` (`IDMODULE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Cours_ibfk_2` FOREIGN KEY (`IDENSG`) REFERENCES `Enseignant` (`IDENSG`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Cours_chk_1` CHECK ((`type_cours` in (_utf8mb4'cours',_utf8mb4'TD',_utf8mb4'TP')))
) ENGINE=InnoDB AUTO_INCREMENT=211 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cours`
--

LOCK TABLES `Cours` WRITE;
/*!40000 ALTER TABLE `Cours` DISABLE KEYS */;
INSERT INTO `Cours` VALUES (1,'cours 1 - Algorithmique et Programmation','cours','uploads/LIN101/cours1.pdf','2026-11-02',1,1),(2,'cours 2 - Algorithmique et Programmation','cours','uploads/LIN101/cours2.pdf','2026-11-02',1,1),(3,'cours 3 - Algorithmique et Programmation','cours','uploads/LIN101/cours3.pdf','2026-11-02',1,1),(4,'TD 1 - Algorithmique et Programmation','TD','uploads/LIN101/td1.pdf','2026-11-02',1,1),(5,'TD 2 - Algorithmique et Programmation','TD','uploads/LIN101/td2.pdf','2026-11-02',1,1),(6,'TD 3 - Algorithmique et Programmation','TD','uploads/LIN101/td3.pdf','2026-11-02',1,1),(7,'TP 1 - Algorithmique et Programmation','TP','uploads/LIN101/tp1.pdf','2026-11-02',1,1),(8,'cours 1 - Architecture des Ordinateurs','cours','uploads/LIN202/cours1.pdf','2026-11-02',2,2),(9,'cours 2 - Architecture des Ordinateurs','cours','uploads/LIN202/cours2.pdf','2026-11-02',2,2),(10,'cours 3 - Architecture des Ordinateurs','cours','uploads/LIN202/cours3.pdf','2026-11-02',2,2),(11,'TD 1 - Architecture des Ordinateurs','TD','uploads/LIN202/td1.pdf','2026-11-02',2,2),(12,'TD 2 - Architecture des Ordinateurs','TD','uploads/LIN202/td2.pdf','2026-11-02',2,2),(13,'TD 3 - Architecture des Ordinateurs','TD','uploads/LIN202/td3.pdf','2026-11-02',2,2),(14,'TP 1 - Architecture des Ordinateurs','TP','uploads/LIN202/tp1.pdf','2026-11-02',2,2),(15,'cours 1 - Systemes d\'Exploitation','cours','uploads/LIN303/cours1.pdf','2026-11-02',3,3),(16,'cours 2 - Systemes d\'Exploitation','cours','uploads/LIN303/cours2.pdf','2026-11-02',3,3),(17,'cours 3 - Systemes d\'Exploitation','cours','uploads/LIN303/cours3.pdf','2026-11-02',3,3),(18,'TD 1 - Systemes d\'Exploitation','TD','uploads/LIN303/td1.pdf','2026-11-02',3,3),(19,'TD 2 - Systemes d\'Exploitation','TD','uploads/LIN303/td2.pdf','2026-11-02',3,3),(20,'TD 3 - Systemes d\'Exploitation','TD','uploads/LIN303/td3.pdf','2026-11-02',3,3),(21,'TP 1 - Systemes d\'Exploitation','TP','uploads/LIN303/tp1.pdf','2026-11-02',3,3),(22,'cours 1 - Bases de Donnees','cours','uploads/LIN504/cours1.pdf','2026-11-02',4,4),(23,'cours 2 - Bases de Donnees','cours','uploads/LIN504/cours2.pdf','2026-11-02',4,4),(24,'cours 3 - Bases de Donnees','cours','uploads/LIN504/cours3.pdf','2026-11-02',4,4),(25,'TD 1 - Bases de Donnees','TD','uploads/LIN504/td1.pdf','2026-11-02',4,4),(26,'TD 2 - Bases de Donnees','TD','uploads/LIN504/td2.pdf','2026-11-02',4,4),(27,'TD 3 - Bases de Donnees','TD','uploads/LIN504/td3.pdf','2026-11-02',4,4),(28,'TP 1 - Bases de Donnees','TP','uploads/LIN504/tp1.pdf','2026-11-02',4,4),(29,'cours 1 - Reseaux Informatiques','cours','uploads/LIN605/cours1.pdf','2026-11-02',5,5),(30,'cours 2 - Reseaux Informatiques','cours','uploads/LIN605/cours2.pdf','2026-11-02',5,5),(31,'cours 3 - Reseaux Informatiques','cours','uploads/LIN605/cours3.pdf','2026-11-02',5,5),(32,'TD 1 - Reseaux Informatiques','TD','uploads/LIN605/td1.pdf','2026-11-02',5,5),(33,'TD 2 - Reseaux Informatiques','TD','uploads/LIN605/td2.pdf','2026-11-02',5,5),(34,'TD 3 - Reseaux Informatiques','TD','uploads/LIN605/td3.pdf','2026-11-02',5,5),(35,'TP 1 - Reseaux Informatiques','TP','uploads/LIN605/tp1.pdf','2026-11-02',5,5),(36,'cours 1 - Analyse','cours','uploads/LMA101/cours1.pdf','2026-11-02',6,6),(37,'cours 2 - Analyse','cours','uploads/LMA101/cours2.pdf','2026-11-02',6,6),(38,'cours 3 - Analyse','cours','uploads/LMA101/cours3.pdf','2026-11-02',6,6),(39,'TD 1 - Analyse','TD','uploads/LMA101/td1.pdf','2026-11-02',6,6),(40,'TD 2 - Analyse','TD','uploads/LMA101/td2.pdf','2026-11-02',6,6),(41,'TD 3 - Analyse','TD','uploads/LMA101/td3.pdf','2026-11-02',6,6),(42,'TP 1 - Analyse','TP','uploads/LMA101/tp1.pdf','2026-11-02',6,6),(43,'cours 1 - Algebre Lineaire','cours','uploads/LMA202/cours1.pdf','2026-11-02',7,7),(44,'cours 2 - Algebre Lineaire','cours','uploads/LMA202/cours2.pdf','2026-11-02',7,7),(45,'cours 3 - Algebre Lineaire','cours','uploads/LMA202/cours3.pdf','2026-11-02',7,7),(46,'TD 1 - Algebre Lineaire','TD','uploads/LMA202/td1.pdf','2026-11-02',7,7),(47,'TD 2 - Algebre Lineaire','TD','uploads/LMA202/td2.pdf','2026-11-02',7,7),(48,'TD 3 - Algebre Lineaire','TD','uploads/LMA202/td3.pdf','2026-11-02',7,7),(49,'TP 1 - Algebre Lineaire','TP','uploads/LMA202/tp1.pdf','2026-11-02',7,7),(50,'cours 1 - Probabilites','cours','uploads/LMA303/cours1.pdf','2026-11-02',8,8),(51,'cours 2 - Probabilites','cours','uploads/LMA303/cours2.pdf','2026-11-02',8,8),(52,'cours 3 - Probabilites','cours','uploads/LMA303/cours3.pdf','2026-11-02',8,8),(53,'TD 1 - Probabilites','TD','uploads/LMA303/td1.pdf','2026-11-02',8,8),(54,'TD 2 - Probabilites','TD','uploads/LMA303/td2.pdf','2026-11-02',8,8),(55,'TD 3 - Probabilites','TD','uploads/LMA303/td3.pdf','2026-11-02',8,8),(56,'TP 1 - Probabilites','TP','uploads/LMA303/tp1.pdf','2026-11-02',8,8),(57,'cours 1 - Statistique Descriptive','cours','uploads/LMA504/cours1.pdf','2026-11-02',9,9),(58,'cours 2 - Statistique Descriptive','cours','uploads/LMA504/cours2.pdf','2026-11-02',9,9),(59,'cours 3 - Statistique Descriptive','cours','uploads/LMA504/cours3.pdf','2026-11-02',9,9),(60,'TD 1 - Statistique Descriptive','TD','uploads/LMA504/td1.pdf','2026-11-02',9,9),(61,'TD 2 - Statistique Descriptive','TD','uploads/LMA504/td2.pdf','2026-11-02',9,9),(62,'TD 3 - Statistique Descriptive','TD','uploads/LMA504/td3.pdf','2026-11-02',9,9),(63,'TP 1 - Statistique Descriptive','TP','uploads/LMA504/tp1.pdf','2026-11-02',9,9),(64,'cours 1 - Analyse Numerique','cours','uploads/LMA605/cours1.pdf','2026-11-02',10,10),(65,'cours 2 - Analyse Numerique','cours','uploads/LMA605/cours2.pdf','2026-11-02',10,10),(66,'cours 3 - Analyse Numerique','cours','uploads/LMA605/cours3.pdf','2026-11-02',10,10),(67,'TD 1 - Analyse Numerique','TD','uploads/LMA605/td1.pdf','2026-11-02',10,10),(68,'TD 2 - Analyse Numerique','TD','uploads/LMA605/td2.pdf','2026-11-02',10,10),(69,'TD 3 - Analyse Numerique','TD','uploads/LMA605/td3.pdf','2026-11-02',10,10),(70,'TP 1 - Analyse Numerique','TP','uploads/LMA605/tp1.pdf','2026-11-02',10,10),(71,'cours 1 - Electronique Numerique','cours','uploads/LES101/cours1.pdf','2026-11-02',11,1),(72,'cours 2 - Electronique Numerique','cours','uploads/LES101/cours2.pdf','2026-11-02',11,1),(73,'cours 3 - Electronique Numerique','cours','uploads/LES101/cours3.pdf','2026-11-02',11,1),(74,'TD 1 - Electronique Numerique','TD','uploads/LES101/td1.pdf','2026-11-02',11,1),(75,'TD 2 - Electronique Numerique','TD','uploads/LES101/td2.pdf','2026-11-02',11,1),(76,'TD 3 - Electronique Numerique','TD','uploads/LES101/td3.pdf','2026-11-02',11,1),(77,'TP 1 - Electronique Numerique','TP','uploads/LES101/tp1.pdf','2026-11-02',11,1),(78,'cours 1 - Electronique Analogique','cours','uploads/LES202/cours1.pdf','2026-11-02',12,2),(79,'cours 2 - Electronique Analogique','cours','uploads/LES202/cours2.pdf','2026-11-02',12,2),(80,'cours 3 - Electronique Analogique','cours','uploads/LES202/cours3.pdf','2026-11-02',12,2),(81,'TD 1 - Electronique Analogique','TD','uploads/LES202/td1.pdf','2026-11-02',12,2),(82,'TD 2 - Electronique Analogique','TD','uploads/LES202/td2.pdf','2026-11-02',12,2),(83,'TD 3 - Electronique Analogique','TD','uploads/LES202/td3.pdf','2026-11-02',12,2),(84,'TP 1 - Electronique Analogique','TP','uploads/LES202/tp1.pdf','2026-11-02',12,2),(85,'cours 1 - Microprocesseurs','cours','uploads/LES303/cours1.pdf','2026-11-02',13,3),(86,'cours 2 - Microprocesseurs','cours','uploads/LES303/cours2.pdf','2026-11-02',13,3),(87,'cours 3 - Microprocesseurs','cours','uploads/LES303/cours3.pdf','2026-11-02',13,3),(88,'TD 1 - Microprocesseurs','TD','uploads/LES303/td1.pdf','2026-11-02',13,3),(89,'TD 2 - Microprocesseurs','TD','uploads/LES303/td2.pdf','2026-11-02',13,3),(90,'TD 3 - Microprocesseurs','TD','uploads/LES303/td3.pdf','2026-11-02',13,3),(91,'TP 1 - Microprocesseurs','TP','uploads/LES303/tp1.pdf','2026-11-02',13,3),(92,'cours 1 - Theorie du Signal','cours','uploads/LES504/cours1.pdf','2026-11-02',14,4),(93,'cours 2 - Theorie du Signal','cours','uploads/LES504/cours2.pdf','2026-11-02',14,4),(94,'cours 3 - Theorie du Signal','cours','uploads/LES504/cours3.pdf','2026-11-02',14,4),(95,'TD 1 - Theorie du Signal','TD','uploads/LES504/td1.pdf','2026-11-02',14,4),(96,'TD 2 - Theorie du Signal','TD','uploads/LES504/td2.pdf','2026-11-02',14,4),(97,'TD 3 - Theorie du Signal','TD','uploads/LES504/td3.pdf','2026-11-02',14,4),(98,'TP 1 - Theorie du Signal','TP','uploads/LES504/tp1.pdf','2026-11-02',14,4),(99,'cours 1 - Systemes Embarques','cours','uploads/LES605/cours1.pdf','2026-11-02',15,5),(100,'cours 2 - Systemes Embarques','cours','uploads/LES605/cours2.pdf','2026-11-02',15,5),(101,'cours 3 - Systemes Embarques','cours','uploads/LES605/cours3.pdf','2026-11-02',15,5),(102,'TD 1 - Systemes Embarques','TD','uploads/LES605/td1.pdf','2026-11-02',15,5),(103,'TD 2 - Systemes Embarques','TD','uploads/LES605/td2.pdf','2026-11-02',15,5),(104,'TD 3 - Systemes Embarques','TD','uploads/LES605/td3.pdf','2026-11-02',15,5),(105,'TP 1 - Systemes Embarques','TP','uploads/LES605/tp1.pdf','2026-11-02',15,5),(106,'cours 1 - Architecture Logicielle','cours','uploads/MGL101/cours1.pdf','2026-11-02',16,11),(107,'cours 2 - Architecture Logicielle','cours','uploads/MGL101/cours2.pdf','2026-11-02',16,11),(108,'cours 3 - Architecture Logicielle','cours','uploads/MGL101/cours3.pdf','2026-11-02',16,11),(109,'TD 1 - Architecture Logicielle','TD','uploads/MGL101/td1.pdf','2026-11-02',16,11),(110,'TD 2 - Architecture Logicielle','TD','uploads/MGL101/td2.pdf','2026-11-02',16,11),(111,'TD 3 - Architecture Logicielle','TD','uploads/MGL101/td3.pdf','2026-11-02',16,11),(112,'TP 1 - Architecture Logicielle','TP','uploads/MGL101/tp1.pdf','2026-11-02',16,11),(113,'cours 1 - Methodes Agiles','cours','uploads/MGL202/cours1.pdf','2026-11-02',17,12),(114,'cours 2 - Methodes Agiles','cours','uploads/MGL202/cours2.pdf','2026-11-02',17,12),(115,'cours 3 - Methodes Agiles','cours','uploads/MGL202/cours3.pdf','2026-11-02',17,12),(116,'TD 1 - Methodes Agiles','TD','uploads/MGL202/td1.pdf','2026-11-02',17,12),(117,'TD 2 - Methodes Agiles','TD','uploads/MGL202/td2.pdf','2026-11-02',17,12),(118,'TD 3 - Methodes Agiles','TD','uploads/MGL202/td3.pdf','2026-11-02',17,12),(119,'TP 1 - Methodes Agiles','TP','uploads/MGL202/tp1.pdf','2026-11-02',17,12),(120,'cours 1 - Tests et Qualite Logicielle','cours','uploads/MGL303/cours1.pdf','2026-11-02',18,13),(121,'cours 2 - Tests et Qualite Logicielle','cours','uploads/MGL303/cours2.pdf','2026-11-02',18,13),(122,'cours 3 - Tests et Qualite Logicielle','cours','uploads/MGL303/cours3.pdf','2026-11-02',18,13),(123,'TD 1 - Tests et Qualite Logicielle','TD','uploads/MGL303/td1.pdf','2026-11-02',18,13),(124,'TD 2 - Tests et Qualite Logicielle','TD','uploads/MGL303/td2.pdf','2026-11-02',18,13),(125,'TD 3 - Tests et Qualite Logicielle','TD','uploads/MGL303/td3.pdf','2026-11-02',18,13),(126,'TP 1 - Tests et Qualite Logicielle','TP','uploads/MGL303/tp1.pdf','2026-11-02',18,13),(127,'cours 1 - Cloud et DevOps','cours','uploads/MGL304/cours1.pdf','2026-11-02',19,14),(128,'cours 2 - Cloud et DevOps','cours','uploads/MGL304/cours2.pdf','2026-11-02',19,14),(129,'cours 3 - Cloud et DevOps','cours','uploads/MGL304/cours3.pdf','2026-11-02',19,14),(130,'TD 1 - Cloud et DevOps','TD','uploads/MGL304/td1.pdf','2026-11-02',19,14),(131,'TD 2 - Cloud et DevOps','TD','uploads/MGL304/td2.pdf','2026-11-02',19,14),(132,'TD 3 - Cloud et DevOps','TD','uploads/MGL304/td3.pdf','2026-11-02',19,14),(133,'TP 1 - Cloud et DevOps','TP','uploads/MGL304/tp1.pdf','2026-11-02',19,14),(134,'cours 1 - Conception Orientee Objet','cours','uploads/MGL405/cours1.pdf','2026-11-02',20,15),(135,'cours 2 - Conception Orientee Objet','cours','uploads/MGL405/cours2.pdf','2026-11-02',20,15),(136,'cours 3 - Conception Orientee Objet','cours','uploads/MGL405/cours3.pdf','2026-11-02',20,15),(137,'TD 1 - Conception Orientee Objet','TD','uploads/MGL405/td1.pdf','2026-11-02',20,15),(138,'TD 2 - Conception Orientee Objet','TD','uploads/MGL405/td2.pdf','2026-11-02',20,15),(139,'TD 3 - Conception Orientee Objet','TD','uploads/MGL405/td3.pdf','2026-11-02',20,15),(140,'TP 1 - Conception Orientee Objet','TP','uploads/MGL405/tp1.pdf','2026-11-02',20,15),(141,'cours 1 - Systemes Embarques Avances','cours','uploads/MSE101/cours1.pdf','2026-11-02',21,16),(142,'cours 2 - Systemes Embarques Avances','cours','uploads/MSE101/cours2.pdf','2026-11-02',21,16),(143,'cours 3 - Systemes Embarques Avances','cours','uploads/MSE101/cours3.pdf','2026-11-02',21,16),(144,'TD 1 - Systemes Embarques Avances','TD','uploads/MSE101/td1.pdf','2026-11-02',21,16),(145,'TD 2 - Systemes Embarques Avances','TD','uploads/MSE101/td2.pdf','2026-11-02',21,16),(146,'TD 3 - Systemes Embarques Avances','TD','uploads/MSE101/td3.pdf','2026-11-02',21,16),(147,'TP 1 - Systemes Embarques Avances','TP','uploads/MSE101/tp1.pdf','2026-11-02',21,16),(148,'cours 1 - Securite des Systemes Embarques','cours','uploads/MSE202/cours1.pdf','2026-11-02',22,17),(149,'cours 2 - Securite des Systemes Embarques','cours','uploads/MSE202/cours2.pdf','2026-11-02',22,17),(150,'cours 3 - Securite des Systemes Embarques','cours','uploads/MSE202/cours3.pdf','2026-11-02',22,17),(151,'TD 1 - Securite des Systemes Embarques','TD','uploads/MSE202/td1.pdf','2026-11-02',22,17),(152,'TD 2 - Securite des Systemes Embarques','TD','uploads/MSE202/td2.pdf','2026-11-02',22,17),(153,'TD 3 - Securite des Systemes Embarques','TD','uploads/MSE202/td3.pdf','2026-11-02',22,17),(154,'TP 1 - Securite des Systemes Embarques','TP','uploads/MSE202/tp1.pdf','2026-11-02',22,17),(155,'cours 1 - Cryptographie Appliquee','cours','uploads/MSE303/cours1.pdf','2026-11-02',23,18),(156,'cours 2 - Cryptographie Appliquee','cours','uploads/MSE303/cours2.pdf','2026-11-02',23,18),(157,'cours 3 - Cryptographie Appliquee','cours','uploads/MSE303/cours3.pdf','2026-11-02',23,18),(158,'TD 1 - Cryptographie Appliquee','TD','uploads/MSE303/td1.pdf','2026-11-02',23,18),(159,'TD 2 - Cryptographie Appliquee','TD','uploads/MSE303/td2.pdf','2026-11-02',23,18),(160,'TD 3 - Cryptographie Appliquee','TD','uploads/MSE303/td3.pdf','2026-11-02',23,18),(161,'TP 1 - Cryptographie Appliquee','TP','uploads/MSE303/tp1.pdf','2026-11-02',23,18),(162,'cours 1 - Systemes Temps Reel','cours','uploads/MSE304/cours1.pdf','2026-11-02',24,19),(163,'cours 2 - Systemes Temps Reel','cours','uploads/MSE304/cours2.pdf','2026-11-02',24,19),(164,'cours 3 - Systemes Temps Reel','cours','uploads/MSE304/cours3.pdf','2026-11-02',24,19),(165,'TD 1 - Systemes Temps Reel','TD','uploads/MSE304/td1.pdf','2026-11-02',24,19),(166,'TD 2 - Systemes Temps Reel','TD','uploads/MSE304/td2.pdf','2026-11-02',24,19),(167,'TD 3 - Systemes Temps Reel','TD','uploads/MSE304/td3.pdf','2026-11-02',24,19),(168,'TP 1 - Systemes Temps Reel','TP','uploads/MSE304/tp1.pdf','2026-11-02',24,19),(169,'cours 1 - Architecture des Processeurs','cours','uploads/MSE405/cours1.pdf','2026-11-02',25,20),(170,'cours 2 - Architecture des Processeurs','cours','uploads/MSE405/cours2.pdf','2026-11-02',25,20),(171,'cours 3 - Architecture des Processeurs','cours','uploads/MSE405/cours3.pdf','2026-11-02',25,20),(172,'TD 1 - Architecture des Processeurs','TD','uploads/MSE405/td1.pdf','2026-11-02',25,20),(173,'TD 2 - Architecture des Processeurs','TD','uploads/MSE405/td2.pdf','2026-11-02',25,20),(174,'TD 3 - Architecture des Processeurs','TD','uploads/MSE405/td3.pdf','2026-11-02',25,20),(175,'TP 1 - Architecture des Processeurs','TP','uploads/MSE405/tp1.pdf','2026-11-02',25,20),(176,'cours 1 - Apprentissage Automatique','cours','uploads/MDS101/cours1.pdf','2026-11-02',26,11),(177,'cours 2 - Apprentissage Automatique','cours','uploads/MDS101/cours2.pdf','2026-11-02',26,11),(178,'cours 3 - Apprentissage Automatique','cours','uploads/MDS101/cours3.pdf','2026-11-02',26,11),(179,'TD 1 - Apprentissage Automatique','TD','uploads/MDS101/td1.pdf','2026-11-02',26,11),(180,'TD 2 - Apprentissage Automatique','TD','uploads/MDS101/td2.pdf','2026-11-02',26,11),(181,'TD 3 - Apprentissage Automatique','TD','uploads/MDS101/td3.pdf','2026-11-02',26,11),(182,'TP 1 - Apprentissage Automatique','TP','uploads/MDS101/tp1.pdf','2026-11-02',26,11),(183,'cours 1 - Deep Learning','cours','uploads/MDS202/cours1.pdf','2026-11-02',27,12),(184,'cours 2 - Deep Learning','cours','uploads/MDS202/cours2.pdf','2026-11-02',27,12),(185,'cours 3 - Deep Learning','cours','uploads/MDS202/cours3.pdf','2026-11-02',27,12),(186,'TD 1 - Deep Learning','TD','uploads/MDS202/td1.pdf','2026-11-02',27,12),(187,'TD 2 - Deep Learning','TD','uploads/MDS202/td2.pdf','2026-11-02',27,12),(188,'TD 3 - Deep Learning','TD','uploads/MDS202/td3.pdf','2026-11-02',27,12),(189,'TP 1 - Deep Learning','TP','uploads/MDS202/tp1.pdf','2026-11-02',27,12),(190,'cours 1 - Big Data','cours','uploads/MDS303/cours1.pdf','2026-11-02',28,13),(191,'cours 2 - Big Data','cours','uploads/MDS303/cours2.pdf','2026-11-02',28,13),(192,'cours 3 - Big Data','cours','uploads/MDS303/cours3.pdf','2026-11-02',28,13),(193,'TD 1 - Big Data','TD','uploads/MDS303/td1.pdf','2026-11-02',28,13),(194,'TD 2 - Big Data','TD','uploads/MDS303/td2.pdf','2026-11-02',28,13),(195,'TD 3 - Big Data','TD','uploads/MDS303/td3.pdf','2026-11-02',28,13),(196,'TP 1 - Big Data','TP','uploads/MDS303/tp1.pdf','2026-11-02',28,13),(197,'cours 1 - Fouille de Donnees','cours','uploads/MDS304/cours1.pdf','2026-11-02',29,14),(198,'cours 2 - Fouille de Donnees','cours','uploads/MDS304/cours2.pdf','2026-11-02',29,14),(199,'cours 3 - Fouille de Donnees','cours','uploads/MDS304/cours3.pdf','2026-11-02',29,14),(200,'TD 1 - Fouille de Donnees','TD','uploads/MDS304/td1.pdf','2026-11-02',29,14),(201,'TD 2 - Fouille de Donnees','TD','uploads/MDS304/td2.pdf','2026-11-02',29,14),(202,'TD 3 - Fouille de Donnees','TD','uploads/MDS304/td3.pdf','2026-11-02',29,14),(203,'TP 1 - Fouille de Donnees','TP','uploads/MDS304/tp1.pdf','2026-11-02',29,14),(204,'cours 1 - Visualisation de Donnees','cours','uploads/MDS405/cours1.pdf','2026-11-02',30,15),(205,'cours 2 - Visualisation de Donnees','cours','uploads/MDS405/cours2.pdf','2026-11-02',30,15),(206,'cours 3 - Visualisation de Donnees','cours','uploads/MDS405/cours3.pdf','2026-11-02',30,15),(207,'TD 1 - Visualisation de Donnees','TD','uploads/MDS405/td1.pdf','2026-11-02',30,15),(208,'TD 2 - Visualisation de Donnees','TD','uploads/MDS405/td2.pdf','2026-11-02',30,15),(209,'TD 3 - Visualisation de Donnees','TD','uploads/MDS405/td3.pdf','2026-11-02',30,15),(210,'TP 1 - Visualisation de Donnees','TP','uploads/MDS405/tp1.pdf','2026-11-02',30,15);
/*!40000 ALTER TABLE `Cours` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cycle`
--

DROP TABLE IF EXISTS `Cycle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cycle` (
  `IDCYCLE` int NOT NULL AUTO_INCREMENT,
  `libelle` char(20) NOT NULL,
  `duree` int NOT NULL,
  PRIMARY KEY (`IDCYCLE`),
  UNIQUE KEY `libelle` (`libelle`),
  CONSTRAINT `Cycle_chk_1` CHECK ((`libelle` in (_utf8mb4'Licence',_utf8mb4'Master',_utf8mb4'Doctorat'))),
  CONSTRAINT `Cycle_chk_2` CHECK ((((`libelle` = _utf8mb4'Licence') and (`duree` = 3)) or ((`libelle` = _utf8mb4'Master') and (`duree` = 2)) or ((`libelle` = _utf8mb4'Doctorat') and (`duree` between 3 and 5))))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cycle`
--

LOCK TABLES `Cycle` WRITE;
/*!40000 ALTER TABLE `Cycle` DISABLE KEYS */;
INSERT INTO `Cycle` VALUES (1,'Licence',3),(2,'Master',2),(3,'Doctorat',3);
/*!40000 ALTER TABLE `Cycle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Enseignant`
--

DROP TABLE IF EXISTS `Enseignant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Enseignant` (
  `IDENSG` int NOT NULL AUTO_INCREMENT,
  `specialite` varchar(100) DEFAULT NULL,
  `grade` varchar(50) DEFAULT NULL,
  `encadrant_pfe` char(5) NOT NULL DEFAULT 'non',
  `IDUSER` int NOT NULL,
  PRIMARY KEY (`IDENSG`),
  UNIQUE KEY `IDUSER` (`IDUSER`),
  CONSTRAINT `Enseignant_ibfk_1` FOREIGN KEY (`IDUSER`) REFERENCES `Utilisateur` (`IDUSER`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Enseignant_chk_1` CHECK ((`encadrant_pfe` in (_utf8mb4'non',_utf8mb4'oui')))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Enseignant`
--

LOCK TABLES `Enseignant` WRITE;
/*!40000 ALTER TABLE `Enseignant` DISABLE KEYS */;
INSERT INTO `Enseignant` VALUES (1,'Algorithmique','PH','non',4),(2,'Bases de donnees','PA','non',5),(3,'Reseaux informatiques','PES','non',6),(4,'Systemes d\'exploitation','PH','non',7),(5,'Analyse mathematique','PA','non',8),(6,'Probabilites et statistique','PES','non',9),(7,'Electronique numerique','PH','non',10),(8,'Automatique','PA','non',11),(9,'Genie logiciel','PES','non',12),(10,'Programmation web','PH','non',13),(11,'Systemes embarques','PA','oui',14),(12,'Cryptographie','PES','oui',15),(13,'Securite informatique','PH','oui',16),(14,'Architecture des ordinateurs','PA','oui',17),(15,'Intelligence artificielle','PES','oui',18),(16,'Big Data','PH','oui',19),(17,'Traitement du signal','PA','oui',20),(18,'Systemes temps reel','PES','oui',21),(19,'Internet des objets','PH','oui',22),(20,'Vision par ordinateur','PA','oui',23);
/*!40000 ALTER TABLE `Enseignant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Ensgcycle`
--

DROP TABLE IF EXISTS `Ensgcycle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Ensgcycle` (
  `IDENSG` int NOT NULL,
  `IDCYCLE` int NOT NULL,
  PRIMARY KEY (`IDENSG`,`IDCYCLE`),
  KEY `IDCYCLE` (`IDCYCLE`),
  CONSTRAINT `Ensgcycle_ibfk_1` FOREIGN KEY (`IDENSG`) REFERENCES `Enseignant` (`IDENSG`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Ensgcycle_ibfk_2` FOREIGN KEY (`IDCYCLE`) REFERENCES `Cycle` (`IDCYCLE`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Ensgcycle`
--

LOCK TABLES `Ensgcycle` WRITE;
/*!40000 ALTER TABLE `Ensgcycle` DISABLE KEYS */;
INSERT INTO `Ensgcycle` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2),(18,2),(19,2),(20,2),(16,3),(17,3),(18,3),(19,3),(20,3);
/*!40000 ALTER TABLE `Ensgcycle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Etudiant`
--

DROP TABLE IF EXISTS `Etudiant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Etudiant` (
  `IDETUD` int NOT NULL AUTO_INCREMENT,
  `cne` varchar(20) NOT NULL,
  `date_naiss` date NOT NULL,
  `da` date DEFAULT (curdate()),
  `IDUSER` int NOT NULL,
  `IDPFE` int DEFAULT NULL,
  PRIMARY KEY (`IDETUD`),
  UNIQUE KEY `cne` (`cne`),
  UNIQUE KEY `IDUSER` (`IDUSER`),
  KEY `IDPFE` (`IDPFE`),
  CONSTRAINT `Etudiant_ibfk_1` FOREIGN KEY (`IDUSER`) REFERENCES `Utilisateur` (`IDUSER`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Etudiant_ibfk_2` FOREIGN KEY (`IDPFE`) REFERENCES `Pfe` (`IDPFE`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `Etudiant_chk_1` CHECK ((`date_naiss` < `da`))
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Etudiant`
--

LOCK TABLES `Etudiant` WRITE;
/*!40000 ALTER TABLE `Etudiant` DISABLE KEYS */;
INSERT INTO `Etudiant` VALUES (1,'R121863347','2006-08-15','2026-11-02',24,NULL),(2,'R108060151','2006-09-26','2026-11-02',25,NULL),(3,'R118376599','2004-04-08','2026-11-02',26,1),(4,'R100329224','2004-08-21','2026-11-02',27,1),(5,'R122175597','2005-09-26','2026-11-02',28,1),(6,'R112244110','2004-06-28','2026-11-02',29,2),(7,'R110519926','2005-09-22','2026-11-02',30,2),(8,'R138408566','2006-04-04','2026-11-02',31,2),(9,'R118822175','2006-10-24','2026-11-02',32,NULL),(10,'R114390492','2006-05-19','2026-11-02',33,NULL),(11,'R117991933','2006-09-05','2026-11-02',34,13),(12,'R106808579','2005-02-14','2026-11-02',35,13),(13,'R111494076','2004-11-02','2026-11-02',36,13),(14,'R123907759','2006-03-21','2026-11-02',37,14),(15,'R107135016','2006-06-09','2026-11-02',38,14),(16,'R139467297','2004-05-11','2026-11-02',39,14),(17,'R110830758','2005-05-03','2026-11-02',40,NULL),(18,'R100930835','2005-05-14','2026-11-02',41,NULL),(19,'R101035489','2004-02-08','2026-11-02',42,3),(20,'R101542007','2005-02-04','2026-11-02',43,3),(21,'R137660035','2006-06-11','2026-11-02',44,3),(22,'R130604642','2006-11-21','2026-11-02',45,4),(23,'R102550865','2005-06-20','2026-11-02',46,4),(24,'R114471102','2006-08-14','2026-11-02',47,4),(25,'R108015499','2006-06-28','2026-11-02',48,NULL),(26,'R133639108','2006-05-13','2026-11-02',49,NULL),(27,'R119587828','2005-01-24','2026-11-02',50,15),(28,'R129309216','2004-05-23','2026-11-02',51,15),(29,'R122182704','2005-12-25','2026-11-02',52,15),(30,'R108208436','2005-07-11','2026-11-02',53,16),(31,'R139299358','2004-09-11','2026-11-02',54,16),(32,'R113250530','2006-01-24','2026-11-02',55,16),(33,'R107556297','2004-10-04','2026-11-02',56,NULL),(34,'R107937834','2004-03-17','2026-11-02',57,NULL),(35,'R123759265','2006-11-21','2026-11-02',58,5),(36,'R120283061','2004-07-19','2026-11-02',59,5),(37,'R108475702','2005-07-13','2026-11-02',60,5),(38,'R125312266','2004-07-22','2026-11-02',61,6),(39,'R114734777','2004-03-18','2026-11-02',62,6),(40,'R101907040','2006-12-18','2026-11-02',63,6),(41,'R137238584','2005-05-26','2026-11-02',64,NULL),(42,'R109910863','2004-01-01','2026-11-02',65,NULL),(43,'R118577851','2006-08-14','2026-11-02',66,17),(44,'R117704399','2005-03-21','2026-11-02',67,17),(45,'R139839211','2004-03-18','2026-11-02',68,17),(46,'R102550728','2006-09-27','2026-11-02',69,18),(47,'R117798800','2005-11-17','2026-11-02',70,18),(48,'R121306926','2004-11-27','2026-11-02',71,18),(49,'R100765667','2003-04-16','2026-11-02',72,NULL),(50,'R103912239','2001-11-17','2026-11-02',73,7),(51,'R110123159','2003-07-23','2026-11-02',74,7),(52,'R124154571','2001-09-27','2026-11-02',75,7),(53,'R118506071','2002-04-12','2026-11-02',76,8),(54,'R124099389','2002-11-15','2026-11-02',77,8),(55,'R136829043','2002-11-19','2026-11-02',78,8),(56,'R120950961','2001-03-21','2026-11-02',79,NULL),(57,'R127550753','2001-08-01','2026-11-02',80,19),(58,'R123785547','2003-12-14','2026-11-02',81,19),(59,'R102517004','2003-03-03','2026-11-02',82,19),(60,'R120067980','2002-09-24','2026-11-02',83,20),(61,'R117784846','2001-12-24','2026-11-02',84,20),(62,'R106761321','2001-09-07','2026-11-02',85,20),(63,'R139083415','2002-10-02','2026-11-02',86,NULL),(64,'R126392307','2002-09-17','2026-11-02',87,9),(65,'R110606149','2003-02-03','2026-11-02',88,9),(66,'R109522233','2003-07-11','2026-11-02',89,9),(67,'R136741456','2002-05-02','2026-11-02',90,10),(68,'R139776892','2003-04-06','2026-11-02',91,10),(69,'R119657063','2002-09-10','2026-11-02',92,10),(70,'R123972851','2001-07-07','2026-11-02',93,NULL),(71,'R100634100','2003-11-16','2026-11-02',94,21),(72,'R128363756','2002-09-06','2026-11-02',95,21),(73,'R134640950','2001-03-11','2026-11-02',96,21),(74,'R136178148','2001-03-01','2026-11-02',97,22),(75,'R107831434','2003-11-23','2026-11-02',98,22),(76,'R100133727','2002-02-12','2026-11-02',99,22),(77,'R120310416','2001-09-05','2026-11-02',100,NULL),(78,'R116653405','2001-02-11','2026-11-02',101,11),(79,'R132518593','2001-12-03','2026-11-02',102,11),(80,'R125581803','2002-10-10','2026-11-02',103,11),(81,'R107888578','2002-08-16','2026-11-02',104,12),(82,'R108116053','2003-09-08','2026-11-02',105,12),(83,'R124070430','2003-08-19','2026-11-02',106,12),(84,'R123160539','2001-02-25','2026-11-02',107,NULL),(85,'R105896647','2002-05-09','2026-11-02',108,23),(86,'R115169819','2001-06-14','2026-11-02',109,23),(87,'R133975345','2003-06-11','2026-11-02',110,23),(88,'R133097707','2002-06-06','2026-11-02',111,24),(89,'R113185931','2002-04-28','2026-11-02',112,24),(90,'R123390564','2002-07-27','2026-11-02',113,24),(91,'R139585053','1998-04-05','2026-11-02',114,NULL),(92,'R129640091','2000-10-22','2026-11-02',115,NULL),(93,'R108562019','1998-05-11','2026-11-02',116,NULL),(94,'R107908516','1997-05-27','2026-11-02',117,NULL),(95,'R129826477','1997-03-18','2026-11-02',118,NULL),(96,'R117997046','1996-06-05','2026-11-02',119,NULL),(97,'R137668200','1995-05-10','2026-11-02',120,NULL),(98,'R138546554','1998-11-13','2026-11-02',121,NULL),(99,'R126806656','1995-09-23','2026-11-02',122,NULL),(100,'R122090218','2000-07-11','2026-11-02',123,NULL);
/*!40000 ALTER TABLE `Etudiant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Examen`
--

DROP TABLE IF EXISTS `Examen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Examen` (
  `IDEXAMEN` int NOT NULL AUTO_INCREMENT,
  `date_exam` date NOT NULL,
  `heure_debut` time NOT NULL,
  `heure_fin` time NOT NULL,
  `statut` char(30) DEFAULT NULL,
  `IDNOTE` int DEFAULT NULL,
  `IDSX` int NOT NULL,
  `IDMODULE` int NOT NULL,
  PRIMARY KEY (`IDEXAMEN`),
  UNIQUE KEY `uq_examen_module_session` (`IDMODULE`,`IDSX`),
  KEY `IDNOTE` (`IDNOTE`),
  KEY `IDSX` (`IDSX`),
  CONSTRAINT `Examen_ibfk_1` FOREIGN KEY (`IDNOTE`) REFERENCES `Note` (`IDNOTE`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `Examen_ibfk_2` FOREIGN KEY (`IDSX`) REFERENCES `Sessionexamen` (`IDSX`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Examen_ibfk_3` FOREIGN KEY (`IDMODULE`) REFERENCES `Module` (`IDMODULE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Examen_chk_1` CHECK ((`heure_fin` > `heure_debut`))
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Examen`
--

LOCK TABLES `Examen` WRITE;
/*!40000 ALTER TABLE `Examen` DISABLE KEYS */;
INSERT INTO `Examen` VALUES (1,'2027-01-11','09:00:00','11:00:00','planifie',NULL,31,1),(2,'2027-06-07','09:00:00','11:00:00','planifie',NULL,32,2),(3,'2027-01-11','14:00:00','16:00:00','planifie',NULL,33,3),(4,'2027-01-12','09:00:00','11:00:00','planifie',NULL,35,4),(5,'2027-06-07','14:00:00','16:00:00','planifie',NULL,36,5),(6,'2027-01-12','14:00:00','16:00:00','planifie',NULL,37,6),(7,'2027-06-08','09:00:00','11:00:00','planifie',NULL,38,7),(8,'2027-01-13','09:00:00','11:00:00','planifie',NULL,39,8),(9,'2027-01-13','14:00:00','16:00:00','planifie',NULL,41,9),(10,'2027-06-08','14:00:00','16:00:00','planifie',NULL,42,10),(11,'2027-01-14','09:00:00','11:00:00','planifie',NULL,43,11),(12,'2027-06-09','09:00:00','11:00:00','planifie',NULL,44,12),(13,'2027-01-14','14:00:00','16:00:00','planifie',NULL,45,13),(14,'2027-01-15','09:00:00','11:00:00','planifie',NULL,47,14),(15,'2027-06-09','14:00:00','16:00:00','planifie',NULL,48,15),(16,'2027-01-15','14:00:00','16:00:00','planifie',NULL,49,16),(17,'2027-06-10','09:00:00','11:00:00','planifie',NULL,50,17),(18,'2027-01-18','09:00:00','11:00:00','planifie',NULL,51,18),(19,'2027-01-18','14:00:00','16:00:00','planifie',NULL,51,19),(20,'2027-06-10','14:00:00','16:00:00','planifie',NULL,52,20),(21,'2027-01-19','09:00:00','11:00:00','planifie',NULL,53,21),(22,'2027-06-11','09:00:00','11:00:00','planifie',NULL,54,22),(23,'2027-01-19','14:00:00','16:00:00','planifie',NULL,55,23),(24,'2027-01-20','09:00:00','11:00:00','planifie',NULL,55,24),(25,'2027-06-11','14:00:00','16:00:00','planifie',NULL,56,25),(26,'2027-01-20','14:00:00','16:00:00','planifie',NULL,57,26),(27,'2027-06-14','09:00:00','11:00:00','planifie',NULL,58,27),(28,'2027-01-21','09:00:00','11:00:00','planifie',NULL,59,28),(29,'2027-01-21','14:00:00','16:00:00','planifie',NULL,59,29),(30,'2027-06-14','14:00:00','16:00:00','planifie',NULL,60,30),(31,'2026-01-15','09:00:00','11:00:00','Planifié',NULL,1,31),(32,'2026-01-16','09:00:00','11:00:00','Planifié',NULL,1,32),(33,'2026-01-17','09:00:00','11:00:00','Planifié',NULL,1,33),(34,'2026-06-10','09:00:00','11:00:00','Planifié',NULL,2,34),(35,'2026-06-11','09:00:00','11:00:00','Planifié',NULL,2,35),(36,'2026-06-12','09:00:00','11:00:00','Planifié',NULL,2,36),(37,'2026-01-18','09:00:00','11:00:00','Planifié',NULL,3,37),(38,'2026-01-19','09:00:00','11:00:00','Planifié',NULL,3,38),(39,'2026-01-20','09:00:00','11:00:00','Planifié',NULL,3,39),(40,'2026-06-13','09:00:00','11:00:00','Planifié',NULL,4,40),(41,'2026-06-14','09:00:00','11:00:00','Planifié',NULL,4,41),(42,'2026-06-15','09:00:00','11:00:00','Planifié',NULL,4,42),(43,'2026-06-16','09:00:00','11:00:00','Planifié',NULL,4,43),(44,'2026-01-21','09:00:00','11:00:00','Planifié',NULL,5,44),(45,'2026-01-22','09:00:00','11:00:00','Planifié',NULL,5,45),(46,'2026-01-23','09:00:00','11:00:00','Planifié',NULL,5,46),(47,'2026-06-17','09:00:00','11:00:00','Planifié',NULL,6,47),(48,'2026-06-18','09:00:00','11:00:00','Planifié',NULL,6,48),(49,'2026-06-19','09:00:00','11:00:00','Planifié',NULL,6,49);
/*!40000 ALTER TABLE `Examen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Filiere`
--

DROP TABLE IF EXISTS `Filiere`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Filiere` (
  `IDFILIERE` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(150) NOT NULL,
  `code` varchar(20) NOT NULL,
  `IDCYCLE` int NOT NULL,
  PRIMARY KEY (`IDFILIERE`),
  UNIQUE KEY `code` (`code`),
  KEY `IDCYCLE` (`IDCYCLE`),
  CONSTRAINT `Filiere_ibfk_1` FOREIGN KEY (`IDCYCLE`) REFERENCES `Cycle` (`IDCYCLE`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Filiere`
--

LOCK TABLES `Filiere` WRITE;
/*!40000 ALTER TABLE `Filiere` DISABLE KEYS */;
INSERT INTO `Filiere` VALUES (1,'Informatique','LIN',1),(2,'Mathematiques Appliquees','LMA',1),(3,'Electronique et Systemes','LES',1),(4,'Genie Logiciel','MGL',2),(5,'Securite des Systemes Embarques','MSE',2),(6,'Data Science et IA','MDS',2),(7,'Doctorat en Informatique','DIN',3),(8,'Doctorat en Sciences de lIngenieur','DSI',3);
/*!40000 ALTER TABLE `Filiere` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Gere`
--

DROP TABLE IF EXISTS `Gere`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Gere` (
  `IDUSER` int NOT NULL,
  `IDADMIN` int NOT NULL,
  PRIMARY KEY (`IDUSER`,`IDADMIN`),
  KEY `IDADMIN` (`IDADMIN`),
  CONSTRAINT `Gere_ibfk_1` FOREIGN KEY (`IDUSER`) REFERENCES `Utilisateur` (`IDUSER`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Gere_ibfk_2` FOREIGN KEY (`IDADMIN`) REFERENCES `Administrateur` (`IDADMIN`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Gere`
--

LOCK TABLES `Gere` WRITE;
/*!40000 ALTER TABLE `Gere` DISABLE KEYS */;
INSERT INTO `Gere` VALUES (4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,1),(12,1),(13,1),(24,1),(25,1),(26,1),(27,1),(28,1),(29,1),(30,1),(31,1),(32,1),(33,1),(34,1),(35,1),(36,1),(37,1),(38,1),(39,1),(40,1),(41,1),(42,1),(43,1),(44,1),(45,1),(46,1),(47,1),(48,1),(49,1),(50,1),(51,1),(52,1),(53,1),(54,1),(55,1),(56,1),(57,1),(58,1),(59,1),(60,1),(61,1),(62,1),(63,1),(64,1),(65,1),(66,1),(67,1),(68,1),(69,1),(70,1),(71,1),(14,2),(15,2),(16,2),(17,2),(18,2),(72,2),(73,2),(74,2),(75,2),(76,2),(77,2),(78,2),(79,2),(80,2),(81,2),(82,2),(83,2),(84,2),(85,2),(86,2),(87,2),(88,2),(89,2),(90,2),(91,2),(92,2),(93,2),(94,2),(95,2),(96,2),(97,2),(98,2),(99,2),(100,2),(101,2),(102,2),(103,2),(104,2),(105,2),(106,2),(107,2),(108,2),(109,2),(110,2),(111,2),(112,2),(113,2),(19,3),(20,3),(21,3),(22,3),(23,3),(114,3),(115,3),(116,3),(117,3),(118,3),(119,3),(120,3),(121,3),(122,3),(123,3);
/*!40000 ALTER TABLE `Gere` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Inscription`
--

DROP TABLE IF EXISTS `Inscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Inscription` (
  `IDETUD` int NOT NULL,
  `IDFILIERE` int NOT NULL,
  `IDANNEE` int NOT NULL,
  PRIMARY KEY (`IDETUD`,`IDFILIERE`,`IDANNEE`),
  KEY `IDFILIERE` (`IDFILIERE`),
  KEY `IDANNEE` (`IDANNEE`),
  CONSTRAINT `Inscription_ibfk_1` FOREIGN KEY (`IDETUD`) REFERENCES `Etudiant` (`IDETUD`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Inscription_ibfk_2` FOREIGN KEY (`IDFILIERE`) REFERENCES `Filiere` (`IDFILIERE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Inscription_ibfk_3` FOREIGN KEY (`IDANNEE`) REFERENCES `Anneeuniv` (`IDANNEE`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Inscription`
--

LOCK TABLES `Inscription` WRITE;
/*!40000 ALTER TABLE `Inscription` DISABLE KEYS */;
INSERT INTO `Inscription` VALUES (1,1,1),(2,1,1),(3,1,1),(4,1,1),(5,1,1),(6,1,1),(7,1,1),(8,1,1),(9,1,2),(10,1,2),(11,1,2),(12,1,2),(13,1,2),(14,1,2),(15,1,2),(16,1,2),(17,2,1),(18,2,1),(19,2,1),(20,2,1),(21,2,1),(22,2,1),(23,2,1),(24,2,1),(25,2,2),(26,2,2),(27,2,2),(28,2,2),(29,2,2),(30,2,2),(31,2,2),(32,2,2),(33,3,1),(34,3,1),(35,3,1),(36,3,1),(37,3,1),(38,3,1),(39,3,1),(40,3,1),(41,3,2),(42,3,2),(43,3,2),(44,3,2),(45,3,2),(46,3,2),(47,3,2),(48,3,2),(49,4,1),(50,4,1),(51,4,1),(52,4,1),(53,4,1),(54,4,1),(55,4,1),(56,4,2),(57,4,2),(58,4,2),(59,4,2),(60,4,2),(61,4,2),(62,4,2),(63,5,1),(64,5,1),(65,5,1),(66,5,1),(67,5,1),(68,5,1),(69,5,1),(70,5,2),(71,5,2),(72,5,2),(73,5,2),(74,5,2),(75,5,2),(76,5,2),(77,6,1),(78,6,1),(79,6,1),(80,6,1),(81,6,1),(82,6,1),(83,6,1),(84,6,2),(85,6,2),(86,6,2),(87,6,2),(88,6,2),(89,6,2),(90,6,2),(91,7,1),(92,7,1),(93,7,1),(94,7,2),(95,7,2),(96,8,1),(97,8,1),(98,8,1),(99,8,2),(100,8,2);
/*!40000 ALTER TABLE `Inscription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Lire`
--

DROP TABLE IF EXISTS `Lire`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Lire` (
  `IDANNONCE` int NOT NULL,
  `IDETUD` int NOT NULL,
  PRIMARY KEY (`IDANNONCE`,`IDETUD`),
  KEY `IDETUD` (`IDETUD`),
  CONSTRAINT `Lire_ibfk_1` FOREIGN KEY (`IDANNONCE`) REFERENCES `Annonce` (`IDANNONCE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Lire_ibfk_2` FOREIGN KEY (`IDETUD`) REFERENCES `Etudiant` (`IDETUD`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Lire`
--

LOCK TABLES `Lire` WRITE;
/*!40000 ALTER TABLE `Lire` DISABLE KEYS */;
INSERT INTO `Lire` VALUES (1,1),(2,1),(1,2),(2,2),(1,3),(2,3),(1,4),(2,4),(1,5),(2,5),(1,6),(2,6),(1,7),(2,7),(1,8),(2,8),(1,9),(2,9),(1,10),(2,10),(1,11),(2,11),(1,12),(2,12),(1,13),(2,13),(1,14),(2,14),(1,15),(2,15),(1,16),(2,16),(1,17),(2,17),(1,18),(2,18),(1,19),(2,19),(1,20),(2,20),(1,21),(2,21),(1,22),(2,22),(1,23),(2,23),(1,24),(2,24),(1,25),(2,25),(1,26),(2,26),(1,27),(2,27),(1,28),(2,28),(1,29),(2,29),(1,30),(2,30),(1,31),(2,31),(1,32),(2,32),(1,33),(2,33),(1,34),(2,34),(1,35),(2,35),(1,36),(2,36),(1,37),(2,37),(1,38),(2,38),(1,39),(2,39),(1,40),(2,40),(1,41),(1,42),(1,43),(1,44),(1,45),(1,46),(1,47),(1,48),(1,49),(3,49),(1,50),(3,50),(1,51),(3,51),(1,52),(3,52),(1,53),(3,53),(1,54),(3,54),(1,55),(3,55),(1,56),(3,56),(1,57),(3,57),(1,58),(3,58),(1,59),(3,59),(1,60),(3,60),(1,61),(3,61),(1,62),(3,62),(1,63),(3,63),(1,64),(3,64),(1,65),(3,65),(1,66),(3,66),(1,67),(3,67),(1,68),(3,68),(1,69),(3,69),(1,70),(3,70),(1,71),(3,71),(1,72),(3,72),(1,73),(3,73),(1,74),(3,74),(1,75),(3,75),(3,76),(3,77),(3,78),(3,79),(3,80),(3,81),(3,82),(3,83),(3,84),(3,85),(3,86),(3,87),(3,88),(3,89),(3,90),(3,91),(3,92),(3,93),(3,94),(3,95),(3,96),(3,97),(3,98),(3,99),(3,100);
/*!40000 ALTER TABLE `Lire` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Module`
--

DROP TABLE IF EXISTS `Module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Module` (
  `IDMODULE` int NOT NULL AUTO_INCREMENT,
  `code_mdl` varchar(20) NOT NULL,
  `intitule` varchar(150) NOT NULL,
  `volume_horaire` int NOT NULL,
  `IDSEMESTRE` int NOT NULL,
  PRIMARY KEY (`IDMODULE`),
  UNIQUE KEY `code_mdl` (`code_mdl`),
  KEY `IDSEMESTRE` (`IDSEMESTRE`),
  CONSTRAINT `Module_ibfk_1` FOREIGN KEY (`IDSEMESTRE`) REFERENCES `Semestre` (`IDSEMESTRE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Module_chk_1` CHECK ((`volume_horaire` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Module`
--

LOCK TABLES `Module` WRITE;
/*!40000 ALTER TABLE `Module` DISABLE KEYS */;
INSERT INTO `Module` VALUES (1,'LIN101','Algorithmique et Programmation',42,1),(2,'LIN202','Architecture des Ordinateurs',56,2),(3,'LIN303','Systemes d\'Exploitation',42,3),(4,'LIN504','Bases de Donnees',56,5),(5,'LIN605','Reseaux Informatiques',42,6),(6,'LMA101','Analyse',42,7),(7,'LMA202','Algebre Lineaire',56,8),(8,'LMA303','Probabilites',42,9),(9,'LMA504','Statistique Descriptive',56,11),(10,'LMA605','Analyse Numerique',42,12),(11,'LES101','Electronique Numerique',42,13),(12,'LES202','Electronique Analogique',56,14),(13,'LES303','Microprocesseurs',42,15),(14,'LES504','Theorie du Signal',56,17),(15,'LES605','Systemes Embarques',42,18),(16,'MGL101','Architecture Logicielle',42,19),(17,'MGL202','Methodes Agiles',56,20),(18,'MGL303','Tests et Qualite Logicielle',42,21),(19,'MGL304','Cloud et DevOps',56,21),(20,'MGL405','Conception Orientee Objet',42,22),(21,'MSE101','Systemes Embarques Avances',42,23),(22,'MSE202','Securite des Systemes Embarques',56,24),(23,'MSE303','Cryptographie Appliquee',42,25),(24,'MSE304','Systemes Temps Reel',56,25),(25,'MSE405','Architecture des Processeurs',42,26),(26,'MDS101','Apprentissage Automatique',42,27),(27,'MDS202','Deep Learning',56,28),(28,'MDS303','Big Data',42,29),(29,'MDS304','Fouille de Donnees',56,29),(30,'MDS405','Visualisation de Donnees',42,30),(31,'LIN102','Mathematiques Discretes',40,1),(32,'LIN103','Logique et Structures',40,1),(33,'LIN104','Introduction au Developpement Web',50,1),(34,'LIN203','Programmation en C',50,2),(35,'LIN204','Bases de Donnees Avancees',45,2),(36,'LIN205','Developpement Web',50,2),(37,'LIN304','Programmation Java',50,3),(38,'LIN305','Modelisation UML',40,3),(39,'LIN306','Reseaux Informatiques Avances',45,3),(40,'LIN401','Genie Logiciel',50,4),(41,'LIN402','Developpement avec PHP et Laravel',50,4),(42,'LIN403','SQL Avance',40,4),(43,'LIN404','Securite Informatique',45,4),(44,'LIN505','Cloud Computing',45,5),(45,'LIN506','Intelligence Artificielle',50,5),(46,'LIN507','DevOps',40,5),(47,'LIN606','Securite des Systemes',45,6),(48,'LIN607','Projet Informatique',60,6),(49,'LIN608','Administration des Systemes',45,6);
/*!40000 ALTER TABLE `Module` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Note`
--

DROP TABLE IF EXISTS `Note`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Note` (
  `IDNOTE` int NOT NULL AUTO_INCREMENT,
  `valeur` decimal(4,2) NOT NULL,
  `date_saisie` date DEFAULT (curdate()),
  `IDENSG` int NOT NULL,
  PRIMARY KEY (`IDNOTE`),
  KEY `IDENSG` (`IDENSG`),
  CONSTRAINT `Note_ibfk_1` FOREIGN KEY (`IDENSG`) REFERENCES `Enseignant` (`IDENSG`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Note_chk_1` CHECK ((`valeur` between 0 and 20))
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Note`
--

LOCK TABLES `Note` WRITE;
/*!40000 ALTER TABLE `Note` DISABLE KEYS */;
INSERT INTO `Note` VALUES (1,17.00,'2026-11-20',5),(2,12.00,'2026-11-20',5),(3,15.25,'2026-11-20',5),(4,12.00,'2026-11-20',5),(5,15.00,'2026-11-21',11),(6,17.25,'2026-11-21',11),(7,10.00,'2026-11-21',11),(8,10.00,'2026-11-21',11),(9,14.00,'2026-11-21',11),(10,12.00,'2026-11-21',11),(11,15.50,'2026-11-21',11),(12,15.50,'2026-11-28',20),(13,12.00,'2026-11-28',20),(14,16.00,'2026-11-28',20),(15,10.25,'2026-11-28',20),(16,8.75,'2026-11-28',20),(17,13.00,'2026-11-28',20),(18,10.50,'2026-11-28',20);
/*!40000 ALTER TABLE `Note` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `NoteEtudiant`
--

DROP TABLE IF EXISTS `NoteEtudiant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NoteEtudiant` (
  `IDETUD` int NOT NULL,
  `IDEXAMEN` int NOT NULL,
  `IDNOTE` int NOT NULL,
  PRIMARY KEY (`IDETUD`,`IDEXAMEN`),
  UNIQUE KEY `noteetudiant_idnote_unique` (`IDNOTE`),
  KEY `noteetudiant_idexamen_foreign` (`IDEXAMEN`),
  CONSTRAINT `noteetudiant_idetud_foreign` FOREIGN KEY (`IDETUD`) REFERENCES `Etudiant` (`IDETUD`) ON DELETE RESTRICT,
  CONSTRAINT `noteetudiant_idexamen_foreign` FOREIGN KEY (`IDEXAMEN`) REFERENCES `Examen` (`IDEXAMEN`) ON DELETE RESTRICT,
  CONSTRAINT `noteetudiant_idnote_foreign` FOREIGN KEY (`IDNOTE`) REFERENCES `Note` (`IDNOTE`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `NoteEtudiant`
--

LOCK TABLES `NoteEtudiant` WRITE;
/*!40000 ALTER TABLE `NoteEtudiant` DISABLE KEYS */;
INSERT INTO `NoteEtudiant` VALUES (46,15,1),(48,15,2),(47,15,3),(9,5,4),(86,26,5),(84,26,6),(87,26,7),(88,26,8),(90,26,9),(89,26,10),(85,26,11),(71,25,12),(76,25,13),(72,25,14),(73,25,15),(74,25,16),(75,25,17),(70,25,18);
/*!40000 ALTER TABLE `NoteEtudiant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Pfe`
--

DROP TABLE IF EXISTS `Pfe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Pfe` (
  `IDPFE` int NOT NULL AUTO_INCREMENT,
  `date_affec` date DEFAULT (curdate()),
  `IDSUJET` int NOT NULL,
  `IDENSG` int NOT NULL,
  `IDNOTE` int DEFAULT NULL,
  PRIMARY KEY (`IDPFE`),
  UNIQUE KEY `IDSUJET` (`IDSUJET`),
  UNIQUE KEY `IDNOTE` (`IDNOTE`),
  KEY `IDENSG` (`IDENSG`),
  CONSTRAINT `Pfe_ibfk_1` FOREIGN KEY (`IDSUJET`) REFERENCES `Sujetpfe` (`IDSUJET`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Pfe_ibfk_2` FOREIGN KEY (`IDENSG`) REFERENCES `Enseignant` (`IDENSG`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Pfe_ibfk_3` FOREIGN KEY (`IDNOTE`) REFERENCES `Note` (`IDNOTE`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Pfe`
--

LOCK TABLES `Pfe` WRITE;
/*!40000 ALTER TABLE `Pfe` DISABLE KEYS */;
INSERT INTO `Pfe` VALUES (1,'2026-02-15',1,11,NULL),(2,'2026-02-15',2,11,NULL),(3,'2026-02-15',4,12,NULL),(4,'2026-02-15',5,12,NULL),(5,'2026-02-15',7,13,NULL),(6,'2026-02-15',8,13,NULL),(7,'2026-02-15',10,14,NULL),(8,'2026-02-15',11,14,NULL),(9,'2026-02-15',12,14,NULL),(10,'2026-02-15',13,15,NULL),(11,'2026-02-15',14,15,NULL),(12,'2026-02-15',15,15,NULL),(13,'2026-10-15',16,16,NULL),(14,'2026-10-15',17,16,NULL),(15,'2026-10-15',19,17,NULL),(16,'2026-10-15',20,17,NULL),(17,'2026-10-15',22,18,NULL),(18,'2026-10-15',23,18,NULL),(19,'2026-10-15',25,19,NULL),(20,'2026-10-15',26,19,NULL),(21,'2026-10-15',27,19,NULL),(22,'2026-10-15',28,20,NULL),(23,'2026-10-15',29,20,NULL),(24,'2026-10-15',30,20,NULL);
/*!40000 ALTER TABLE `Pfe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Presence`
--

DROP TABLE IF EXISTS `Presence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Presence` (
  `IDETUD` int NOT NULL,
  `IDEXAMEN` int NOT NULL,
  `statut` char(20) NOT NULL,
  PRIMARY KEY (`IDETUD`,`IDEXAMEN`),
  KEY `IDEXAMEN` (`IDEXAMEN`),
  CONSTRAINT `Presence_ibfk_1` FOREIGN KEY (`IDETUD`) REFERENCES `Etudiant` (`IDETUD`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Presence_ibfk_2` FOREIGN KEY (`IDEXAMEN`) REFERENCES `Examen` (`IDEXAMEN`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Presence_chk_1` CHECK ((`statut` in (_utf8mb4'present',_utf8mb4'absent',_utf8mb4'absent_justifie')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Presence`
--

LOCK TABLES `Presence` WRITE;
/*!40000 ALTER TABLE `Presence` DISABLE KEYS */;
/*!40000 ALTER TABLE `Presence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Reclamation`
--

DROP TABLE IF EXISTS `Reclamation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Reclamation` (
  `IDRECLAMATION` int NOT NULL AUTO_INCREMENT,
  `objet` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `statut` char(15) NOT NULL DEFAULT 'en_attente',
  `reponse` text,
  `date_reclamation` date DEFAULT (curdate()),
  `IDETUD` int NOT NULL,
  `IDADMIN` int DEFAULT NULL,
  PRIMARY KEY (`IDRECLAMATION`),
  KEY `IDETUD` (`IDETUD`),
  KEY `IDADMIN` (`IDADMIN`),
  CONSTRAINT `Reclamation_ibfk_1` FOREIGN KEY (`IDETUD`) REFERENCES `Etudiant` (`IDETUD`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Reclamation_ibfk_2` FOREIGN KEY (`IDADMIN`) REFERENCES `Administrateur` (`IDADMIN`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `Reclamation_chk_1` CHECK ((`statut` in (_utf8mb4'en_attente',_utf8mb4'en_cours',_utf8mb4'traitee',_utf8mb4'rejetee')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Reclamation`
--

LOCK TABLES `Reclamation` WRITE;
/*!40000 ALTER TABLE `Reclamation` DISABLE KEYS */;
INSERT INTO `Reclamation` VALUES (1,'Erreur sur ma convocation','Mon nom est mal orthographie sur la convocation.','traitee','Correction effectuee.','2026-11-02',12,1),(2,'Acces au cours impossible','Je ne parviens pas a telecharger le TD 3 du module LIN101.','en_cours',NULL,'2026-11-02',27,1),(3,'Changement de salle','Je souhaite etre place dans une salle adaptee a ma situation.','en_attente',NULL,'2026-11-02',40,NULL),(4,'Demande de justificatif','Besoin d\'une attestation d\'inscription.','traitee','Attestation disponible au secretariat.','2026-11-02',55,2),(5,'Doublon de candidature PFE','Une de mes candidatures apparait deux fois.','rejetee','Aucun doublon constate.','2026-11-02',95,3);
/*!40000 ALTER TABLE `Reclamation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Salle`
--

DROP TABLE IF EXISTS `Salle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Salle` (
  `IDSALLE` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `type_salle` char(10) NOT NULL,
  PRIMARY KEY (`IDSALLE`),
  CONSTRAINT `Salle_chk_1` CHECK ((`type_salle` in (_utf8mb4'amphi',_utf8mb4'salle')))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Salle`
--

LOCK TABLES `Salle` WRITE;
/*!40000 ALTER TABLE `Salle` DISABLE KEYS */;
INSERT INTO `Salle` VALUES (1,'Amphi A','amphi'),(2,'Amphi B','amphi'),(3,'Amphi C','amphi'),(4,'Salle 101','salle'),(5,'Salle 102','salle'),(6,'Salle 103','salle'),(7,'Salle 104','salle'),(8,'Salle 105','salle'),(9,'Salle 106','salle'),(10,'Salle 107','salle'),(11,'Salle 108','salle'),(12,'Salle 109','salle'),(13,'Salle 110','salle');
/*!40000 ALTER TABLE `Salle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Semestre`
--

DROP TABLE IF EXISTS `Semestre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Semestre` (
  `IDSEMESTRE` int NOT NULL AUTO_INCREMENT,
  `libelle` char(2) NOT NULL,
  `IDFILIERE` int NOT NULL,
  PRIMARY KEY (`IDSEMESTRE`),
  UNIQUE KEY `libelle` (`libelle`,`IDFILIERE`),
  KEY `IDFILIERE` (`IDFILIERE`),
  CONSTRAINT `Semestre_ibfk_1` FOREIGN KEY (`IDFILIERE`) REFERENCES `Filiere` (`IDFILIERE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Semestre_chk_1` CHECK ((`libelle` in (_utf8mb4'S1',_utf8mb4'S2',_utf8mb4'S3',_utf8mb4'S4',_utf8mb4'S5',_utf8mb4'S6')))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Semestre`
--

LOCK TABLES `Semestre` WRITE;
/*!40000 ALTER TABLE `Semestre` DISABLE KEYS */;
INSERT INTO `Semestre` VALUES (1,'S1',1),(7,'S1',2),(13,'S1',3),(19,'S1',4),(23,'S1',5),(27,'S1',6),(2,'S2',1),(8,'S2',2),(14,'S2',3),(20,'S2',4),(24,'S2',5),(28,'S2',6),(3,'S3',1),(9,'S3',2),(15,'S3',3),(21,'S3',4),(25,'S3',5),(29,'S3',6),(4,'S4',1),(10,'S4',2),(16,'S4',3),(22,'S4',4),(26,'S4',5),(30,'S4',6),(5,'S5',1),(11,'S5',2),(17,'S5',3),(6,'S6',1),(12,'S6',2),(18,'S6',3);
/*!40000 ALTER TABLE `Semestre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Sessionexamen`
--

DROP TABLE IF EXISTS `Sessionexamen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Sessionexamen` (
  `IDSX` int NOT NULL AUTO_INCREMENT,
  `date_debut` date DEFAULT NULL,
  `date_fin` date DEFAULT NULL,
  `IDSEMESTRE` int NOT NULL,
  `IDANNEE` int NOT NULL,
  `type_session` varchar(20) NOT NULL,
  PRIMARY KEY (`IDSX`),
  UNIQUE KEY `uq_session_semestre_annee_type` (`IDSEMESTRE`,`IDANNEE`,`type_session`),
  KEY `IDANNEE` (`IDANNEE`),
  CONSTRAINT `Sessionexamen_ibfk_1` FOREIGN KEY (`IDSEMESTRE`) REFERENCES `Semestre` (`IDSEMESTRE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Sessionexamen_ibfk_2` FOREIGN KEY (`IDANNEE`) REFERENCES `Anneeuniv` (`IDANNEE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Sessionexamen_chk_1` CHECK ((`date_fin` > `date_debut`))
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Sessionexamen`
--

LOCK TABLES `Sessionexamen` WRITE;
/*!40000 ALTER TABLE `Sessionexamen` DISABLE KEYS */;
INSERT INTO `Sessionexamen` VALUES (1,'2026-01-12','2026-01-30',1,1,'Normale'),(2,'2026-06-08','2026-06-26',2,1,'Normale'),(3,'2026-01-12','2026-01-30',3,1,'Normale'),(4,'2026-06-08','2026-06-26',4,1,'Normale'),(5,'2026-01-12','2026-01-30',5,1,'Normale'),(6,'2026-06-08','2026-06-26',6,1,'Normale'),(7,'2026-01-12','2026-01-30',7,1,'Normale'),(8,'2026-06-08','2026-06-26',8,1,'Normale'),(9,'2026-01-12','2026-01-30',9,1,'Normale'),(10,'2026-06-08','2026-06-26',10,1,'Normale'),(11,'2026-01-12','2026-01-30',11,1,'Normale'),(12,'2026-06-08','2026-06-26',12,1,'Normale'),(13,'2026-01-12','2026-01-30',13,1,'Normale'),(14,'2026-06-08','2026-06-26',14,1,'Normale'),(15,'2026-01-12','2026-01-30',15,1,'Normale'),(16,'2026-06-08','2026-06-26',16,1,'Normale'),(17,'2026-01-12','2026-01-30',17,1,'Normale'),(18,'2026-06-08','2026-06-26',18,1,'Normale'),(19,'2026-01-12','2026-01-30',19,1,'Normale'),(20,'2026-06-08','2026-06-26',20,1,'Normale'),(21,'2026-01-12','2026-01-30',21,1,'Normale'),(22,'2026-06-08','2026-06-26',22,1,'Normale'),(23,'2026-01-12','2026-01-30',23,1,'Normale'),(24,'2026-06-08','2026-06-26',24,1,'Normale'),(25,'2026-01-12','2026-01-30',25,1,'Normale'),(26,'2026-06-08','2026-06-26',26,1,'Normale'),(27,'2026-01-12','2026-01-30',27,1,'Normale'),(28,'2026-06-08','2026-06-26',28,1,'Normale'),(29,'2026-01-12','2026-01-30',29,1,'Normale'),(30,'2026-06-08','2026-06-26',30,1,'Normale'),(31,'2027-01-11','2027-01-29',1,2,'Normale'),(32,'2027-06-07','2027-06-25',2,2,'Normale'),(33,'2027-01-11','2027-01-29',3,2,'Normale'),(34,'2027-06-07','2027-06-25',4,2,'Normale'),(35,'2027-01-11','2027-01-29',5,2,'Normale'),(36,'2027-06-07','2027-06-25',6,2,'Normale'),(37,'2027-01-11','2027-01-29',7,2,'Normale'),(38,'2027-06-07','2027-06-25',8,2,'Normale'),(39,'2027-01-11','2027-01-29',9,2,'Normale'),(40,'2027-06-07','2027-06-25',10,2,'Normale'),(41,'2027-01-11','2027-01-29',11,2,'Normale'),(42,'2027-06-07','2027-06-25',12,2,'Normale'),(43,'2027-01-11','2027-01-29',13,2,'Normale'),(44,'2027-06-07','2027-06-25',14,2,'Normale'),(45,'2027-01-11','2027-01-29',15,2,'Normale'),(46,'2027-06-07','2027-06-25',16,2,'Normale'),(47,'2027-01-11','2027-01-29',17,2,'Normale'),(48,'2027-06-07','2027-06-25',18,2,'Normale'),(49,'2027-01-11','2027-01-29',19,2,'Normale'),(50,'2027-06-07','2027-06-25',20,2,'Normale'),(51,'2027-01-11','2027-01-29',21,2,'Normale'),(52,'2027-06-07','2027-06-25',22,2,'Normale'),(53,'2027-01-11','2027-01-29',23,2,'Normale'),(54,'2027-06-07','2027-06-25',24,2,'Normale'),(55,'2027-01-11','2027-01-29',25,2,'Normale'),(56,'2027-06-07','2027-06-25',26,2,'Normale'),(57,'2027-01-11','2027-01-29',27,2,'Normale'),(58,'2027-06-07','2027-06-25',28,2,'Normale'),(59,'2027-01-11','2027-01-29',29,2,'Normale'),(60,'2027-06-07','2027-06-25',30,2,'Normale'),(61,NULL,NULL,1,1,'Rattrapage'),(62,NULL,NULL,1,2,'Rattrapage'),(63,NULL,NULL,2,1,'Rattrapage'),(64,NULL,NULL,2,2,'Rattrapage'),(65,NULL,NULL,3,1,'Rattrapage'),(66,NULL,NULL,3,2,'Rattrapage'),(67,NULL,NULL,4,1,'Rattrapage'),(68,NULL,NULL,4,2,'Rattrapage'),(69,NULL,NULL,5,1,'Rattrapage'),(70,NULL,NULL,5,2,'Rattrapage'),(71,NULL,NULL,6,1,'Rattrapage'),(72,NULL,NULL,6,2,'Rattrapage'),(73,NULL,NULL,7,1,'Rattrapage'),(74,NULL,NULL,7,2,'Rattrapage'),(75,NULL,NULL,8,1,'Rattrapage'),(76,NULL,NULL,8,2,'Rattrapage'),(77,NULL,NULL,9,1,'Rattrapage'),(78,NULL,NULL,9,2,'Rattrapage'),(79,NULL,NULL,10,1,'Rattrapage'),(80,NULL,NULL,10,2,'Rattrapage'),(81,NULL,NULL,11,1,'Rattrapage'),(82,NULL,NULL,11,2,'Rattrapage'),(83,NULL,NULL,12,1,'Rattrapage'),(84,NULL,NULL,12,2,'Rattrapage'),(85,NULL,NULL,13,1,'Rattrapage'),(86,NULL,NULL,13,2,'Rattrapage'),(87,NULL,NULL,14,1,'Rattrapage'),(88,NULL,NULL,14,2,'Rattrapage'),(89,NULL,NULL,15,1,'Rattrapage'),(90,NULL,NULL,15,2,'Rattrapage'),(91,NULL,NULL,16,1,'Rattrapage'),(92,NULL,NULL,16,2,'Rattrapage'),(93,NULL,NULL,17,1,'Rattrapage'),(94,NULL,NULL,17,2,'Rattrapage'),(95,NULL,NULL,18,1,'Rattrapage'),(96,NULL,NULL,18,2,'Rattrapage'),(97,NULL,NULL,19,1,'Rattrapage'),(98,NULL,NULL,19,2,'Rattrapage'),(99,NULL,NULL,20,1,'Rattrapage'),(100,NULL,NULL,20,2,'Rattrapage'),(101,NULL,NULL,21,1,'Rattrapage'),(102,NULL,NULL,21,2,'Rattrapage'),(103,NULL,NULL,22,1,'Rattrapage'),(104,NULL,NULL,22,2,'Rattrapage'),(105,NULL,NULL,23,1,'Rattrapage'),(106,NULL,NULL,23,2,'Rattrapage'),(107,NULL,NULL,24,1,'Rattrapage'),(108,NULL,NULL,24,2,'Rattrapage'),(109,NULL,NULL,25,1,'Rattrapage'),(110,NULL,NULL,25,2,'Rattrapage'),(111,NULL,NULL,26,1,'Rattrapage'),(112,NULL,NULL,26,2,'Rattrapage'),(113,NULL,NULL,27,1,'Rattrapage'),(114,NULL,NULL,27,2,'Rattrapage'),(115,NULL,NULL,28,1,'Rattrapage'),(116,NULL,NULL,28,2,'Rattrapage'),(117,NULL,NULL,29,1,'Rattrapage'),(118,NULL,NULL,29,2,'Rattrapage'),(119,NULL,NULL,30,1,'Rattrapage'),(120,NULL,NULL,30,2,'Rattrapage');
/*!40000 ALTER TABLE `Sessionexamen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Sujetpfe`
--

DROP TABLE IF EXISTS `Sujetpfe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Sujetpfe` (
  `IDSUJET` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(255) NOT NULL,
  `description_spfe` text,
  `statut` char(10) NOT NULL DEFAULT 'propose',
  `IDENSG` int NOT NULL,
  `IDANNEE` int NOT NULL,
  PRIMARY KEY (`IDSUJET`),
  KEY `IDENSG` (`IDENSG`),
  KEY `IDANNEE` (`IDANNEE`),
  CONSTRAINT `Sujetpfe_ibfk_1` FOREIGN KEY (`IDENSG`) REFERENCES `Enseignant` (`IDENSG`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Sujetpfe_ibfk_2` FOREIGN KEY (`IDANNEE`) REFERENCES `Anneeuniv` (`IDANNEE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Sujetpfe_chk_1` CHECK ((`statut` in (_utf8mb4'propose',_utf8mb4'affecte')))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Sujetpfe`
--

LOCK TABLES `Sujetpfe` WRITE;
/*!40000 ALTER TABLE `Sujetpfe` DISABLE KEYS */;
INSERT INTO `Sujetpfe` VALUES (1,'Detection d\'intrusions sur reseaux IoT par apprentissage automatique',NULL,'affecte',11,1),(2,'Plateforme web de gestion de stages universitaires',NULL,'affecte',11,1),(3,'Application mobile de suivi des presences',NULL,'propose',11,1),(4,'Securisation du demarrage d\'un microcontrolleur (secure boot)',NULL,'affecte',12,1),(5,'Analyse d\'attaques par canaux auxiliaires sur ESP32',NULL,'affecte',12,1),(6,'Passerelle LoRa pour l\'agriculture intelligente',NULL,'propose',12,1),(7,'Chiffrement leger pour objets connectes',NULL,'affecte',13,1),(8,'Implementation de AES sur FPGA',NULL,'affecte',13,1),(9,'Tableau de bord de supervision de capteurs en temps reel',NULL,'propose',13,1),(10,'Classification d\'images medicales par deep learning',NULL,'affecte',14,1),(11,'Systeme de recommandation de cours',NULL,'affecte',14,1),(12,'Chatbot universitaire base sur un modele de langage',NULL,'affecte',14,1),(13,'Pipeline Big Data pour l\'analyse de logs',NULL,'affecte',15,1),(14,'Detection de fraude bancaire par apprentissage supervise',NULL,'affecte',15,1),(15,'Visualisation interactive de donnees climatiques',NULL,'affecte',15,1),(16,'Systeme d\'exploitation temps reel pour drone',NULL,'affecte',16,2),(17,'Ordonnancement de taches sur microcontrolleur ARM',NULL,'affecte',16,2),(18,'Firmware OTA securise pour STM32',NULL,'propose',16,2),(19,'Reconnaissance faciale embarquee sur Raspberry Pi',NULL,'affecte',17,2),(20,'Detection d\'anomalies industrielles par vision par ordinateur',NULL,'affecte',17,2),(21,'Systeme de controle d\'acces par RFID securise',NULL,'propose',17,2),(22,'Maison intelligente basee sur MQTT',NULL,'affecte',18,2),(23,'Audit de securite d\'une application Laravel',NULL,'affecte',18,2),(24,'Architecture microservices pour une plateforme e-learning',NULL,'propose',18,2),(25,'Tests automatises d\'une API REST',NULL,'affecte',19,2),(26,'Deploiement CI/CD avec Docker et GitHub Actions',NULL,'affecte',19,2),(27,'Reverse engineering d\'un firmware de camera IP',NULL,'affecte',19,2),(28,'Detection de malwares par analyse statique',NULL,'affecte',20,2),(29,'Prediction de la consommation energetique par reseaux de neurones',NULL,'affecte',20,2),(30,'Compteur electrique communicant securise',NULL,'affecte',20,2);
/*!40000 ALTER TABLE `Sujetpfe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Surveillance`
--

DROP TABLE IF EXISTS `Surveillance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Surveillance` (
  `IDENSG` int NOT NULL AUTO_INCREMENT,
  `IDEXAMEN` int NOT NULL,
  `IDSALLE` int NOT NULL,
  `statut` char(15) NOT NULL,
  PRIMARY KEY (`IDENSG`,`IDEXAMEN`,`IDSALLE`),
  KEY `IDEXAMEN` (`IDEXAMEN`),
  KEY `IDSALLE` (`IDSALLE`),
  CONSTRAINT `Surveillance_ibfk_1` FOREIGN KEY (`IDENSG`) REFERENCES `Enseignant` (`IDENSG`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Surveillance_ibfk_2` FOREIGN KEY (`IDEXAMEN`) REFERENCES `Examen` (`IDEXAMEN`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Surveillance_ibfk_3` FOREIGN KEY (`IDSALLE`) REFERENCES `Salle` (`IDSALLE`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `Surveillance_chk_1` CHECK ((`statut` in (_utf8mb4'responsable',_utf8mb4'surveillant')))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Surveillance`
--

LOCK TABLES `Surveillance` WRITE;
/*!40000 ALTER TABLE `Surveillance` DISABLE KEYS */;
INSERT INTO `Surveillance` VALUES (1,1,1,'responsable'),(1,7,3,'responsable'),(1,11,1,'surveillant'),(1,22,10,'surveillant'),(1,23,7,'surveillant'),(2,1,1,'surveillant'),(2,7,3,'surveillant'),(2,13,2,'responsable'),(2,23,7,'surveillant'),(2,25,11,'responsable'),(3,1,1,'surveillant'),(3,7,3,'surveillant'),(3,13,2,'surveillant'),(3,24,8,'responsable'),(3,25,11,'surveillant'),(4,3,2,'responsable'),(4,10,1,'responsable'),(4,13,2,'surveillant'),(4,24,8,'surveillant'),(4,25,11,'surveillant'),(5,3,2,'surveillant'),(5,10,1,'surveillant'),(5,14,3,'responsable'),(5,24,8,'surveillant'),(5,27,12,'responsable'),(6,3,2,'surveillant'),(6,10,1,'surveillant'),(6,14,3,'surveillant'),(6,26,9,'responsable'),(6,27,12,'surveillant'),(7,4,3,'responsable'),(7,12,2,'responsable'),(7,14,3,'surveillant'),(7,26,9,'surveillant'),(7,27,12,'surveillant'),(8,4,3,'surveillant'),(8,12,2,'surveillant'),(8,16,13,'responsable'),(8,26,9,'surveillant'),(8,30,13,'responsable'),(9,4,3,'surveillant'),(9,12,2,'surveillant'),(9,16,13,'surveillant'),(9,28,10,'responsable'),(9,30,13,'surveillant'),(10,6,1,'responsable'),(10,15,3,'responsable'),(10,16,13,'surveillant'),(10,28,10,'surveillant'),(10,30,13,'surveillant'),(11,6,1,'surveillant'),(11,15,3,'surveillant'),(11,18,4,'responsable'),(11,28,10,'surveillant'),(12,6,1,'surveillant'),(12,15,3,'surveillant'),(12,18,4,'surveillant'),(12,29,11,'responsable'),(13,8,2,'responsable'),(13,17,8,'responsable'),(13,18,4,'surveillant'),(13,29,11,'surveillant'),(14,8,2,'surveillant'),(14,17,8,'surveillant'),(14,19,5,'responsable'),(14,29,11,'surveillant'),(15,2,1,'responsable'),(15,8,2,'surveillant'),(15,17,8,'surveillant'),(15,19,5,'surveillant'),(16,2,1,'surveillant'),(16,9,3,'responsable'),(16,19,5,'surveillant'),(16,20,9,'responsable'),(17,2,1,'surveillant'),(17,9,3,'surveillant'),(17,20,9,'surveillant'),(17,21,6,'responsable'),(18,5,2,'responsable'),(18,9,3,'surveillant'),(18,20,9,'surveillant'),(18,21,6,'surveillant'),(19,5,2,'surveillant'),(19,11,1,'responsable'),(19,21,6,'surveillant'),(19,22,10,'responsable'),(20,5,2,'surveillant'),(20,11,1,'surveillant'),(20,22,10,'surveillant'),(20,23,7,'responsable');
/*!40000 ALTER TABLE `Surveillance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Utilisateur`
--

DROP TABLE IF EXISTS `Utilisateur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Utilisateur` (
  `IDUSER` int NOT NULL AUTO_INCREMENT,
  `nom` char(50) NOT NULL,
  `prenom` char(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `mtpasse` varchar(255) NOT NULL,
  `statut` char(10) NOT NULL DEFAULT 'actif',
  `date_creation` date DEFAULT (curdate()),
  `role` char(20) NOT NULL,
  PRIMARY KEY (`IDUSER`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `Utilisateur_chk_1` CHECK ((`statut` in (_utf8mb4'actif',_utf8mb4'inactif'))),
  CONSTRAINT `Utilisateur_chk_2` CHECK ((`role` in (_utf8mb4'Administrateur',_utf8mb4'Enseignant',_utf8mb4'Etudiant')))
) ENGINE=InnoDB AUTO_INCREMENT=124 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Utilisateur`
--

LOCK TABLES `Utilisateur` WRITE;
/*!40000 ALTER TABLE `Utilisateur` DISABLE KEYS */;
INSERT INTO `Utilisateur` VALUES (1,'El Mansouri','Karima','karima.elmansouri@unigest.ma','$2y$12$8Q8MrJQhB/KYdBWFn6OaSeobcuJpcQk3uF4Ruj5GIk8UHrkSvxeHW','actif','2026-11-02','Administrateur'),(2,'Bouazza','Driss','driss.bouazza@unigest.ma','$2y$12$TBXb9mbWo0HgvWnpnU6YSevQ2ptLo6gM5f3W93wvKuFrfqC62TMBC','actif','2026-11-02','Administrateur'),(3,'Lahrichi','Nadia','nadia.lahrichi@unigest.ma','$2y$12$Xl4pukfc0cCyNqTSM3esEuBp9QX1sseGgn/2xtoSrM.9UfYbkq2Pu','actif','2026-11-02','Administrateur'),(4,'Lamrani','Soufiane','soufiane.lamrani@unigest.ma','$2y$12$SQPCloOUhUCoaLj/7TRiTuBjSMlAGdxrJ5I2V5nbX3tXCJTlgdJW2','actif','2026-11-02','Enseignant'),(5,'Zahraoui','Asmae','asmae.zahraoui@unigest.ma','$2y$12$/D88lD8HQNQAaqj8AKJk2uCrsU3qZXptx/DKdGsxGTNaWYaZJL1mG','actif','2026-11-02','Enseignant'),(6,'Benjelloun','Reda','reda.benjelloun@unigest.ma','$2y$12$sTaZN2bn/YFRzBV2C.3T.u9Rl2gwl2Vyuhu50AFB6k//G/mdmNsjO','actif','2026-11-02','Enseignant'),(7,'Rahmouni','Kenza','kenza.rahmouni@unigest.ma','$2y$12$zsYGskaclbNXczN3NmQ9ZedEwfKEyntTDilY.RUGt70P9RspKIb5m','actif','2026-11-02','Enseignant'),(8,'Tahiri','Najat','najat.tahiri@unigest.ma','$2y$12$aVvjb1B.0EX6Fq8hr4zKSONuvtNQ1HNfbS28luXNE.mLYTve01nGK','actif','2026-11-02','Enseignant'),(9,'Daoudi','Samira','samira.daoudi@unigest.ma','$2y$12$1D22USTkpSkY6GpDQ4ezHOBGC8e4yo.XFwktpQU8Ac/HJp5IlmJv2','actif','2026-11-02','Enseignant'),(10,'Filali','Soukaina','soukaina.filali@unigest.ma','$2y$12$LddC5Iyv1yH22SNOo0nxk.8dya5sYdnKXOVFC05B8ZrHf8bViU8m6','actif','2026-11-02','Enseignant'),(11,'Chraibi','Zineb','zineb.chraibi@unigest.ma','$2y$12$0ZZNdxkz/8hKtU7b4opjveESd4cF7/p0EMA7eka/hmkxVXNtq/Yz2','actif','2026-11-02','Enseignant'),(12,'Rahmouni','Youssef','youssef.rahmouni@unigest.ma','$2y$12$PQOtdzMmYXjP9UIDYVRN.OHoVftLFm7kBvc7fJtr9JqX/WSF13MBq','actif','2026-11-02','Enseignant'),(13,'Berrada','Ayoub','ayoub.berrada@unigest.ma','$2y$12$RW8PZD5EwZ7FVicFy/Pn7uwsxhoLpUu1vQjGu2BE78rCV62I3pekC','actif','2026-11-02','Enseignant'),(14,'Tazi','Tarik','tarik.tazi@unigest.ma','$2y$12$81vqaXzjiuA0yUUYUJLuleABeJ9i5ai38YRaZmfjyG3Rwk0Bj/to6','actif','2026-11-02','Enseignant'),(15,'Alaoui','Zineb','zineb.alaoui@unigest.ma','$2y$12$Ib61z5IOI83OU4Fhwsj2V.nh6tIVgg/3N7QyAr6jvgroh1ASO.6xa','actif','2026-11-02','Enseignant'),(16,'Lamrani','Soukaina','soukaina.lamrani@unigest.ma','$2y$12$Blfelua4asOhqCP2rvY0EetopUkjwswzqMFWkMC0qTJZyg6cVmQLm','actif','2026-11-02','Enseignant'),(17,'Saidi','Walid','walid.saidi@unigest.ma','$2y$12$flKFL0g6lxQmrfebajbuk.Q7ZqBl7L4nXvDD/KmCoU4l.9Cmyzw2a','actif','2026-11-02','Enseignant'),(18,'Naciri','Rachid','rachid.naciri@unigest.ma','$2y$12$j4PKHxdu32xdyON9DY3FyuYH.Muo4/FFXQh1bU8WMdn1ZtkrNFQ2e','actif','2026-11-02','Enseignant'),(19,'Rifai','Salma','salma.rifai@unigest.ma','$2y$12$3.E.q6bPdcjrGKAaC4k0BO7oSSZkepPc1eNOW6mmtS6qEsYrV4D0.','actif','2026-11-02','Enseignant'),(20,'El Idrissi','Asmae','asmae.elidrissi@unigest.ma','$2y$12$U3wy8f3tPthRlnjftuPwaOaG4e5LXFskO3439SxgHPCXk.LBk6KZi','actif','2026-11-02','Enseignant'),(21,'Fassi','Khadija','khadija.fassi@unigest.ma','$2y$12$W3XUMnNxprT9nP/PZj.SS.4d2dxI.9dWA9/ykH4WKB0EAJ5kLIKea','actif','2026-11-02','Enseignant'),(22,'Belkadi','Najat','najat.belkadi@unigest.ma','$2y$12$EarB2ffSaAKJTksJd3ppM.FeWeCqkbY/Atjy.YqKTM.vPwtHBGuZG','actif','2026-11-02','Enseignant'),(23,'Jabri','Tarik','tarik.jabri@unigest.ma','$2y$12$Jj12a/bu5rfJmm49j4aI6egvwjajHkQtRAe2x.eSuTkR/S0qx01re','actif','2026-11-02','Enseignant'),(24,'Mansouri','Ghita','ghita.mansouri@etu.unigest.ma','$2y$12$rg98uJEXG5JzS2vqwobiwOvb4SBmVnVMNpq/FvNq2FqcXDmE9u3s2','actif','2026-11-02','Etudiant'),(25,'Kettani','Samira','samira.kettani@etu.unigest.ma','$2y$12$oYqK3qF0ABvh9Ptsh.PY4ezfwIQ./AqmckUiqa3gemsiuq7pBy73u','actif','2026-11-02','Etudiant'),(26,'Ouali','Mehdi','mehdi.ouali@etu.unigest.ma','$2y$12$hlOm/4kpdMoEQNN.0Fnzh.yUXqFKsVopwx9D2hHdugErdroVUsiOu','actif','2026-11-02','Etudiant'),(27,'Bouzid','Imane','imane.bouzid@etu.unigest.ma','$2y$12$GmFanxxwV4PWBEiTj2UIM.IZiX6fp5eMT0Cw0Z512GvBB8kr0QbfG','actif','2026-11-02','Etudiant'),(28,'Fassi','Nora','nora.fassi@etu.unigest.ma','$2y$12$IUK3FgeX9ylnp9fsvk4GHeeVRYnYii.1JYG8bqLWov.gog9qPXkSi','actif','2026-11-02','Etudiant'),(29,'Filali','Sara','sara.filali@etu.unigest.ma','$2y$12$wpMQOCrlEgr87GRUS.vY8OTq1KS8WSaqS2ePniP0NhmGPsBIp5VNK','actif','2026-11-02','Etudiant'),(30,'Mokhtari','Najat','najat.mokhtari@etu.unigest.ma','$2y$12$Q6e9IBmrUcXY5OMCHiSFUOFeOOgQPgOcVo02z5g.ye9UH.CBF5Fqu','actif','2026-11-02','Etudiant'),(31,'Zniber','Soufiane','soufiane.zniber@etu.unigest.ma','$2y$12$A9AoK8gsZPtWRvXmGrEwi.Y89H.uXhKKfc/TJTOopaWdwAk27saoC','actif','2026-11-02','Etudiant'),(32,'Bakkali','Asmae','asmae.bakkali@etu.unigest.ma','$2y$12$XfjDwH.940P0HEa5Kmm.fOnnOAxY6WrBK9gFmyHNuntrCv4DP4/1S','actif','2026-11-02','Etudiant'),(33,'Saidi','Soukaina','soukaina.saidi@etu.unigest.ma','$2y$12$rwNT2EJwsouRR0QwRHhQge9oOZNZ4U7.VtaaUlxAkGUHWvMOuHsXS','actif','2026-11-02','Etudiant'),(34,'Guessous','Ikram','ikram.guessous@etu.unigest.ma','$2y$12$8cT2R3ItCK/ffzz2kup3sOpmSqSeH9vtd7giNmyCDNtSeQYHXwOsu','actif','2026-11-02','Etudiant'),(35,'Ezzahraoui','Hajar','hajar.ezzahraoui@etu.unigest.ma','$2y$12$Z6qZQN.cpzua7hbJG446ruJLDFsod0AjtLaO24u4q/JBAVZHoiMz6','actif','2026-11-02','Etudiant'),(36,'Zahraoui','Hanane','hanane.zahraoui@etu.unigest.ma','$2y$12$JgHDi0QPAazCzrGf.mG/ku5B3SweqPVp8UEziHoaqxtntXh7WTNau','actif','2026-11-02','Etudiant'),(37,'Benani','Ikram','ikram.benani@etu.unigest.ma','$2y$12$h0kGjzv8/NX97RBxNSMtOet7vEZbSjJ/4OjPUeVpbYjUkieIKrrfS','actif','2026-11-02','Etudiant'),(38,'Benjelloun','Samira','samira.benjelloun@etu.unigest.ma','$2y$12$qgl9NUrGzLA1bDxQaZoluu8xu1qqTWOq/TjLbCRPtUVuolUzCJ2jG','actif','2026-11-02','Etudiant'),(39,'Cherkaoui','Zakaria','zakaria.cherkaoui@etu.unigest.ma','$2y$12$rDWKQffx4zGS6T/wAa3L0O.kZWfebo7gt59AcZapwGiLIW9PJ8r7m','actif','2026-11-02','Etudiant'),(40,'Tazi','Ikram','ikram.tazi@etu.unigest.ma','$2y$12$p.xfg1SQ.QJDLrsj.YqX2.zD7WnmkkRrqugDibDBzTxQN0Xd2o4Ra','actif','2026-11-02','Etudiant'),(41,'Zniber','Loubna','loubna.zniber@etu.unigest.ma','$2y$12$3Dva83vBe3DyMNxZNEZ1QO/5BagKilxgOSrO2Cs0P3iW93/7TdqUy','actif','2026-11-02','Etudiant'),(42,'Mansouri','Hanane','hanane.mansouri@etu.unigest.ma','$2y$12$yoHdxjQ1CizQcWkf24UKRuFUtJ3ljxzTH2C3kGzjf2yVV0q2f6co.','actif','2026-11-02','Etudiant'),(43,'Benjelloun','Hanane','hanane.benjelloun@etu.unigest.ma','$2y$12$.8nBOrtLXCygBbHfakP5MeCJRLdvSMVZcLWqQoTk8.FOjEJ3ZEZKO','actif','2026-11-02','Etudiant'),(44,'Bouzid','Soufiane','soufiane.bouzid@etu.unigest.ma','$2y$12$UDiRGJEoZAAud.wcsFTXtuOL4BbJRBLZBAFTbOFf.MkYfuHhnXSaK','actif','2026-11-02','Etudiant'),(45,'Belkadi','Hanane','hanane.belkadi@etu.unigest.ma','$2y$12$13cpqiXt8m55YZek/OAVYus5.9hiaCcVUjmC0mVV1v0kd.kl0QXSG','actif','2026-11-02','Etudiant'),(46,'Daoudi','Rachid','rachid.daoudi@etu.unigest.ma','$2y$12$qls5IXx/vp5oXN4dBmDxi.J8Byfftq6qmYuMM419zI24ztnacTgqC','actif','2026-11-02','Etudiant'),(47,'Kettani','Sara','sara.kettani@etu.unigest.ma','$2y$12$RHT/Mjxt1JQpL6sdBnI9uuuSWYfa9mmNO7mxyZ0GtGsK9kVRirZRe','actif','2026-11-02','Etudiant'),(48,'Zahraoui','Najat','najat.zahraoui@etu.unigest.ma','$2y$12$QDhpPOy1ZjLlEaJ34J7X.eg2O94GdwzkMBPbB6EbjNHW5PQZm.qJq','actif','2026-11-02','Etudiant'),(49,'Saidi','Hanane','hanane.saidi@etu.unigest.ma','$2y$12$MxOdWYsEceTjGn5XAPPxveBcGTxh6O/vh4tcnvQHDd4o4XJ8Me6r.','actif','2026-11-02','Etudiant'),(50,'Skalli','Nora','nora.skalli@etu.unigest.ma','$2y$12$2Yy/zGwVADYwau.6bsA0JuEPnNPb5aObjPZ0nZJ0F2toxjS169Rpi','actif','2026-11-02','Etudiant'),(51,'Hajji','Tarik','tarik.hajji@etu.unigest.ma','$2y$12$szpIoaPHDavIsqP3UCL/fenI9ysibwVJ2lLs/7d13zLt88aBl5ph.','actif','2026-11-02','Etudiant'),(52,'Bennis','Youssef','youssef.bennis@etu.unigest.ma','$2y$12$x62sHtu76sULjpYcPKeYeeqciCGAIG.En0eoe7i4KdcB7QrNK1oHG','actif','2026-11-02','Etudiant'),(53,'Bakkali','Amine','amine.bakkali@etu.unigest.ma','$2y$12$dWcX4O0Y40fVb300Hpg66uF1tIQqIv/wddDEG58mgSKVg4qrzL1tC','actif','2026-11-02','Etudiant'),(54,'El Khatib','Ghita','ghita.elkhatib@etu.unigest.ma','$2y$12$FAlRgDZmMrykeZFQcX6qZO67aZaGTRwjy4ik4yHNK/OzX/yzizFrG','actif','2026-11-02','Etudiant'),(55,'Ouali','Soukaina','soukaina.ouali@etu.unigest.ma','$2y$12$sI43buvAQefkrcKcYWIbs.tOL5eio3FBhAc30vebznjbh9jmz98CG','actif','2026-11-02','Etudiant'),(56,'Guessous','Bilal','bilal.guessous@etu.unigest.ma','$2y$12$XJDsZNpUGgSUJk6YVqEk0.QnYOdva/qi4Sib62t6L4dMhWWENuZzq','actif','2026-11-02','Etudiant'),(57,'Bouzid','Soukaina','soukaina.bouzid@etu.unigest.ma','$2y$12$jZvsYH0UT0TWsHKnWqTszeEY9khAJrV3794BfQd9vScYjDKvm6MQe','actif','2026-11-02','Etudiant'),(58,'Mokhtari','Asmae','asmae.mokhtari@etu.unigest.ma','$2y$12$IcOE4KEiYzBrg/sXVxeuwuu7TurFe.fn2P3ylLfYXutGe4M0YJZAO','actif','2026-11-02','Etudiant'),(59,'Daoudi','Nora','nora.daoudi@etu.unigest.ma','$2y$12$QBgRDHop65oSELn46DrTHeC1zKpDjmFtt0W8hd6kWuXcLY2/pn7ym','actif','2026-11-02','Etudiant'),(60,'Jabri','Hamza','hamza.jabri@etu.unigest.ma','$2y$12$fdvEmQq.6od7L9p95V2RROwsUwofD0jtifW13JbkoY0LSkRC.iS5e','actif','2026-11-02','Etudiant'),(61,'Bouzid','Fatima','fatima.bouzid@etu.unigest.ma','$2y$12$rf7co1iziEoYFaa3do7/6.O59HCKtRoKSJtIiKZUsIHXMZ2def0mW','actif','2026-11-02','Etudiant'),(62,'El Amrani','Reda','reda.elamrani@etu.unigest.ma','$2y$12$dDzAa9zoAi98oooaOwJz2O.TUzfYJIkv0gze54s2FSO1C9dhxqf0u','actif','2026-11-02','Etudiant'),(63,'Guessous','Asmae','asmae.guessous@etu.unigest.ma','$2y$12$iAHguJPWyraowh8qtwe.seB99lsNb8I7n9z5q1Si9nWA7rQzUFtdO','actif','2026-11-02','Etudiant'),(64,'Sebti','Zineb','zineb.sebti@etu.unigest.ma','$2y$12$hJ1aayyr037NoSFMjyUL7./1zOtmSXeGfN4H2lrFLqQQfYQcONmJC','actif','2026-11-02','Etudiant'),(65,'Haddad','Nora','nora.haddad@etu.unigest.ma','$2y$12$8SrWB/fVUwW5fkQ6ecaKKuKLPaj6fz0F2Den9hxVGlK/W81wHZWRe','actif','2026-11-02','Etudiant'),(66,'Hajji','Omar','omar.hajji@etu.unigest.ma','$2y$12$TbZcK.xNdVbr4sSnKqVhOOwB1WPC/u7/GyELlonLfpOfOgATIZl.m','actif','2026-11-02','Etudiant'),(67,'Skalli','Reda','reda.skalli@etu.unigest.ma','$2y$12$Ms/96dMBBjto8KtvtdHUKeEExsFlJxKz/wZKvsJQwAqnB2ROQuGEG','actif','2026-11-02','Etudiant'),(68,'Mansouri','Hajar','hajar.mansouri@etu.unigest.ma','$2y$12$LiykIReuDHfh7OfCyJk2U.3S0eaCxJ.Aw7mew0IcWEakIlcSXOZi2','actif','2026-11-02','Etudiant'),(69,'Alaoui','Ayoub','ayoub.alaoui@etu.unigest.ma','$2y$12$9J85FGDN6OBp1HDQzNMbWegpqmlAHFGINBnAOt9sJmW/4lbrdZIPi','actif','2026-11-02','Etudiant'),(70,'Filali','Zineb','zineb.filali@etu.unigest.ma','$2y$12$LU4ML1U3Ue5Tu8ZsaRFiAebQhJimt4e0hBRJisQCuasUkYt6/L67y','actif','2026-11-02','Etudiant'),(71,'Fassi','Lamia','lamia.fassi@etu.unigest.ma','$2y$12$ApmyH9HsFoana5ywAirLy.4GTYvihTo5RANN17Lt7C0pQdyRpmuw2','actif','2026-11-02','Etudiant'),(72,'Skalli','Loubna','loubna.skalli@etu.unigest.ma','$2y$12$B0ZrCpbZyx1owUymL1uYMeC/RLYEE4KSqG0Ly.fRvoYaXGZFfBjyy','actif','2026-11-02','Etudiant'),(73,'Berrada','Nabil','nabil.berrada@etu.unigest.ma','$2y$12$rVTepDe7U8I5WeNJ.nI.bOtS8qI25Wvs5XJfFSyvjPrGAJRfiAwvC','actif','2026-11-02','Etudiant'),(74,'Bennis','Loubna','loubna.bennis@etu.unigest.ma','$2y$12$q5drJr9.zWi3RAlOnT5Sk.aZS9k/bJr5DvXFFSXV8jxdAAbpSH.5m','actif','2026-11-02','Etudiant'),(75,'Hajji','Lamia','lamia.hajji@etu.unigest.ma','$2y$12$jVgoXsGJZJTfM1ZsK65Ur.y1Nx2riW20oV67uTUXrEgsIt3WUyPby','actif','2026-11-02','Etudiant'),(76,'Mansouri','Salma','salma.mansouri@etu.unigest.ma','$2y$12$Ud3fFh.wZo7K.Y9Wg2XKs.SK.3CypcOMAtqxrGHig4nCwlfq.QViS','actif','2026-11-02','Etudiant'),(77,'Lamrani','Youssef','youssef.lamrani@etu.unigest.ma','$2y$12$QlWy.nBckn5CJMD.XI7qVeM61fWQGPr/5zz7g2TqHBCCSOD64WuCW','actif','2026-11-02','Etudiant'),(78,'Ezzahraoui','Widad','widad.ezzahraoui@etu.unigest.ma','$2y$12$VdqNx4As.ejXEdNmXLAdKeMh51hs99nR/CsJumDzGaw8eU4vXLve6','actif','2026-11-02','Etudiant'),(79,'Lahlou','Soukaina','soukaina.lahlou@etu.unigest.ma','$2y$12$WeReAzP66Npl1IHGwbZQle7RHsMk9rpiDtHRZ7pcHWiX3MUsXumwa','actif','2026-11-02','Etudiant'),(80,'Benjelloun','Lamia','lamia.benjelloun@etu.unigest.ma','$2y$12$QVHE.Y7zLYGehwlWo5IxxexsV8TTWoFXHoq8dIZmFPAT4ZfgeNkQm','actif','2026-11-02','Etudiant'),(81,'Filali','Hanane','hanane.filali@etu.unigest.ma','$2y$12$x/cRl4CihrZL8ic9.A30.udiCO4ma6TlfDIL.5LL6vXizxdeYioeG','actif','2026-11-02','Etudiant'),(82,'Bakkali','Zakaria','zakaria.bakkali@etu.unigest.ma','$2y$12$0OhUgndXSRwPt4vMHjun7.zmWa9U5up91mkNiD7.3VCxlzo5ubWbW','actif','2026-11-02','Etudiant'),(83,'Jabri','Asmae','asmae.jabri@etu.unigest.ma','$2y$12$kv/Fj3qkRrVaLIMv77Kn8O78J7/7iLgkyVfCCzcTi0.yW4ghvkwRi','actif','2026-11-02','Etudiant'),(84,'Tahiri','Ayoub','ayoub.tahiri@etu.unigest.ma','$2y$12$HklPPutO33Gm7x9ESzekP.D4CcugN78Jfg8H0KzUPxEwzJ8BHdBBe','actif','2026-11-02','Etudiant'),(85,'Lahlou','Ilyas','ilyas.lahlou@etu.unigest.ma','$2y$12$we3w60W1DkUJGb5QvzBj2eXxaxLMIfNxfMxysYlBNZ/xnHSZd4y/O','actif','2026-11-02','Etudiant'),(86,'Kettani','Widad','widad.kettani@etu.unigest.ma','$2y$12$0U7bCNAYDA4NREYWqHHUAe5d7OqE2WyCQyawT7H2ldjVB6RCH3jxe','actif','2026-11-02','Etudiant'),(87,'Tahiri','Asmae','asmae.tahiri@etu.unigest.ma','$2y$12$Jte9JVgph91a.eraLIc1UuWFAONRwiXzM5WS78ZNs.P15c24wQ4eu','actif','2026-11-02','Etudiant'),(88,'Mansouri','Meryem','meryem.mansouri@etu.unigest.ma','$2y$12$T0nr5fjaMqBkOqEMUtAQM.j8fog7lMgYxoB6iy/MU94G92kr5LFtS','actif','2026-11-02','Etudiant'),(89,'Skalli','Ikram','ikram.skalli@etu.unigest.ma','$2y$12$rodnabY5aRNLBs00txhwX./0xz.ATNOeh8554LYJYytOHBStrC4I6','actif','2026-11-02','Etudiant'),(90,'Alaoui','Meryem','meryem.alaoui@etu.unigest.ma','$2y$12$hsXoSZR.9oYJmJYqIV/YyOvOEkNIM8wmdT0xHPJnFLUpXJ/pjacRe','actif','2026-11-02','Etudiant'),(91,'Rifai','Reda','reda.rifai@etu.unigest.ma','$2y$12$mzMkU8muPXksM0Niu1pWEeUiJAddY2MPAPySyww9/HClZ8U2sdAkW','actif','2026-11-02','Etudiant'),(92,'Cherkaoui','Omar','omar.cherkaoui@etu.unigest.ma','$2y$12$ScWemolxnm8I7XTPJxeucuBG5dqp0uAh/GiqLgi6i6WINdTbxVGIG','actif','2026-11-02','Etudiant'),(93,'Naciri','Salma','salma.naciri@etu.unigest.ma','$2y$12$yRC0cCaHckjdl2TYswutiu0X.6KHyxMw.mYFGQ9Ourr23fJOma1Jm','actif','2026-11-02','Etudiant'),(94,'Benani','Mehdi','mehdi.benani@etu.unigest.ma','$2y$12$x7NnBoo9NcQcIRaJN0laWOqxERJlYFuWvMxEJ5TFHeoLPZLPi5Rbu','actif','2026-11-02','Etudiant'),(95,'Haddad','Asmae','asmae.haddad@etu.unigest.ma','$2y$12$xOBomrV4t2Kpkrouu.jwWudOI.xSj2ceCd0JHmMfHjxzu9KqNPLJ6','actif','2026-11-02','Etudiant'),(96,'Kettani','Fatima','fatima.kettani@etu.unigest.ma','$2y$12$xAPPpw0aScjSpZmcra5j0u08grDlqpznvD2OAbbsPdgtmwXPSMp..','actif','2026-11-02','Etudiant'),(97,'Lamrani','Zineb','zineb.lamrani@etu.unigest.ma','$2y$12$FTfKj09fMJVQ9akFXjw9hOvEAt4DdXLzfrHuN3IcoW2.AhJpDm8rq','actif','2026-11-02','Etudiant'),(98,'Mokhtari','Soufiane','soufiane.mokhtari@etu.unigest.ma','$2y$12$BeSlwE0nD2Q1kU3GieLLzOyZ.gVA858XdqHFvkCvvnVYtqLnZdabm','actif','2026-11-02','Etudiant'),(99,'Ezzahraoui','Ghita','ghita.ezzahraoui@etu.unigest.ma','$2y$12$TV99La71Ec/UFTVetNoMFu9bJxQCjjQrWF92MMkHQ6RX8W75f0yR.','actif','2026-11-02','Etudiant'),(100,'Ouazzani','Loubna','loubna.ouazzani@etu.unigest.ma','$2y$12$nByfNiPRPcAR6q8CmMDW7OjC8E0d9EfFrCRwyu6j1QWTOuTaBo2h.','actif','2026-11-02','Etudiant'),(101,'Filali','Amine','amine.filali@etu.unigest.ma','$2y$12$2o0tVhv5yRxc.2wZPmxnfOkxA4y.jIpvmiJDWbXgChVtrnFbBB6ri','actif','2026-11-02','Etudiant'),(102,'Amrani','Ikram','ikram.amrani@etu.unigest.ma','$2y$12$gpXV7UhdslhW0LiAZxbz0.cU3EWppwYaIvV8n45BfRGrN8ligwO1K','actif','2026-11-02','Etudiant'),(103,'Rahmouni','Nora','nora.rahmouni@etu.unigest.ma','$2y$12$e6e.xdzYC.XyXVYRIhTPi.e8Kthyn8VJLhcFZnIKPXdDhtEWfM5RS','actif','2026-11-02','Etudiant'),(104,'Bouzid','Khadija','khadija.bouzid@etu.unigest.ma','$2y$12$XG8hjhSx9H70PCs2/vaSWe/5cyGjMuxhZE5miszw5O7YGnBAbP8dW','actif','2026-11-02','Etudiant'),(105,'Benjelloun','Kenza','kenza.benjelloun@etu.unigest.ma','$2y$12$doRcn6sOsUF.rt/iJ.MvzOwTdhBuWvQdrilazAC8UKcU6T3Ai37r2','actif','2026-11-02','Etudiant'),(106,'Daoudi','Omar','omar.daoudi@etu.unigest.ma','$2y$12$0aarupNLoPjU4yjY8Z3RuuxgovZOUtAr/Q9Feoy91b.IqCc60XepK','actif','2026-11-02','Etudiant'),(107,'Bennis','Sara','sara.bennis@etu.unigest.ma','$2y$12$YG6X/Mb4CpdgcpI4pb1AyuUAxkwuORRNEom8h.BQ2rsQO52L/jyO2','actif','2026-11-02','Etudiant'),(108,'Sebti','Bilal','bilal.sebti@etu.unigest.ma','$2y$12$tQYe.UTSHohpXyyq9l.Z7upziivBrAHgWXejAbE0QvIVnt7wLftKS','actif','2026-11-02','Etudiant'),(109,'Belkadi','Hamza','hamza.belkadi@etu.unigest.ma','$2y$12$ecgkJyVIbTq1Xb/P0HW7Lekk74lyso1d6kT.ueMshn1kWFyZJU7Xu','actif','2026-11-02','Etudiant'),(110,'El Amrani','Anas','anas.elamrani@etu.unigest.ma','$2y$12$MVliz025IcMQxBpdfWBn2eKL4.KzWC8jM8l95qBd4zqafXE2El22q','actif','2026-11-02','Etudiant'),(111,'Haddad','Bilal','bilal.haddad@etu.unigest.ma','$2y$12$O27hOgnIBR5SrK4L..tVx.uv95HprpdI8y29gpLz1.6qmUeO2QOWS','actif','2026-11-02','Etudiant'),(112,'Lahlou','Mehdi','mehdi.lahlou@etu.unigest.ma','$2y$12$zFb9qaekE6ihTKIvXWajp.8br3vvDy1SpFhl3gJc0Bwc8Fu.URA0.','actif','2026-11-02','Etudiant'),(113,'Lahlou','Ikram','ikram.lahlou@etu.unigest.ma','$2y$12$dpEMun8F0Hh.BVGQTK2n0eFlwVg6o8kLWwa6hHYEIHqVOc3XZ/9ee','actif','2026-11-02','Etudiant'),(114,'Sebti','Ilyas','ilyas.sebti@etu.unigest.ma','$2y$12$cGxwQPmjZXp9NhMgz9o99etgOP/yUAvNDhlATiKs904MkQZ09G5bq','actif','2026-11-02','Etudiant'),(115,'Hajji','Meryem','meryem.hajji@etu.unigest.ma','$2y$12$JJzsp8TjMzESFo0VaGgqIeIAG6VaRbkhTrGiaYWAE2G5Q3oviTIj6','actif','2026-11-02','Etudiant'),(116,'Belkadi','Nora','nora.belkadi@etu.unigest.ma','$2y$12$aGHFrTKKRIhYIUgDe8nSF.YRVVKnh0Uz2Wjiq8t.4GFwc9RS4vOFK','actif','2026-11-02','Etudiant'),(117,'Fassi','Hajar','hajar.fassi@etu.unigest.ma','$2y$12$41aHDf/9G4odL/.ntFSgOuY2aLqhvaVqYz63aHsnfjmQR0Weh6tsq','actif','2026-11-02','Etudiant'),(118,'Kettani','Meryem','meryem.kettani@etu.unigest.ma','$2y$12$VEgf4mdNEMueBY6yXGnzW.WfbP3fEQfkrRuWF4m9yZYL8PY09tFJS','actif','2026-11-02','Etudiant'),(119,'Naciri','Yassine','yassine.naciri@etu.unigest.ma','$2y$12$yM.P16LOyS2RoAZU1nFD9uBkwH./V1tlgUiQLDFVic/99v69p7TyW','actif','2026-11-02','Etudiant'),(120,'Guessous','Yassine','yassine.guessous@etu.unigest.ma','$2y$12$nAiyZMMfj.avxuNskTbyEeo/nkF6J/Y19Pd18UaJlwg7KdDyoWJSe','actif','2026-11-02','Etudiant'),(121,'Mokhtari','Ghita','ghita.mokhtari@etu.unigest.ma','$2y$12$jgWWrcxNrZ6g2UH.AknRyu9wVKkMqQ5Qvc7R5T3ru6zb.3uyirbUa','actif','2026-11-02','Etudiant'),(122,'Jabri','Hajar','hajar.jabri@etu.unigest.ma','$2y$12$ivAAH6/66qFOHHNKURHGo./0SR1UH0noI1A5oUoUUyBStTQMDXsW6','actif','2026-11-02','Etudiant'),(123,'Sebti','Ghita','ghita.sebti@etu.unigest.ma','$2y$12$3EwvDlsf969jIZZFbUNQw.CLH1SLCMVMVh9gtccy8DkOWQdL3IjX2','actif','2026-11-02','Etudiant');
/*!40000 ALTER TABLE `Utilisateur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_20_164345_create_note_etudiant_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('wYu1K6ZpYctzNzfYQUH2oMjFr8dt7OeY4LoT0aGp',NULL,'127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJpU1BMOXJDcUllVnAzMlhBanJHaGhqTFN4ekpuajhIV2luWElpZ2xkIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDAiLCJyb3V0ZSI6ImFjY3VlaWwifX0=',1795905116);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 11:36:23
