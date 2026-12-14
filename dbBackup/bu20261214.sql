CREATE DATABASE  IF NOT EXISTS `mtg_league_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `mtg_league_db`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: mtg_league_db
-- ------------------------------------------------------
-- Server version	5.6.51

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `players` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `surname` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES (1,'Marco','Rossi','marco.rossi@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(2,'Giulia','Bianchi','giulia.bianchi@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(3,'Luca','Ferrari','luca.ferrari@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(4,'Sara','Esposito','sara.esposito@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(5,'Matteo','Romano','matteo.romano@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(6,'Chiara','Colombo','chiara.colombo@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(7,'Andrea','Ricci','andrea.ricci@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(8,'Elena','Marino','elena.marino@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(9,'Davide','Greco','davide.greco@example.com',0,NULL,'2026-11-29 16:22:25','2026-12-06 11:41:17'),(10,'Francesca','Bruno','francesca.bruno@example.com',1,NULL,'2026-11-29 16:22:25','2026-12-06 21:23:40'),(11,'Stefano','Gallo','stefano.gallo@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(12,'Alessia','Conti','alessia.conti@example.com',0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25');
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registrations`
--

DROP TABLE IF EXISTS `registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tournament_id` int(10) unsigned NOT NULL,
  `player_id` int(10) unsigned NOT NULL,
  `deck_id` int(10) unsigned DEFAULT NULL,
  `ranking` int(10) unsigned DEFAULT NULL,
  `wins` int(10) unsigned NOT NULL DEFAULT '0',
  `losses` int(10) unsigned NOT NULL DEFAULT '0',
  `draws` int(10) unsigned NOT NULL DEFAULT '0',
  `deleted` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `registrations_player_id_foreign` (`player_id`),
  KEY `registrations_tournament_id_foreign` (`tournament_id`),
  CONSTRAINT `registrations_player_id_foreign` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`),
  CONSTRAINT `registrations_tournament_id_foreign` FOREIGN KEY (`tournament_id`) REFERENCES `tournaments` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registrations`
--

LOCK TABLES `registrations` WRITE;
/*!40000 ALTER TABLE `registrations` DISABLE KEYS */;
INSERT INTO `registrations` VALUES (1,1,3,NULL,1,3,0,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(2,1,1,NULL,2,2,0,1,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(3,1,6,NULL,3,2,1,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(4,1,4,NULL,4,1,1,1,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(5,1,7,NULL,5,1,2,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(6,1,2,NULL,6,1,2,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(7,1,5,NULL,7,1,2,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(8,1,8,NULL,8,0,3,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(9,2,9,NULL,1,3,0,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(10,2,3,NULL,2,2,1,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(11,2,11,NULL,3,2,1,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(12,2,1,NULL,4,2,1,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(13,2,10,NULL,5,1,2,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(14,2,6,NULL,6,1,2,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(15,2,4,NULL,7,1,2,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(16,2,12,NULL,8,0,3,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(17,3,9,NULL,1,2,0,1,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(18,3,3,NULL,2,2,0,1,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(19,3,10,NULL,3,2,1,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(20,3,5,NULL,4,1,2,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(21,3,2,NULL,5,1,2,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25'),(22,3,7,NULL,6,0,3,0,0,NULL,'2026-11-29 16:22:25','2026-11-29 16:22:25');
/*!40000 ALTER TABLE `registrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tournaments`
--

DROP TABLE IF EXISTS `tournaments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tournaments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `starts_at` datetime NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `format` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `max_players` smallint(5) unsigned DEFAULT NULL,
  `deleted` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tournaments`
--

LOCK TABLES `tournaments` WRITE;
/*!40000 ALTER TABLE `tournaments` DISABLE KEYS */;
INSERT INTO `tournaments` VALUES (1,'2026-08-14 20:30:00','Friday Night Magic - Agosto','Standard','FNM-2026-08','fnm-agosto.jpg','Il Goblin Verde, Via dei Mercanti 7','Serata Standard, 3 turni di svizzera e Top 4',32,0,NULL,'2026-11-29 16:22:25','2026-12-13 21:16:25'),(2,'2026-10-31 15:00:00','Halloween Draft','Draft','HLW-2026-10','halloween-draft.jpg','Il Goblin Verde, Via dei Mercanti 7','Draft del pomeriggio di Halloween, 3 turni di svizzera',16,0,NULL,'2026-11-29 16:22:25','2026-12-13 21:16:25'),(3,'2026-12-23 20:30:00','Torneo di Natale','Modern','XMS-2026-12','torneo-natale.jpg','Il Goblin Verde, Via dei Mercanti 7','Ultimo torneo dell\'anno, formato Modern, 3 turni di svizzera e Top 8',16,0,NULL,'2026-11-29 16:22:25','2026-12-13 21:16:25'),(4,'2026-11-02 15:00:00','Oops all deads','Standard','OAD-2026-11','torneo-morti.jpg','Il Goblin Verde, Via dei Mercanti 7','Serata Standard, 3 turni di svizzera.',32,0,NULL,'2026-11-29 16:22:25','2026-12-13 21:16:25');
/*!40000 ALTER TABLE `tournaments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'mtg_league_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 15:28:28
