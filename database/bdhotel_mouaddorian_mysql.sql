-- ============================================================
-- Brit Hotel - phase 2 : base de donnees bdhotel_mouaddorian
-- Projet Laravel - Mouad TOUNANI (DevA) et Dorian LORON MORRA (DevB)
--
-- Structure et donnees : script du professeur (hotels, chambres,
-- photos, equipements, clients 1 a 3, reservations 1 a 9)
-- + jeu d'essai (clients 4 a 13, reservations 10 a 37)
-- + tables internes de Laravel (sessions, cache, migrations...).
-- Mot de passe de chaque client = "password" suivi de son id
-- (ex. kevin.giraud@gmail.com / password1).
--
-- A importer sur le serveur MySQL 8 de Wamp, sur un poste ou la
-- base n'existe pas encore :
--   Cmder      : C:\wamp64\bin\mysql\mysql8.4.7\bin\mysql -u root < bdhotel_mouaddorian.sql
--   phpMyAdmin : serveur MySQL, onglet Importer, sans choisir de base
-- Si la base existe deja, le script s'arrete tout de suite
-- (erreur 1007) et ne touche a rien.
-- ============================================================

CREATE DATABASE `bdhotel_mouaddorian` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `bdhotel_mouaddorian`;

-- MySQL dump 10.13  Distrib 8.4.7, for Win64 (x86_64)
--
-- Host: localhost    Database: bdhotel_mouaddorian
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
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
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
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
-- Table structure for table `chambre_reservation`
--

DROP TABLE IF EXISTS `chambre_reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chambre_reservation` (
  `reservation_id` int NOT NULL,
  `chambre_id` int NOT NULL,
  PRIMARY KEY (`reservation_id`,`chambre_id`),
  KEY `FK_chambre_reservation_chambre` (`chambre_id`),
  CONSTRAINT `FK_chambre_reservation_chambre` FOREIGN KEY (`chambre_id`) REFERENCES `chambres` (`id`),
  CONSTRAINT `FK_chambre_reservation_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chambre_reservation`
--

LOCK TABLES `chambre_reservation` WRITE;
/*!40000 ALTER TABLE `chambre_reservation` DISABLE KEYS */;
INSERT INTO `chambre_reservation` VALUES (30,16);
INSERT INTO `chambre_reservation` VALUES (12,27);
INSERT INTO `chambre_reservation` VALUES (12,28);
INSERT INTO `chambre_reservation` VALUES (34,79);
INSERT INTO `chambre_reservation` VALUES (34,80);
INSERT INTO `chambre_reservation` VALUES (14,97);
INSERT INTO `chambre_reservation` VALUES (14,98);
INSERT INTO `chambre_reservation` VALUES (35,129);
INSERT INTO `chambre_reservation` VALUES (16,173);
INSERT INTO `chambre_reservation` VALUES (27,202);
INSERT INTO `chambre_reservation` VALUES (11,213);
INSERT INTO `chambre_reservation` VALUES (29,216);
INSERT INTO `chambre_reservation` VALUES (29,217);
INSERT INTO `chambre_reservation` VALUES (20,258);
INSERT INTO `chambre_reservation` VALUES (22,309);
INSERT INTO `chambre_reservation` VALUES (23,383);
INSERT INTO `chambre_reservation` VALUES (23,384);
INSERT INTO `chambre_reservation` VALUES (23,385);
INSERT INTO `chambre_reservation` VALUES (18,400);
INSERT INTO `chambre_reservation` VALUES (32,409);
INSERT INTO `chambre_reservation` VALUES (2,451);
INSERT INTO `chambre_reservation` VALUES (2,453);
INSERT INTO `chambre_reservation` VALUES (31,467);
INSERT INTO `chambre_reservation` VALUES (31,468);
INSERT INTO `chambre_reservation` VALUES (25,488);
INSERT INTO `chambre_reservation` VALUES (25,489);
INSERT INTO `chambre_reservation` VALUES (25,490);
INSERT INTO `chambre_reservation` VALUES (1,503);
INSERT INTO `chambre_reservation` VALUES (1,504);
INSERT INTO `chambre_reservation` VALUES (1,506);
INSERT INTO `chambre_reservation` VALUES (5,508);
INSERT INTO `chambre_reservation` VALUES (9,508);
INSERT INTO `chambre_reservation` VALUES (5,509);
INSERT INTO `chambre_reservation` VALUES (9,509);
INSERT INTO `chambre_reservation` VALUES (21,509);
INSERT INTO `chambre_reservation` VALUES (28,509);
INSERT INTO `chambre_reservation` VALUES (33,509);
INSERT INTO `chambre_reservation` VALUES (4,510);
INSERT INTO `chambre_reservation` VALUES (5,510);
INSERT INTO `chambre_reservation` VALUES (8,510);
INSERT INTO `chambre_reservation` VALUES (21,510);
INSERT INTO `chambre_reservation` VALUES (8,511);
INSERT INTO `chambre_reservation` VALUES (6,512);
INSERT INTO `chambre_reservation` VALUES (8,512);
INSERT INTO `chambre_reservation` VALUES (6,513);
INSERT INTO `chambre_reservation` VALUES (6,514);
INSERT INTO `chambre_reservation` VALUES (13,519);
INSERT INTO `chambre_reservation` VALUES (15,528);
INSERT INTO `chambre_reservation` VALUES (15,529);
INSERT INTO `chambre_reservation` VALUES (15,530);
INSERT INTO `chambre_reservation` VALUES (10,541);
INSERT INTO `chambre_reservation` VALUES (10,542);
INSERT INTO `chambre_reservation` VALUES (17,560);
INSERT INTO `chambre_reservation` VALUES (17,561);
INSERT INTO `chambre_reservation` VALUES (24,611);
INSERT INTO `chambre_reservation` VALUES (37,611);
INSERT INTO `chambre_reservation` VALUES (24,612);
INSERT INTO `chambre_reservation` VALUES (37,612);
INSERT INTO `chambre_reservation` VALUES (26,627);
INSERT INTO `chambre_reservation` VALUES (36,636);
INSERT INTO `chambre_reservation` VALUES (19,698);
INSERT INTO `chambre_reservation` VALUES (19,699);
/*!40000 ALTER TABLE `chambre_reservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chambres`
--

DROP TABLE IF EXISTS `chambres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chambres` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero` varchar(10) NOT NULL,
  `hotel_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_chambre_hotel` (`hotel_id`),
  CONSTRAINT `FK_chambre_hotel` FOREIGN KEY (`hotel_id`) REFERENCES `hotels` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=716 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chambres`
--

LOCK TABLES `chambres` WRITE;
/*!40000 ALTER TABLE `chambres` DISABLE KEYS */;
INSERT INTO `chambres` VALUES (1,'6',105);
INSERT INTO `chambres` VALUES (2,'7',105);
INSERT INTO `chambres` VALUES (3,'8',105);
INSERT INTO `chambres` VALUES (4,'9',105);
INSERT INTO `chambres` VALUES (5,'10',105);
INSERT INTO `chambres` VALUES (6,'11',105);
INSERT INTO `chambres` VALUES (7,'12',105);
INSERT INTO `chambres` VALUES (8,'13',105);
INSERT INTO `chambres` VALUES (9,'14',105);
INSERT INTO `chambres` VALUES (10,'15',105);
INSERT INTO `chambres` VALUES (11,'16',105);
INSERT INTO `chambres` VALUES (12,'17',105);
INSERT INTO `chambres` VALUES (13,'18',105);
INSERT INTO `chambres` VALUES (14,'19',105);
INSERT INTO `chambres` VALUES (15,'20',105);
INSERT INTO `chambres` VALUES (16,'21',105);
INSERT INTO `chambres` VALUES (17,'22',105);
INSERT INTO `chambres` VALUES (18,'23',105);
INSERT INTO `chambres` VALUES (19,'24',105);
INSERT INTO `chambres` VALUES (20,'25',105);
INSERT INTO `chambres` VALUES (21,'26',105);
INSERT INTO `chambres` VALUES (22,'27',105);
INSERT INTO `chambres` VALUES (23,'28',105);
INSERT INTO `chambres` VALUES (24,'29',105);
INSERT INTO `chambres` VALUES (25,'30',105);
INSERT INTO `chambres` VALUES (26,'31',105);
INSERT INTO `chambres` VALUES (27,'32',105);
INSERT INTO `chambres` VALUES (28,'33',105);
INSERT INTO `chambres` VALUES (29,'34',105);
INSERT INTO `chambres` VALUES (30,'35',105);
INSERT INTO `chambres` VALUES (31,'36',105);
INSERT INTO `chambres` VALUES (32,'37',105);
INSERT INTO `chambres` VALUES (33,'38',105);
INSERT INTO `chambres` VALUES (34,'39',105);
INSERT INTO `chambres` VALUES (35,'40',105);
INSERT INTO `chambres` VALUES (36,'41',105);
INSERT INTO `chambres` VALUES (37,'42',105);
INSERT INTO `chambres` VALUES (38,'43',105);
INSERT INTO `chambres` VALUES (39,'44',105);
INSERT INTO `chambres` VALUES (40,'45',105);
INSERT INTO `chambres` VALUES (41,'46',105);
INSERT INTO `chambres` VALUES (42,'47',105);
INSERT INTO `chambres` VALUES (43,'48',105);
INSERT INTO `chambres` VALUES (44,'49',105);
INSERT INTO `chambres` VALUES (45,'50',105);
INSERT INTO `chambres` VALUES (46,'51',105);
INSERT INTO `chambres` VALUES (47,'52',105);
INSERT INTO `chambres` VALUES (48,'53',105);
INSERT INTO `chambres` VALUES (49,'54',105);
INSERT INTO `chambres` VALUES (50,'55',105);
INSERT INTO `chambres` VALUES (51,'56',105);
INSERT INTO `chambres` VALUES (52,'57',105);
INSERT INTO `chambres` VALUES (53,'58',105);
INSERT INTO `chambres` VALUES (54,'59',105);
INSERT INTO `chambres` VALUES (55,'60',105);
INSERT INTO `chambres` VALUES (56,'61',105);
INSERT INTO `chambres` VALUES (57,'62',105);
INSERT INTO `chambres` VALUES (58,'63',105);
INSERT INTO `chambres` VALUES (59,'64',105);
INSERT INTO `chambres` VALUES (60,'65',105);
INSERT INTO `chambres` VALUES (61,'66',105);
INSERT INTO `chambres` VALUES (62,'67',105);
INSERT INTO `chambres` VALUES (63,'68',105);
INSERT INTO `chambres` VALUES (64,'69',105);
INSERT INTO `chambres` VALUES (65,'70',105);
INSERT INTO `chambres` VALUES (66,'11',106);
INSERT INTO `chambres` VALUES (67,'12',106);
INSERT INTO `chambres` VALUES (68,'13',106);
INSERT INTO `chambres` VALUES (69,'14',106);
INSERT INTO `chambres` VALUES (70,'15',106);
INSERT INTO `chambres` VALUES (71,'16',106);
INSERT INTO `chambres` VALUES (72,'17',106);
INSERT INTO `chambres` VALUES (73,'18',106);
INSERT INTO `chambres` VALUES (74,'19',106);
INSERT INTO `chambres` VALUES (75,'20',106);
INSERT INTO `chambres` VALUES (76,'21',106);
INSERT INTO `chambres` VALUES (77,'22',106);
INSERT INTO `chambres` VALUES (78,'23',106);
INSERT INTO `chambres` VALUES (79,'24',106);
INSERT INTO `chambres` VALUES (80,'25',106);
INSERT INTO `chambres` VALUES (81,'26',106);
INSERT INTO `chambres` VALUES (82,'27',106);
INSERT INTO `chambres` VALUES (83,'28',106);
INSERT INTO `chambres` VALUES (84,'29',106);
INSERT INTO `chambres` VALUES (85,'30',106);
INSERT INTO `chambres` VALUES (86,'31',106);
INSERT INTO `chambres` VALUES (87,'32',106);
INSERT INTO `chambres` VALUES (88,'33',106);
INSERT INTO `chambres` VALUES (89,'34',106);
INSERT INTO `chambres` VALUES (90,'35',106);
INSERT INTO `chambres` VALUES (91,'36',106);
INSERT INTO `chambres` VALUES (92,'37',106);
INSERT INTO `chambres` VALUES (93,'38',106);
INSERT INTO `chambres` VALUES (94,'39',106);
INSERT INTO `chambres` VALUES (95,'40',106);
INSERT INTO `chambres` VALUES (96,'41',106);
INSERT INTO `chambres` VALUES (97,'42',106);
INSERT INTO `chambres` VALUES (98,'43',106);
INSERT INTO `chambres` VALUES (99,'44',106);
INSERT INTO `chambres` VALUES (100,'45',106);
INSERT INTO `chambres` VALUES (101,'46',106);
INSERT INTO `chambres` VALUES (102,'47',106);
INSERT INTO `chambres` VALUES (103,'48',106);
INSERT INTO `chambres` VALUES (104,'49',106);
INSERT INTO `chambres` VALUES (105,'50',106);
INSERT INTO `chambres` VALUES (106,'51',106);
INSERT INTO `chambres` VALUES (107,'52',106);
INSERT INTO `chambres` VALUES (108,'53',106);
INSERT INTO `chambres` VALUES (109,'54',106);
INSERT INTO `chambres` VALUES (110,'55',106);
INSERT INTO `chambres` VALUES (111,'56',106);
INSERT INTO `chambres` VALUES (112,'57',106);
INSERT INTO `chambres` VALUES (113,'58',106);
INSERT INTO `chambres` VALUES (114,'59',106);
INSERT INTO `chambres` VALUES (115,'60',106);
INSERT INTO `chambres` VALUES (116,'61',106);
INSERT INTO `chambres` VALUES (117,'62',106);
INSERT INTO `chambres` VALUES (118,'63',106);
INSERT INTO `chambres` VALUES (119,'64',106);
INSERT INTO `chambres` VALUES (120,'65',106);
INSERT INTO `chambres` VALUES (121,'66',106);
INSERT INTO `chambres` VALUES (122,'67',106);
INSERT INTO `chambres` VALUES (123,'68',106);
INSERT INTO `chambres` VALUES (124,'69',106);
INSERT INTO `chambres` VALUES (125,'70',106);
INSERT INTO `chambres` VALUES (126,'11',107);
INSERT INTO `chambres` VALUES (127,'12',107);
INSERT INTO `chambres` VALUES (128,'13',107);
INSERT INTO `chambres` VALUES (129,'14',107);
INSERT INTO `chambres` VALUES (130,'15',107);
INSERT INTO `chambres` VALUES (131,'16',107);
INSERT INTO `chambres` VALUES (132,'17',107);
INSERT INTO `chambres` VALUES (133,'18',107);
INSERT INTO `chambres` VALUES (134,'19',107);
INSERT INTO `chambres` VALUES (135,'20',107);
INSERT INTO `chambres` VALUES (136,'21',107);
INSERT INTO `chambres` VALUES (137,'22',107);
INSERT INTO `chambres` VALUES (138,'23',107);
INSERT INTO `chambres` VALUES (139,'24',107);
INSERT INTO `chambres` VALUES (140,'25',107);
INSERT INTO `chambres` VALUES (141,'26',107);
INSERT INTO `chambres` VALUES (142,'27',107);
INSERT INTO `chambres` VALUES (143,'28',107);
INSERT INTO `chambres` VALUES (144,'29',107);
INSERT INTO `chambres` VALUES (145,'30',107);
INSERT INTO `chambres` VALUES (146,'31',107);
INSERT INTO `chambres` VALUES (147,'32',107);
INSERT INTO `chambres` VALUES (148,'33',107);
INSERT INTO `chambres` VALUES (149,'34',107);
INSERT INTO `chambres` VALUES (150,'35',107);
INSERT INTO `chambres` VALUES (151,'36',107);
INSERT INTO `chambres` VALUES (152,'37',107);
INSERT INTO `chambres` VALUES (153,'38',107);
INSERT INTO `chambres` VALUES (154,'39',107);
INSERT INTO `chambres` VALUES (155,'40',107);
INSERT INTO `chambres` VALUES (156,'41',107);
INSERT INTO `chambres` VALUES (157,'42',107);
INSERT INTO `chambres` VALUES (158,'43',107);
INSERT INTO `chambres` VALUES (159,'44',107);
INSERT INTO `chambres` VALUES (160,'45',107);
INSERT INTO `chambres` VALUES (161,'46',107);
INSERT INTO `chambres` VALUES (162,'47',107);
INSERT INTO `chambres` VALUES (163,'48',107);
INSERT INTO `chambres` VALUES (164,'49',107);
INSERT INTO `chambres` VALUES (165,'50',107);
INSERT INTO `chambres` VALUES (166,'51',107);
INSERT INTO `chambres` VALUES (167,'52',107);
INSERT INTO `chambres` VALUES (168,'53',107);
INSERT INTO `chambres` VALUES (169,'54',107);
INSERT INTO `chambres` VALUES (170,'55',107);
INSERT INTO `chambres` VALUES (171,'56',107);
INSERT INTO `chambres` VALUES (172,'57',107);
INSERT INTO `chambres` VALUES (173,'58',107);
INSERT INTO `chambres` VALUES (174,'59',107);
INSERT INTO `chambres` VALUES (175,'60',107);
INSERT INTO `chambres` VALUES (176,'11',108);
INSERT INTO `chambres` VALUES (177,'12',108);
INSERT INTO `chambres` VALUES (178,'13',108);
INSERT INTO `chambres` VALUES (179,'14',108);
INSERT INTO `chambres` VALUES (180,'15',108);
INSERT INTO `chambres` VALUES (181,'16',108);
INSERT INTO `chambres` VALUES (182,'17',108);
INSERT INTO `chambres` VALUES (183,'18',108);
INSERT INTO `chambres` VALUES (184,'19',108);
INSERT INTO `chambres` VALUES (185,'20',108);
INSERT INTO `chambres` VALUES (186,'21',108);
INSERT INTO `chambres` VALUES (187,'22',108);
INSERT INTO `chambres` VALUES (188,'23',108);
INSERT INTO `chambres` VALUES (189,'24',108);
INSERT INTO `chambres` VALUES (190,'25',108);
INSERT INTO `chambres` VALUES (191,'26',108);
INSERT INTO `chambres` VALUES (192,'27',108);
INSERT INTO `chambres` VALUES (193,'28',108);
INSERT INTO `chambres` VALUES (194,'29',108);
INSERT INTO `chambres` VALUES (195,'30',108);
INSERT INTO `chambres` VALUES (196,'31',108);
INSERT INTO `chambres` VALUES (197,'32',108);
INSERT INTO `chambres` VALUES (198,'33',108);
INSERT INTO `chambres` VALUES (199,'34',108);
INSERT INTO `chambres` VALUES (200,'35',108);
INSERT INTO `chambres` VALUES (201,'36',108);
INSERT INTO `chambres` VALUES (202,'37',108);
INSERT INTO `chambres` VALUES (203,'11',111);
INSERT INTO `chambres` VALUES (204,'12',111);
INSERT INTO `chambres` VALUES (205,'13',111);
INSERT INTO `chambres` VALUES (206,'14',111);
INSERT INTO `chambres` VALUES (207,'15',111);
INSERT INTO `chambres` VALUES (208,'16',111);
INSERT INTO `chambres` VALUES (209,'17',111);
INSERT INTO `chambres` VALUES (210,'18',111);
INSERT INTO `chambres` VALUES (211,'19',111);
INSERT INTO `chambres` VALUES (212,'20',111);
INSERT INTO `chambres` VALUES (213,'21',111);
INSERT INTO `chambres` VALUES (214,'22',111);
INSERT INTO `chambres` VALUES (215,'23',111);
INSERT INTO `chambres` VALUES (216,'24',111);
INSERT INTO `chambres` VALUES (217,'25',111);
INSERT INTO `chambres` VALUES (218,'26',111);
INSERT INTO `chambres` VALUES (219,'27',111);
INSERT INTO `chambres` VALUES (220,'28',111);
INSERT INTO `chambres` VALUES (221,'29',111);
INSERT INTO `chambres` VALUES (222,'30',111);
INSERT INTO `chambres` VALUES (223,'31',111);
INSERT INTO `chambres` VALUES (224,'32',111);
INSERT INTO `chambres` VALUES (225,'33',111);
INSERT INTO `chambres` VALUES (226,'34',111);
INSERT INTO `chambres` VALUES (227,'35',111);
INSERT INTO `chambres` VALUES (228,'36',111);
INSERT INTO `chambres` VALUES (229,'37',111);
INSERT INTO `chambres` VALUES (230,'38',111);
INSERT INTO `chambres` VALUES (231,'39',111);
INSERT INTO `chambres` VALUES (232,'40',111);
INSERT INTO `chambres` VALUES (233,'41',111);
INSERT INTO `chambres` VALUES (234,'42',111);
INSERT INTO `chambres` VALUES (235,'43',111);
INSERT INTO `chambres` VALUES (236,'44',111);
INSERT INTO `chambres` VALUES (237,'45',111);
INSERT INTO `chambres` VALUES (238,'46',111);
INSERT INTO `chambres` VALUES (239,'47',111);
INSERT INTO `chambres` VALUES (240,'48',111);
INSERT INTO `chambres` VALUES (241,'49',111);
INSERT INTO `chambres` VALUES (242,'50',111);
INSERT INTO `chambres` VALUES (243,'51',111);
INSERT INTO `chambres` VALUES (244,'52',111);
INSERT INTO `chambres` VALUES (245,'53',111);
INSERT INTO `chambres` VALUES (246,'54',111);
INSERT INTO `chambres` VALUES (247,'55',111);
INSERT INTO `chambres` VALUES (248,'56',111);
INSERT INTO `chambres` VALUES (249,'57',111);
INSERT INTO `chambres` VALUES (250,'58',111);
INSERT INTO `chambres` VALUES (251,'59',111);
INSERT INTO `chambres` VALUES (252,'60',111);
INSERT INTO `chambres` VALUES (253,'61',111);
INSERT INTO `chambres` VALUES (254,'62',111);
INSERT INTO `chambres` VALUES (255,'63',111);
INSERT INTO `chambres` VALUES (256,'11',112);
INSERT INTO `chambres` VALUES (257,'12',112);
INSERT INTO `chambres` VALUES (258,'13',112);
INSERT INTO `chambres` VALUES (259,'14',112);
INSERT INTO `chambres` VALUES (260,'15',112);
INSERT INTO `chambres` VALUES (261,'16',112);
INSERT INTO `chambres` VALUES (262,'17',112);
INSERT INTO `chambres` VALUES (263,'18',112);
INSERT INTO `chambres` VALUES (264,'19',112);
INSERT INTO `chambres` VALUES (265,'20',112);
INSERT INTO `chambres` VALUES (266,'21',112);
INSERT INTO `chambres` VALUES (267,'22',112);
INSERT INTO `chambres` VALUES (268,'23',112);
INSERT INTO `chambres` VALUES (269,'24',112);
INSERT INTO `chambres` VALUES (270,'25',112);
INSERT INTO `chambres` VALUES (271,'26',112);
INSERT INTO `chambres` VALUES (272,'27',112);
INSERT INTO `chambres` VALUES (273,'28',112);
INSERT INTO `chambres` VALUES (274,'29',112);
INSERT INTO `chambres` VALUES (275,'30',112);
INSERT INTO `chambres` VALUES (276,'31',112);
INSERT INTO `chambres` VALUES (277,'32',112);
INSERT INTO `chambres` VALUES (278,'33',112);
INSERT INTO `chambres` VALUES (279,'34',112);
INSERT INTO `chambres` VALUES (280,'35',112);
INSERT INTO `chambres` VALUES (281,'36',112);
INSERT INTO `chambres` VALUES (282,'37',112);
INSERT INTO `chambres` VALUES (283,'38',112);
INSERT INTO `chambres` VALUES (284,'39',112);
INSERT INTO `chambres` VALUES (285,'40',112);
INSERT INTO `chambres` VALUES (286,'41',112);
INSERT INTO `chambres` VALUES (287,'42',112);
INSERT INTO `chambres` VALUES (288,'43',112);
INSERT INTO `chambres` VALUES (289,'44',112);
INSERT INTO `chambres` VALUES (290,'45',112);
INSERT INTO `chambres` VALUES (291,'46',112);
INSERT INTO `chambres` VALUES (292,'47',112);
INSERT INTO `chambres` VALUES (293,'48',112);
INSERT INTO `chambres` VALUES (294,'49',112);
INSERT INTO `chambres` VALUES (295,'50',112);
INSERT INTO `chambres` VALUES (296,'51',112);
INSERT INTO `chambres` VALUES (297,'52',112);
INSERT INTO `chambres` VALUES (298,'53',112);
INSERT INTO `chambres` VALUES (299,'54',112);
INSERT INTO `chambres` VALUES (300,'55',112);
INSERT INTO `chambres` VALUES (301,'56',112);
INSERT INTO `chambres` VALUES (302,'57',112);
INSERT INTO `chambres` VALUES (303,'58',112);
INSERT INTO `chambres` VALUES (304,'59',112);
INSERT INTO `chambres` VALUES (305,'11',120);
INSERT INTO `chambres` VALUES (306,'12',120);
INSERT INTO `chambres` VALUES (307,'13',120);
INSERT INTO `chambres` VALUES (308,'14',120);
INSERT INTO `chambres` VALUES (309,'15',120);
INSERT INTO `chambres` VALUES (310,'16',120);
INSERT INTO `chambres` VALUES (311,'17',120);
INSERT INTO `chambres` VALUES (312,'18',120);
INSERT INTO `chambres` VALUES (313,'19',120);
INSERT INTO `chambres` VALUES (314,'20',120);
INSERT INTO `chambres` VALUES (315,'21',120);
INSERT INTO `chambres` VALUES (316,'22',120);
INSERT INTO `chambres` VALUES (317,'23',120);
INSERT INTO `chambres` VALUES (318,'24',120);
INSERT INTO `chambres` VALUES (319,'25',120);
INSERT INTO `chambres` VALUES (320,'26',120);
INSERT INTO `chambres` VALUES (321,'27',120);
INSERT INTO `chambres` VALUES (322,'28',120);
INSERT INTO `chambres` VALUES (323,'29',120);
INSERT INTO `chambres` VALUES (324,'30',120);
INSERT INTO `chambres` VALUES (325,'31',120);
INSERT INTO `chambres` VALUES (326,'32',120);
INSERT INTO `chambres` VALUES (327,'33',120);
INSERT INTO `chambres` VALUES (328,'34',120);
INSERT INTO `chambres` VALUES (329,'35',120);
INSERT INTO `chambres` VALUES (330,'36',120);
INSERT INTO `chambres` VALUES (331,'37',120);
INSERT INTO `chambres` VALUES (332,'38',120);
INSERT INTO `chambres` VALUES (333,'39',120);
INSERT INTO `chambres` VALUES (334,'40',120);
INSERT INTO `chambres` VALUES (335,'41',120);
INSERT INTO `chambres` VALUES (336,'42',120);
INSERT INTO `chambres` VALUES (337,'43',120);
INSERT INTO `chambres` VALUES (338,'44',120);
INSERT INTO `chambres` VALUES (339,'45',120);
INSERT INTO `chambres` VALUES (340,'46',120);
INSERT INTO `chambres` VALUES (341,'47',120);
INSERT INTO `chambres` VALUES (342,'48',120);
INSERT INTO `chambres` VALUES (343,'49',120);
INSERT INTO `chambres` VALUES (344,'50',120);
INSERT INTO `chambres` VALUES (345,'11',128);
INSERT INTO `chambres` VALUES (346,'12',128);
INSERT INTO `chambres` VALUES (347,'13',128);
INSERT INTO `chambres` VALUES (348,'14',128);
INSERT INTO `chambres` VALUES (349,'15',128);
INSERT INTO `chambres` VALUES (350,'16',128);
INSERT INTO `chambres` VALUES (351,'17',128);
INSERT INTO `chambres` VALUES (352,'18',128);
INSERT INTO `chambres` VALUES (353,'19',128);
INSERT INTO `chambres` VALUES (354,'20',128);
INSERT INTO `chambres` VALUES (355,'21',128);
INSERT INTO `chambres` VALUES (356,'22',128);
INSERT INTO `chambres` VALUES (357,'23',128);
INSERT INTO `chambres` VALUES (358,'24',128);
INSERT INTO `chambres` VALUES (359,'25',128);
INSERT INTO `chambres` VALUES (360,'26',128);
INSERT INTO `chambres` VALUES (361,'27',128);
INSERT INTO `chambres` VALUES (362,'28',128);
INSERT INTO `chambres` VALUES (363,'29',128);
INSERT INTO `chambres` VALUES (364,'30',128);
INSERT INTO `chambres` VALUES (365,'31',128);
INSERT INTO `chambres` VALUES (366,'32',128);
INSERT INTO `chambres` VALUES (367,'33',128);
INSERT INTO `chambres` VALUES (368,'34',128);
INSERT INTO `chambres` VALUES (369,'35',128);
INSERT INTO `chambres` VALUES (370,'36',128);
INSERT INTO `chambres` VALUES (371,'37',128);
INSERT INTO `chambres` VALUES (372,'38',128);
INSERT INTO `chambres` VALUES (373,'39',128);
INSERT INTO `chambres` VALUES (374,'40',128);
INSERT INTO `chambres` VALUES (375,'41',128);
INSERT INTO `chambres` VALUES (376,'42',128);
INSERT INTO `chambres` VALUES (377,'43',128);
INSERT INTO `chambres` VALUES (378,'44',128);
INSERT INTO `chambres` VALUES (379,'45',128);
INSERT INTO `chambres` VALUES (380,'46',128);
INSERT INTO `chambres` VALUES (381,'47',128);
INSERT INTO `chambres` VALUES (382,'48',128);
INSERT INTO `chambres` VALUES (383,'49',128);
INSERT INTO `chambres` VALUES (384,'50',128);
INSERT INTO `chambres` VALUES (385,'51',128);
INSERT INTO `chambres` VALUES (386,'52',128);
INSERT INTO `chambres` VALUES (387,'53',128);
INSERT INTO `chambres` VALUES (388,'54',128);
INSERT INTO `chambres` VALUES (389,'55',128);
INSERT INTO `chambres` VALUES (390,'56',128);
INSERT INTO `chambres` VALUES (391,'57',128);
INSERT INTO `chambres` VALUES (392,'58',128);
INSERT INTO `chambres` VALUES (393,'59',128);
INSERT INTO `chambres` VALUES (394,'60',128);
INSERT INTO `chambres` VALUES (395,'61',128);
INSERT INTO `chambres` VALUES (396,'62',128);
INSERT INTO `chambres` VALUES (397,'63',128);
INSERT INTO `chambres` VALUES (398,'64',128);
INSERT INTO `chambres` VALUES (399,'65',128);
INSERT INTO `chambres` VALUES (400,'11',129);
INSERT INTO `chambres` VALUES (401,'12',129);
INSERT INTO `chambres` VALUES (402,'13',129);
INSERT INTO `chambres` VALUES (403,'14',129);
INSERT INTO `chambres` VALUES (404,'15',129);
INSERT INTO `chambres` VALUES (405,'16',129);
INSERT INTO `chambres` VALUES (406,'17',129);
INSERT INTO `chambres` VALUES (407,'18',129);
INSERT INTO `chambres` VALUES (408,'19',129);
INSERT INTO `chambres` VALUES (409,'20',129);
INSERT INTO `chambres` VALUES (410,'21',129);
INSERT INTO `chambres` VALUES (411,'22',129);
INSERT INTO `chambres` VALUES (412,'23',129);
INSERT INTO `chambres` VALUES (413,'24',129);
INSERT INTO `chambres` VALUES (414,'25',129);
INSERT INTO `chambres` VALUES (415,'26',129);
INSERT INTO `chambres` VALUES (416,'27',129);
INSERT INTO `chambres` VALUES (417,'28',129);
INSERT INTO `chambres` VALUES (418,'29',129);
INSERT INTO `chambres` VALUES (419,'30',129);
INSERT INTO `chambres` VALUES (420,'31',129);
INSERT INTO `chambres` VALUES (421,'32',129);
INSERT INTO `chambres` VALUES (422,'33',129);
INSERT INTO `chambres` VALUES (423,'34',129);
INSERT INTO `chambres` VALUES (424,'35',129);
INSERT INTO `chambres` VALUES (425,'36',129);
INSERT INTO `chambres` VALUES (426,'37',129);
INSERT INTO `chambres` VALUES (427,'38',129);
INSERT INTO `chambres` VALUES (428,'39',129);
INSERT INTO `chambres` VALUES (429,'40',129);
INSERT INTO `chambres` VALUES (430,'41',129);
INSERT INTO `chambres` VALUES (431,'42',129);
INSERT INTO `chambres` VALUES (432,'43',129);
INSERT INTO `chambres` VALUES (433,'44',129);
INSERT INTO `chambres` VALUES (434,'45',129);
INSERT INTO `chambres` VALUES (435,'46',129);
INSERT INTO `chambres` VALUES (436,'47',129);
INSERT INTO `chambres` VALUES (437,'48',129);
INSERT INTO `chambres` VALUES (438,'49',129);
INSERT INTO `chambres` VALUES (439,'50',129);
INSERT INTO `chambres` VALUES (440,'51',129);
INSERT INTO `chambres` VALUES (441,'52',129);
INSERT INTO `chambres` VALUES (442,'53',129);
INSERT INTO `chambres` VALUES (443,'54',129);
INSERT INTO `chambres` VALUES (444,'55',129);
INSERT INTO `chambres` VALUES (445,'56',129);
INSERT INTO `chambres` VALUES (446,'57',129);
INSERT INTO `chambres` VALUES (447,'58',129);
INSERT INTO `chambres` VALUES (448,'59',129);
INSERT INTO `chambres` VALUES (449,'60',129);
INSERT INTO `chambres` VALUES (450,'11',103);
INSERT INTO `chambres` VALUES (451,'12',103);
INSERT INTO `chambres` VALUES (452,'13',103);
INSERT INTO `chambres` VALUES (453,'14',103);
INSERT INTO `chambres` VALUES (454,'15',103);
INSERT INTO `chambres` VALUES (455,'16',103);
INSERT INTO `chambres` VALUES (456,'17',103);
INSERT INTO `chambres` VALUES (457,'18',103);
INSERT INTO `chambres` VALUES (458,'19',103);
INSERT INTO `chambres` VALUES (459,'20',103);
INSERT INTO `chambres` VALUES (460,'21',103);
INSERT INTO `chambres` VALUES (461,'22',103);
INSERT INTO `chambres` VALUES (462,'23',103);
INSERT INTO `chambres` VALUES (463,'24',103);
INSERT INTO `chambres` VALUES (464,'25',103);
INSERT INTO `chambres` VALUES (465,'26',103);
INSERT INTO `chambres` VALUES (466,'27',103);
INSERT INTO `chambres` VALUES (467,'28',103);
INSERT INTO `chambres` VALUES (468,'29',103);
INSERT INTO `chambres` VALUES (469,'30',103);
INSERT INTO `chambres` VALUES (470,'31',103);
INSERT INTO `chambres` VALUES (471,'32',103);
INSERT INTO `chambres` VALUES (472,'33',103);
INSERT INTO `chambres` VALUES (473,'34',103);
INSERT INTO `chambres` VALUES (474,'35',103);
INSERT INTO `chambres` VALUES (475,'36',103);
INSERT INTO `chambres` VALUES (476,'37',103);
INSERT INTO `chambres` VALUES (477,'38',103);
INSERT INTO `chambres` VALUES (478,'39',103);
INSERT INTO `chambres` VALUES (479,'40',103);
INSERT INTO `chambres` VALUES (480,'41',103);
INSERT INTO `chambres` VALUES (481,'42',103);
INSERT INTO `chambres` VALUES (482,'43',103);
INSERT INTO `chambres` VALUES (483,'44',103);
INSERT INTO `chambres` VALUES (484,'45',103);
INSERT INTO `chambres` VALUES (485,'46',103);
INSERT INTO `chambres` VALUES (486,'47',103);
INSERT INTO `chambres` VALUES (487,'48',103);
INSERT INTO `chambres` VALUES (488,'49',103);
INSERT INTO `chambres` VALUES (489,'50',103);
INSERT INTO `chambres` VALUES (490,'51',103);
INSERT INTO `chambres` VALUES (491,'52',103);
INSERT INTO `chambres` VALUES (492,'53',103);
INSERT INTO `chambres` VALUES (493,'54',103);
INSERT INTO `chambres` VALUES (494,'55',103);
INSERT INTO `chambres` VALUES (495,'56',103);
INSERT INTO `chambres` VALUES (496,'57',103);
INSERT INTO `chambres` VALUES (497,'58',103);
INSERT INTO `chambres` VALUES (498,'59',103);
INSERT INTO `chambres` VALUES (499,'60',103);
INSERT INTO `chambres` VALUES (500,'61',103);
INSERT INTO `chambres` VALUES (501,'62',103);
INSERT INTO `chambres` VALUES (502,'63',103);
INSERT INTO `chambres` VALUES (503,'64',103);
INSERT INTO `chambres` VALUES (504,'65',103);
INSERT INTO `chambres` VALUES (505,'66',103);
INSERT INTO `chambres` VALUES (506,'67',103);
INSERT INTO `chambres` VALUES (507,'68',103);
INSERT INTO `chambres` VALUES (508,'11',101);
INSERT INTO `chambres` VALUES (509,'12',101);
INSERT INTO `chambres` VALUES (510,'13',101);
INSERT INTO `chambres` VALUES (511,'14',101);
INSERT INTO `chambres` VALUES (512,'15',101);
INSERT INTO `chambres` VALUES (513,'16',101);
INSERT INTO `chambres` VALUES (514,'17',101);
INSERT INTO `chambres` VALUES (515,'18',101);
INSERT INTO `chambres` VALUES (516,'19',101);
INSERT INTO `chambres` VALUES (517,'20',101);
INSERT INTO `chambres` VALUES (518,'21',101);
INSERT INTO `chambres` VALUES (519,'22',101);
INSERT INTO `chambres` VALUES (520,'23',101);
INSERT INTO `chambres` VALUES (521,'24',101);
INSERT INTO `chambres` VALUES (522,'25',101);
INSERT INTO `chambres` VALUES (523,'26',101);
INSERT INTO `chambres` VALUES (524,'27',101);
INSERT INTO `chambres` VALUES (525,'28',101);
INSERT INTO `chambres` VALUES (526,'29',101);
INSERT INTO `chambres` VALUES (527,'30',101);
INSERT INTO `chambres` VALUES (528,'31',101);
INSERT INTO `chambres` VALUES (529,'32',101);
INSERT INTO `chambres` VALUES (530,'33',101);
INSERT INTO `chambres` VALUES (531,'34',101);
INSERT INTO `chambres` VALUES (532,'35',101);
INSERT INTO `chambres` VALUES (533,'36',101);
INSERT INTO `chambres` VALUES (534,'37',101);
INSERT INTO `chambres` VALUES (535,'38',101);
INSERT INTO `chambres` VALUES (536,'39',101);
INSERT INTO `chambres` VALUES (537,'40',101);
INSERT INTO `chambres` VALUES (538,'41',101);
INSERT INTO `chambres` VALUES (539,'42',101);
INSERT INTO `chambres` VALUES (540,'43',101);
INSERT INTO `chambres` VALUES (541,'44',101);
INSERT INTO `chambres` VALUES (542,'45',101);
INSERT INTO `chambres` VALUES (543,'46',101);
INSERT INTO `chambres` VALUES (544,'47',101);
INSERT INTO `chambres` VALUES (545,'48',101);
INSERT INTO `chambres` VALUES (546,'49',101);
INSERT INTO `chambres` VALUES (547,'50',101);
INSERT INTO `chambres` VALUES (548,'51',101);
INSERT INTO `chambres` VALUES (549,'52',101);
INSERT INTO `chambres` VALUES (550,'53',101);
INSERT INTO `chambres` VALUES (551,'54',101);
INSERT INTO `chambres` VALUES (552,'55',101);
INSERT INTO `chambres` VALUES (553,'56',101);
INSERT INTO `chambres` VALUES (554,'57',101);
INSERT INTO `chambres` VALUES (555,'58',101);
INSERT INTO `chambres` VALUES (556,'59',101);
INSERT INTO `chambres` VALUES (557,'60',101);
INSERT INTO `chambres` VALUES (558,'61',101);
INSERT INTO `chambres` VALUES (559,'62',101);
INSERT INTO `chambres` VALUES (560,'63',101);
INSERT INTO `chambres` VALUES (561,'64',101);
INSERT INTO `chambres` VALUES (562,'65',101);
INSERT INTO `chambres` VALUES (563,'11',135);
INSERT INTO `chambres` VALUES (564,'12',135);
INSERT INTO `chambres` VALUES (565,'13',135);
INSERT INTO `chambres` VALUES (566,'14',135);
INSERT INTO `chambres` VALUES (567,'15',135);
INSERT INTO `chambres` VALUES (568,'16',135);
INSERT INTO `chambres` VALUES (569,'17',135);
INSERT INTO `chambres` VALUES (570,'18',135);
INSERT INTO `chambres` VALUES (571,'19',135);
INSERT INTO `chambres` VALUES (572,'20',135);
INSERT INTO `chambres` VALUES (573,'21',135);
INSERT INTO `chambres` VALUES (574,'22',135);
INSERT INTO `chambres` VALUES (575,'23',135);
INSERT INTO `chambres` VALUES (576,'24',135);
INSERT INTO `chambres` VALUES (577,'25',135);
INSERT INTO `chambres` VALUES (578,'26',135);
INSERT INTO `chambres` VALUES (579,'27',135);
INSERT INTO `chambres` VALUES (580,'28',135);
INSERT INTO `chambres` VALUES (581,'29',135);
INSERT INTO `chambres` VALUES (582,'30',135);
INSERT INTO `chambres` VALUES (583,'31',135);
INSERT INTO `chambres` VALUES (584,'32',135);
INSERT INTO `chambres` VALUES (585,'33',135);
INSERT INTO `chambres` VALUES (586,'34',135);
INSERT INTO `chambres` VALUES (587,'35',135);
INSERT INTO `chambres` VALUES (588,'36',135);
INSERT INTO `chambres` VALUES (589,'37',135);
INSERT INTO `chambres` VALUES (590,'38',135);
INSERT INTO `chambres` VALUES (591,'39',135);
INSERT INTO `chambres` VALUES (592,'40',135);
INSERT INTO `chambres` VALUES (593,'41',135);
INSERT INTO `chambres` VALUES (594,'42',135);
INSERT INTO `chambres` VALUES (595,'43',135);
INSERT INTO `chambres` VALUES (596,'44',135);
INSERT INTO `chambres` VALUES (597,'45',135);
INSERT INTO `chambres` VALUES (598,'46',135);
INSERT INTO `chambres` VALUES (599,'47',135);
INSERT INTO `chambres` VALUES (600,'48',135);
INSERT INTO `chambres` VALUES (601,'49',135);
INSERT INTO `chambres` VALUES (602,'50',135);
INSERT INTO `chambres` VALUES (603,'51',135);
INSERT INTO `chambres` VALUES (604,'52',135);
INSERT INTO `chambres` VALUES (605,'53',135);
INSERT INTO `chambres` VALUES (606,'54',135);
INSERT INTO `chambres` VALUES (607,'55',135);
INSERT INTO `chambres` VALUES (608,'56',135);
INSERT INTO `chambres` VALUES (609,'57',135);
INSERT INTO `chambres` VALUES (610,'58',135);
INSERT INTO `chambres` VALUES (611,'59',135);
INSERT INTO `chambres` VALUES (612,'60',135);
INSERT INTO `chambres` VALUES (613,'61',135);
INSERT INTO `chambres` VALUES (614,'62',135);
INSERT INTO `chambres` VALUES (615,'63',135);
INSERT INTO `chambres` VALUES (616,'64',135);
INSERT INTO `chambres` VALUES (617,'65',135);
INSERT INTO `chambres` VALUES (618,'11',140);
INSERT INTO `chambres` VALUES (619,'12',140);
INSERT INTO `chambres` VALUES (620,'13',140);
INSERT INTO `chambres` VALUES (621,'14',140);
INSERT INTO `chambres` VALUES (622,'15',140);
INSERT INTO `chambres` VALUES (623,'16',140);
INSERT INTO `chambres` VALUES (624,'17',140);
INSERT INTO `chambres` VALUES (625,'18',140);
INSERT INTO `chambres` VALUES (626,'19',140);
INSERT INTO `chambres` VALUES (627,'20',140);
INSERT INTO `chambres` VALUES (628,'21',140);
INSERT INTO `chambres` VALUES (629,'22',140);
INSERT INTO `chambres` VALUES (630,'23',140);
INSERT INTO `chambres` VALUES (631,'24',140);
INSERT INTO `chambres` VALUES (632,'25',140);
INSERT INTO `chambres` VALUES (633,'26',140);
INSERT INTO `chambres` VALUES (634,'27',140);
INSERT INTO `chambres` VALUES (635,'28',140);
INSERT INTO `chambres` VALUES (636,'29',140);
INSERT INTO `chambres` VALUES (637,'30',140);
INSERT INTO `chambres` VALUES (638,'31',140);
INSERT INTO `chambres` VALUES (639,'32',140);
INSERT INTO `chambres` VALUES (640,'33',140);
INSERT INTO `chambres` VALUES (641,'34',140);
INSERT INTO `chambres` VALUES (642,'35',140);
INSERT INTO `chambres` VALUES (643,'36',140);
INSERT INTO `chambres` VALUES (644,'37',140);
INSERT INTO `chambres` VALUES (645,'38',140);
INSERT INTO `chambres` VALUES (646,'39',140);
INSERT INTO `chambres` VALUES (647,'40',140);
INSERT INTO `chambres` VALUES (648,'41',140);
INSERT INTO `chambres` VALUES (649,'42',140);
INSERT INTO `chambres` VALUES (650,'43',140);
INSERT INTO `chambres` VALUES (651,'44',140);
INSERT INTO `chambres` VALUES (652,'45',140);
INSERT INTO `chambres` VALUES (653,'46',140);
INSERT INTO `chambres` VALUES (654,'47',140);
INSERT INTO `chambres` VALUES (655,'48',140);
INSERT INTO `chambres` VALUES (656,'49',140);
INSERT INTO `chambres` VALUES (657,'50',140);
INSERT INTO `chambres` VALUES (658,'51',140);
INSERT INTO `chambres` VALUES (659,'52',140);
INSERT INTO `chambres` VALUES (660,'53',140);
INSERT INTO `chambres` VALUES (661,'54',140);
INSERT INTO `chambres` VALUES (662,'55',140);
INSERT INTO `chambres` VALUES (663,'56',140);
INSERT INTO `chambres` VALUES (664,'57',140);
INSERT INTO `chambres` VALUES (665,'58',140);
INSERT INTO `chambres` VALUES (666,'59',140);
INSERT INTO `chambres` VALUES (667,'60',140);
INSERT INTO `chambres` VALUES (668,'61',140);
INSERT INTO `chambres` VALUES (669,'62',140);
INSERT INTO `chambres` VALUES (670,'63',140);
INSERT INTO `chambres` VALUES (671,'64',140);
INSERT INTO `chambres` VALUES (672,'11',110);
INSERT INTO `chambres` VALUES (673,'12',110);
INSERT INTO `chambres` VALUES (674,'13',110);
INSERT INTO `chambres` VALUES (675,'14',110);
INSERT INTO `chambres` VALUES (676,'15',110);
INSERT INTO `chambres` VALUES (677,'16',110);
INSERT INTO `chambres` VALUES (678,'17',110);
INSERT INTO `chambres` VALUES (679,'18',110);
INSERT INTO `chambres` VALUES (680,'19',110);
INSERT INTO `chambres` VALUES (681,'20',110);
INSERT INTO `chambres` VALUES (682,'21',110);
INSERT INTO `chambres` VALUES (683,'22',110);
INSERT INTO `chambres` VALUES (684,'23',110);
INSERT INTO `chambres` VALUES (685,'24',110);
INSERT INTO `chambres` VALUES (686,'25',110);
INSERT INTO `chambres` VALUES (687,'26',110);
INSERT INTO `chambres` VALUES (688,'27',110);
INSERT INTO `chambres` VALUES (689,'28',110);
INSERT INTO `chambres` VALUES (690,'29',110);
INSERT INTO `chambres` VALUES (691,'30',110);
INSERT INTO `chambres` VALUES (692,'31',110);
INSERT INTO `chambres` VALUES (693,'32',110);
INSERT INTO `chambres` VALUES (694,'33',110);
INSERT INTO `chambres` VALUES (695,'34',110);
INSERT INTO `chambres` VALUES (696,'35',110);
INSERT INTO `chambres` VALUES (697,'36',110);
INSERT INTO `chambres` VALUES (698,'37',110);
INSERT INTO `chambres` VALUES (699,'38',110);
INSERT INTO `chambres` VALUES (700,'39',110);
INSERT INTO `chambres` VALUES (701,'40',110);
INSERT INTO `chambres` VALUES (702,'41',110);
INSERT INTO `chambres` VALUES (703,'42',110);
INSERT INTO `chambres` VALUES (704,'43',110);
INSERT INTO `chambres` VALUES (705,'44',110);
INSERT INTO `chambres` VALUES (706,'45',110);
INSERT INTO `chambres` VALUES (707,'46',110);
INSERT INTO `chambres` VALUES (708,'47',110);
INSERT INTO `chambres` VALUES (709,'48',110);
INSERT INTO `chambres` VALUES (710,'49',110);
INSERT INTO `chambres` VALUES (711,'50',110);
INSERT INTO `chambres` VALUES (712,'51',110);
INSERT INTO `chambres` VALUES (713,'52',110);
INSERT INTO `chambres` VALUES (714,'53',110);
INSERT INTO `chambres` VALUES (715,'54',110);
/*!40000 ALTER TABLE `chambres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(30) DEFAULT NULL,
  `mail` varchar(50) DEFAULT NULL,
  `motpasse` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES (1,'GIRAUD','kevin.giraud@gmail.com','$2y$12$xv08XFg8NpMngFg4IQ8M.u8dJTbr61IyWJADYwRGpse7YpvYi2EUa');
INSERT INTO `clients` VALUES (2,'LENOIR','lea.lenoir@gmail.com','$2y$12$hywmk5BM93lgHitOHCX3Fud.HbWmMZOCJRTknbXH75B7GTrd9b.0e');
INSERT INTO `clients` VALUES (3,'MERAD','smail.merad@yahoo.fr','$2y$12$HrNNSFLctH9aI51m63bNFuizYc41wVu6/kRJAozwCHAfxyr4zWDQW');
INSERT INTO `clients` VALUES (4,'DUPONT','julie.dupont@gmail.com','$2y$12$1Ym.PSwsRmLvVhdythQlL.f65a/W4q0uSQ2N8yhMm22PR/2xrxG6C');
INSERT INTO `clients` VALUES (5,'MARTIN','thomas.martin@orange.fr','$2y$12$W2NpDQTiutJn7w8Udg1zlelqZti97MzpeH06MKe4uHCHquYiIu7Gy');
INSERT INTO `clients` VALUES (6,'BERNARD','camille.bernard@free.fr','$2y$12$1AVDRABa4Cdt63nabilGA.joQDoJo6aw9jJIKdkXcoc7ihBykQOhO');
INSERT INTO `clients` VALUES (7,'PETIT','lucas.petit@gmail.com','$2y$12$eLH0XByuHfv/dtx.YAHXaOxUjzJiRFhBUYLPhDHUBIxtQ4BwLXagC');
INSERT INTO `clients` VALUES (8,'ROUSSEAU','emma.rousseau@hotmail.fr','$2y$12$dF.LOwCSnj7rSIVtFUriD.lYpKJFX9f9DVhj7uH8xYpqzAjL/y0Ei');
INSERT INTO `clients` VALUES (9,'FAURE','hugo.faure@laposte.net','$2y$12$99Z/M82Wz/AQJjB5RKhTfOB81fi6nIZXQXrou3TbnUH5Qxj0J.MYi');
INSERT INTO `clients` VALUES (10,'MOREAU','chloe.moreau@gmail.com','$2y$12$QzU/pTHMBwwuAxWlPVZvTO3PJY7RY0UQJICvInuUHiZ0r7AOJyloW');
INSERT INTO `clients` VALUES (11,'LAMBERT','nathan.lambert@yahoo.fr','$2y$12$VAESGRe7xx.qqj3pBoKB/u3bT6UnPaqzyW5R2xks56npjtkSonhKW');
INSERT INTO `clients` VALUES (12,'GARNIER','ines.garnier@gmail.com','$2y$12$3bY6C94DY3etv1pEVbQ9TeWSidgcZazeGUGFRujDdO/3G5Y08ivJ.');
INSERT INTO `clients` VALUES (13,'CHEVALIER','louis.chevalier@sfr.fr','$2y$12$AK6sn4voK9viotUOf8ZTu.F92erqTsE0r2tJlXZ6/dkUNPkfM8kj.');
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipement_hotel`
--

DROP TABLE IF EXISTS `equipement_hotel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipement_hotel` (
  `hotel_id` int NOT NULL,
  `equipement_id` int NOT NULL,
  PRIMARY KEY (`hotel_id`,`equipement_id`),
  KEY `FK_equipement_hotel_equipement` (`equipement_id`),
  CONSTRAINT `FK_equipement_hotel_equipement` FOREIGN KEY (`equipement_id`) REFERENCES `equipements` (`id`),
  CONSTRAINT `FK_equipement_hotel_hotel` FOREIGN KEY (`hotel_id`) REFERENCES `hotels` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipement_hotel`
--

LOCK TABLES `equipement_hotel` WRITE;
/*!40000 ALTER TABLE `equipement_hotel` DISABLE KEYS */;
INSERT INTO `equipement_hotel` VALUES (101,15);
INSERT INTO `equipement_hotel` VALUES (103,15);
INSERT INTO `equipement_hotel` VALUES (105,15);
INSERT INTO `equipement_hotel` VALUES (106,15);
INSERT INTO `equipement_hotel` VALUES (107,15);
INSERT INTO `equipement_hotel` VALUES (108,15);
INSERT INTO `equipement_hotel` VALUES (110,15);
INSERT INTO `equipement_hotel` VALUES (111,15);
INSERT INTO `equipement_hotel` VALUES (112,15);
INSERT INTO `equipement_hotel` VALUES (120,15);
INSERT INTO `equipement_hotel` VALUES (128,15);
INSERT INTO `equipement_hotel` VALUES (129,15);
INSERT INTO `equipement_hotel` VALUES (135,15);
INSERT INTO `equipement_hotel` VALUES (140,15);
INSERT INTO `equipement_hotel` VALUES (105,18);
INSERT INTO `equipement_hotel` VALUES (107,18);
INSERT INTO `equipement_hotel` VALUES (108,18);
INSERT INTO `equipement_hotel` VALUES (110,18);
INSERT INTO `equipement_hotel` VALUES (111,18);
INSERT INTO `equipement_hotel` VALUES (101,21);
INSERT INTO `equipement_hotel` VALUES (103,21);
INSERT INTO `equipement_hotel` VALUES (105,21);
INSERT INTO `equipement_hotel` VALUES (106,21);
INSERT INTO `equipement_hotel` VALUES (107,21);
INSERT INTO `equipement_hotel` VALUES (108,21);
INSERT INTO `equipement_hotel` VALUES (110,21);
INSERT INTO `equipement_hotel` VALUES (111,21);
INSERT INTO `equipement_hotel` VALUES (112,21);
INSERT INTO `equipement_hotel` VALUES (120,21);
INSERT INTO `equipement_hotel` VALUES (128,21);
INSERT INTO `equipement_hotel` VALUES (129,21);
INSERT INTO `equipement_hotel` VALUES (135,21);
INSERT INTO `equipement_hotel` VALUES (140,21);
INSERT INTO `equipement_hotel` VALUES (105,24);
INSERT INTO `equipement_hotel` VALUES (108,24);
INSERT INTO `equipement_hotel` VALUES (110,24);
INSERT INTO `equipement_hotel` VALUES (112,24);
INSERT INTO `equipement_hotel` VALUES (120,24);
INSERT INTO `equipement_hotel` VALUES (135,24);
INSERT INTO `equipement_hotel` VALUES (105,29);
INSERT INTO `equipement_hotel` VALUES (106,29);
INSERT INTO `equipement_hotel` VALUES (111,29);
INSERT INTO `equipement_hotel` VALUES (129,29);
INSERT INTO `equipement_hotel` VALUES (140,29);
INSERT INTO `equipement_hotel` VALUES (101,35);
INSERT INTO `equipement_hotel` VALUES (105,35);
INSERT INTO `equipement_hotel` VALUES (106,35);
INSERT INTO `equipement_hotel` VALUES (108,35);
INSERT INTO `equipement_hotel` VALUES (110,35);
INSERT INTO `equipement_hotel` VALUES (111,35);
INSERT INTO `equipement_hotel` VALUES (112,35);
INSERT INTO `equipement_hotel` VALUES (129,35);
INSERT INTO `equipement_hotel` VALUES (135,35);
INSERT INTO `equipement_hotel` VALUES (101,38);
INSERT INTO `equipement_hotel` VALUES (103,38);
INSERT INTO `equipement_hotel` VALUES (105,38);
INSERT INTO `equipement_hotel` VALUES (106,38);
INSERT INTO `equipement_hotel` VALUES (107,38);
INSERT INTO `equipement_hotel` VALUES (108,38);
INSERT INTO `equipement_hotel` VALUES (110,38);
INSERT INTO `equipement_hotel` VALUES (111,38);
INSERT INTO `equipement_hotel` VALUES (112,38);
INSERT INTO `equipement_hotel` VALUES (120,38);
INSERT INTO `equipement_hotel` VALUES (128,38);
INSERT INTO `equipement_hotel` VALUES (129,38);
INSERT INTO `equipement_hotel` VALUES (135,38);
INSERT INTO `equipement_hotel` VALUES (140,38);
INSERT INTO `equipement_hotel` VALUES (101,40);
INSERT INTO `equipement_hotel` VALUES (105,40);
INSERT INTO `equipement_hotel` VALUES (128,40);
INSERT INTO `equipement_hotel` VALUES (140,40);
INSERT INTO `equipement_hotel` VALUES (105,44);
INSERT INTO `equipement_hotel` VALUES (105,46);
INSERT INTO `equipement_hotel` VALUES (111,46);
INSERT INTO `equipement_hotel` VALUES (112,46);
/*!40000 ALTER TABLE `equipement_hotel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipements`
--

DROP TABLE IF EXISTS `equipements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipements` (
  `id` int NOT NULL,
  `libelle` varchar(50) DEFAULT NULL,
  `logo` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipements`
--

LOCK TABLES `equipements` WRITE;
/*!40000 ALTER TABLE `equipements` DISABLE KEYS */;
INSERT INTO `equipements` VALUES (15,'Wifi','wifi.png');
INSERT INTO `equipements` VALUES (18,'Animaux admis','animaux.png');
INSERT INTO `equipements` VALUES (21,'Petit Déjeuner','petitdejeuner.png');
INSERT INTO `equipements` VALUES (24,'Bar','bar.png');
INSERT INTO `equipements` VALUES (29,'Restaurant','restaurant.png');
INSERT INTO `equipements` VALUES (35,'Climatisation','climatisation.png');
INSERT INTO `equipements` VALUES (38,'Parking','parking.png');
INSERT INTO `equipements` VALUES (40,'Salle de réunion','sallereunion.png');
INSERT INTO `equipements` VALUES (44,'Accès handicapés','handicapes.png');
INSERT INTO `equipements` VALUES (46,'Piscine','piscine.png');
/*!40000 ALTER TABLE `equipements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
-- Table structure for table `hotels`
--

DROP TABLE IF EXISTS `hotels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotels` (
  `id` int NOT NULL,
  `nom` varchar(50) DEFAULT NULL,
  `rue1` varchar(100) DEFAULT NULL,
  `rue2` varchar(100) DEFAULT NULL,
  `cp` varchar(10) DEFAULT NULL,
  `ville` varchar(50) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `descourt` text,
  `deslong` text,
  `prix` float DEFAULT NULL,
  `motpasse` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hotels`
--

LOCK TABLES `hotels` WRITE;
/*!40000 ALTER TABLE `hotels` DISABLE KEYS */;
INSERT INTO `hotels` VALUES (101,'MACON - CENTRE','1 Rue Bigonnet',NULL,'71000','MACON','+33 (0)3 85 38 18 10','Hôtel entièrement rénové ! Au centre-gare de Mâcon, nous saurons vous faire allier déplacement professionnel et plaisir de la connaissance !','Offrant une télévision à écran plat dans les chambres et une connexion Wi-Fi gratuite, l\'hôtel  Le Temple propose des équipements modernes et un accueil chaleureux. Les chambres sont confortables et disposent de salle de bains privée et de tout le confort moderne. Démarrez la journée en beauté en dégustant un petit déjeuner buffet savoureux et copieux.',60,'$2y$12$RxfDWUbqOFEES1qir0q2TuEKgjuZpenD/AQKAq4ETNpEyIoxhiCJC');
INSERT INTO `hotels` VALUES (103,'MACON - NORD','73, rue de Barbentane','Sennecé-les-Mâcon','71000','MACON','+33 (0)3 85 13 63 00','L\'hôtel Mâcon Nord propose un hébergement confortable et un accueil chaleureux et convivial à l\'entrée de l\'autoroute A6','Les chambres confortables sont dotées d\'une salle de bains privative, d\'une télévision et d\'un téléphone. L\'accès Internet sans fil est disponible dans les parties communes et un parking gratuit est disponible sur place. Dans la matinée, profitez du petit déjeuner buffet copieux.',56,'$2y$12$6/yvm8NkfWd90qyaYc9a4OZ9tpc45pJC2C4t3DH1H1aIYZyPANK0q');
INSERT INTO `hotels` VALUES (105,'LYON - DARDILLY','15 Chemin de Gargantua','Sortie: 33b Dardilly-Porte de lyon','69570','DARDILLY','+33 (0)4 78 66 77 77','L\'hôtel Lyon Nord Dardilly, entièrement rénové en 2011, est situé à 11 kilomètres du centre-ville de Lyon.','L\'hôtel, entièrement rénové en 2015, propose un restaurant-bar, un parking gratuit et une connexion Wi-Fi gratuite dans chaque chambre. Le Lyon Nord Dardilly dispose de 60 chambres avec terrasse et télévision par satellite et par câble. Vous pourrez choisir parmi une sélection de plats traditionnels et régionaux servis dans le restaurant de l\'hôtel. Le Lyon Nord Dardilly se trouve à proximité des musées et des théâtres de Lyon. Vous pourrez également vous rendre dans les Alpes voisines et profiter des pistes de ski et des sentiers de randonnée. L\'hôtel est ouvert 24h/24 et les chambres sont disponibles dès 14H. ATTENTION : Restaurant fermé pour congés du 22/12/14 au 04/01/15 inclus.',70,'$2y$12$9rxh4.kyARitGq5A5nzadODzOJjb64IHKQOQElvn33uLaWRl8Ddde');
INSERT INTO `hotels` VALUES (106,'LYON - VILLEFRANCHE-SUR-SAONE','365 av. Theodore - Braun',NULL,'69400','VILLEFRANCHE-SUR-SAONE','+33 (0)4 74 62 89 13','L\'hotel est situé à Villefranche-sur-Saone, à 15 minutes au nord de Lyon. Vous apprécierez le calme et la convivialité de notre hotel. Les horaires d\'ouverture de la réception sont les suivants : 7H00 à 23H00.','L’hôtel de Villefranche sur Saône, entièrement climatisé, dispose de 50 chambres tout confort, équipées : d’une salle de bain/douche avec toilettes, d’une télévision écran plat LED avec canal+, canal satellite et les chaines internationales, d’un téléphone direct avec réveil automatique ainsi que d’une connexion Wifi gratuite. Dans votre chambre, vous trouverez tout le confort nécessaire dans un cadre moderne et fonctionnel. Vous pourrez également vous restaurer dans notre restaurant où le buffet est à volonté ! Pour vous détendre, un salon ainsi qu’une terrasse ombragée sont à votre disposition. L’hôtel propose un parking privé gratuit fermé la nuit. L\'hôtel de Villefranche sur Saône se situe à 300 m de l’autoroute, à 2 mn du parc des expositions, à 5 mn du centre ville, à 15 mn du centre de Lyon, 30 mn de l’aéroport, et à 20 mn des Dombes (Parc des oiseaux) et du Hameau du Beaujolais. A quelques minutes d’Ars. ',63,'$2y$12$U4..8WQcCpJpbNvqISsihOZtFeMisTkPFQ8wVAEvEso5z9UgJYGp.');
INSERT INTO `hotels` VALUES (107,'LYON - BRON','16 rue Maryse Bastie','','69500','BRON','+33 (0)4 72 37 46 46','L\'Hôtel Lyon-Bron, idéal pour les escales et les voyages d\'affaires courts, jouit d\'un emplacement privilégié à seulement 5 minutes du parc des expositions Eurexpo, à 10 minutes du centre de Lyon et à 15 minutes de l\'aéroport international Lyon Saint Exupéry.','Nous vous proposons 50 chambres non-fumeurs tout confort, climatisées, avec WIFI gratuit et un parking fermé sous surveillance vidéo enregistrée. Nous nous ferons un plaisir de vous accueillir pour vos séjours professionnels et touristiques. L\'hôtel dispose aussi d\'un bar avec terrasse et d\'un parking privé avec système de vidéosurveillance. Plusieurs restaurants sont accessibles à proximité de cet établissement.',70,'$2y$12$RxTDjKK6gG7edhVv3fsmDewupbjVjY3p2ln89v8yin/EEWPqKzcKi');
INSERT INTO `hotels` VALUES (108,'LYON - GIVORS','Centre Commercial des 2 vallees','Rue de la paix','69700','GIVORS','+33 (0)4 72 24 15 56','L\'hotel Lyon-Givors vous accueille dans la périphérie de Lyon. Vous apprécierez l\'accueil chaleureux et amical de notre équipe.','Nous vous proposons 27 chambres tout confort, équipées de salle de bain et télévision satellite. Venez vous détendre au bar ou prendre un verre sur la terrasse. Idéal pour vos voyages ou vos soirées étapes, vous trouverez ici le confort et la douceur de vivre. Lyon capitale historique et gastronomique à 15 min. Eurexpo à 30 min',61,'$2y$12$J0cLndy3YpRsK4qZ1Eyh/u0iiWaHHHhUSgCUZ5GRBIV85R1scD1J6');
INSERT INTO `hotels` VALUES (110,'BOURG-EN-BRESSE - VIRIAT','694 rue des Vareys','Parc de la Chambiere','01440','VIRIAT','+33 (0)4 74 45 11 35','Situé sur une zone d’activité, à proximité du nœud autoroutier A39, 40 et 42, l’hôtel ffre une position stratégique d’où que vous veniez.','L\'Hôtel Bourg En Bresse vous propose des chambres confortables à des tarifs abordables à proximité de l\'autoroute, à 3 kilomètres du centre-ville et à 4 kilomètres de la gare. Vous pourrez profiter de la connexion Wi-Fi gratuite illimitée et du parking privé gratuit. Les chambres possèdent une salle de bains privative avec douche, lavabo et toilettes, un espace de travail, une télévision à écran plat et la climatisation en été. Certaines chambres comprennent des toilettes privées et des douches communes. Hôtel non fumeur. Merci de nous informer au préalable pour toute arrivée en dehors des horaires d\'ouverture de la réception (ouvert de 7h-12h et 17h-21h). Les chambres doivent être libérées à 11h00 le jour du départ. Les animaux sont admis.',45,'$2y$12$5sCLXqk4LmaPhPrmve.lselufoeDh.zuJ8lQpe7VGlPUOPK/TP5p6');
INSERT INTO `hotels` VALUES (111,'DIJON - NORD','4 rue des Ardennes','Village Auto','21000','DIJON','+33 (0)3 80 78 90 80','L\'hôtel Dijon vous attend pour vous offrir un accueil à la fois chaleureux et personnel. L\'hôtel est idéal pour un séjour en famille ou entre amis, et y passer un agréable moment.','L\'Hôtel Dijon Nord vous accueille 24h/24 dans ses 53 chambres non fumeur, entièrement équipées et climatisées avec l\'accès wifi gratuit. Nous disposons également de chambres familiales et communicantes. Toute l\'équipe de notre restaurant aura le plaisir de vous accueillir tous les jours (sauf le Samedi midi et Dimanche midi) pour vous servir des spécialités bourguignonnes, des grillades, pizzas, salades... Dès les beaux jours vous pourrez profiter de notre terrasse ainsi que de la piscine extérieur.',68,'$2y$12$vmgpLTUQHHCvNo8DU1boROmNJqkFHN555FH26b8jI8627f5abquY6');
INSERT INTO `hotels` VALUES (112,'DIJON - MARSANNAY','84 Route de Beaune',NULL,'21160','MARSANNAY-LA-COTE','+33 (0)3 80 51 10 00','Situé à quelques minutes de Dijon, l\'hôtel Superior sera le point de départ pour découvrir la route des Grands Crus de Bourgogne, le prestigieux Palais de ses Grands Ducs et le centre médiéval de la ville.','Le Superior vous propose 49 chambres climatisées, toutes équipées de salle de bain et wc privés, Wifi gratuit, téléviseur LCD, canal+, canal sat et téléphone direct, dont 2 chambres accessibles aux personnes à mobilité réduite. Vous aurez un large choix de chambres doubles, triples et quadruples. A la belle saison vous apprécierez la piscine chauffée. Un parking fermé sous vidéo surveillance est à votre disposition.',78,'$2y$12$o8p5SHVUwm5M2o2ULSqZ9ux5CqLveikg9cSU8fsMKfruJIiQJZo4.');
INSERT INTO `hotels` VALUES (120,'GRIGNY','10 Avenue des Tuileries',NULL,'91350','GRIGNY','+33 (0)1 69 43 53 33','Notre hôtel, situé à proximité de l\'autoroute A6, à 15 min de l\'aéroport d\'Orly et à 2 minutes à pied de la ligne D du RER, est ouvert 24/24 7/7j.','L\'hôtel propose un hébergement de qualité à un prix abordable. Toutes les chambres, à la décoration sobre et brillante, sont spacieuses et confortables. Elles sont toutes dotées d\'équipements modernes, comme la salle de bains privative, la télévision satellite et l\'accès Internet sans fil.',66,'$2y$12$q0cotvaPf/bUlMQR1BkfpuKbqN7tCBTvdqzXvuReMpz3zEmtWUGiq');
INSERT INTO `hotels` VALUES (128,'CHILLY MAZARIN','4 rue Denis Papin','ZI La Vigne aux Loups','91380','CHILLY - MAZARIN','+33 (0)1 69 09 02 22','Situé à proximité de l\'aéroport Paris Orly, entre les autoroutes A6 et A10, , l\'hôtel de Chilly Mazarin vous accueille dans une de ses 80 chambres.','L\'hôtel propose des chambres spacieuses dotées de 1 à 2 lits et d\'une connexion WiFi gratuite. Ses chambres offrent des espaces de vie confortables, parfaits pour une étape ou un séjour de courte durée dans la région. La station de RER toute proche vous place à mi-chemin du Château de Versailles et du centre de Paris. L\'aéroport de Paris-Orly se trouve à seulement 10 minutes de l\'hôtel.',65,'$2y$12$7eV.XGHBlquIsahPX7O02eT5FpD4uEKiygCVCnVlowj0MtNKR1p/a');
INSERT INTO `hotels` VALUES (129,'ANTONY','1 rue Alexis de Tocqueville',NULL,'92160','ANTONY','+33 (0)1 55 59 98 46','Cet hôtel se trouve à Antony, à quelques minutes de route des autoroutes A6 et A10, et à 10 minutes de l\'aéroport d\'Orly.','Chaque chambre comprend une connexion Wi-Fi gratuite, la télévision par satellite, Canal+ et une salle de bains. Un petit déjeuner buffet est proposé en matinée et le restaurant de l\'hôtel sert des plats de saison pour le déjeuner et le dîner. En soirée, vous pouvez vous détendre dans le bar de l\'Hôtel Antony Superior. L\'Hôtel se trouve à 1,5 km de la station de RER Fontaine-Michalon, qui permet de rejoindre le centre de Paris. En voiture, la capitale est accessible en 20 minutes.',94,'$2y$12$skDnTHINYn029Ux3TB78fubusP.8KFuS.qwVk4n2tV7bpONOZ8vL2');
INSERT INTO `hotels` VALUES (135,'RAMBOUILLET','Rue Joseph Jacquart',NULL,'78120','RAMBOUILLET','+33 (0)1 34 94 90 26','Notre hôtel vous accueille pour une halte reposante à 50km de Paris et à proximité de l\'aéroport d\'Orly.','Cet hôtel propose un hébergement économique en périphérie de Rambouillet et près du parc naturel régional de la Haute Vallée de Chevreuse. Une connexion Wi-Fi gratuite est disponible dans tout l\'établissement. Chaque chambre de l\'Hôtel  Rambouillet possède une salle de bain privative et une télévision avec les chaînes satellite. L\'Hôtel  Rambouillet occupe un emplacement idéal, à 2,5 km du centre-ville et de la gare de Rambouillet. Il se trouve également à 40 minutes de route de l\'aéroport de Paris-Orly et est facilement accessible depuis l\'autoroute N10. Les clients voyageant en voiture apprécieront le parking gratuit.',66,'$2y$12$V4riB7Oyflf3eCzMws/z5efqOhVbLwp4iAN/g8shcJasXCgQ5amXS');
INSERT INTO `hotels` VALUES (140,'TRAPPES','Rue gaston Monmousseau','Z.A. de Trappes Elancourt','78190','TRAPPES','+33 (0)1 30 50 82 42','A 5 minutes du centre-ville, 10 minutes du Vélodrome National de Saint Quentin en Yvelines, l\'hôtel Trappes est une destination de choix pour se dépayser de la capitale sans en être très loin, à seulement 40 minutes.','Proche des centres d\'affaires et des sites touristiques (Vélodrome National, Golf de St Quentin, Versailles…), cet établissement est idéal aussi bien pour les déplacements professionnels que pour les séjours loisirs. Ses 67 chambres comprennent une salle de bain privative avec baignoire ou douche, une télévision satellite, un accès Wifi gratuit. L\'hôtel dispose également de 3 salles de réunion équipées (d\'une capacité de 5 à 50 personnes) ainsi que d\'une grande terrasse extérieure pouvant accueillir jusqu\'à 30 personnes.',100,'$2y$12$g7.PZT.s3cZw4AY9IVWHuOV0p/BR1MLHhdti6jF39Fw9lo3l335Y2');
/*!40000 ALTER TABLE `hotels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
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
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1);
INSERT INTO `migrations` VALUES (2,'0001_01_01_000001_create_cache_table',1);
INSERT INTO `migrations` VALUES (3,'0001_01_01_000002_create_jobs_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
-- Table structure for table `photos`
--

DROP TABLE IF EXISTS `photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `photos` (
  `id` int NOT NULL,
  `nomfichier` varchar(50) DEFAULT NULL,
  `hotel_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_photo_hotel` (`hotel_id`),
  CONSTRAINT `FK_photo_hotel` FOREIGN KEY (`hotel_id`) REFERENCES `hotels` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `photos`
--

LOCK TABLES `photos` WRITE;
/*!40000 ALTER TABLE `photos` DISABLE KEYS */;
INSERT INTO `photos` VALUES (1,'01.jpg',105);
INSERT INTO `photos` VALUES (2,'02.jpg',106);
INSERT INTO `photos` VALUES (3,'03.jpg',107);
INSERT INTO `photos` VALUES (4,'04.jpg',108);
INSERT INTO `photos` VALUES (5,'05.jpg',120);
INSERT INTO `photos` VALUES (6,'06.jpg',111);
INSERT INTO `photos` VALUES (7,'07.jpg',105);
INSERT INTO `photos` VALUES (8,'08.jpg',106);
INSERT INTO `photos` VALUES (9,'09.jpg',128);
INSERT INTO `photos` VALUES (10,'10.jpg',107);
INSERT INTO `photos` VALUES (11,'11.jpg',112);
INSERT INTO `photos` VALUES (12,'12.jpg',120);
INSERT INTO `photos` VALUES (13,'13.jpg',120);
INSERT INTO `photos` VALUES (14,'14.jpg',111);
INSERT INTO `photos` VALUES (15,'15.jpg',103);
INSERT INTO `photos` VALUES (16,'16.jpg',135);
INSERT INTO `photos` VALUES (17,'17.jpg',128);
INSERT INTO `photos` VALUES (18,'18.jpg',110);
INSERT INTO `photos` VALUES (19,'19.jpg',140);
INSERT INTO `photos` VALUES (20,'20.jpg',112);
INSERT INTO `photos` VALUES (21,'21.jpg',101);
INSERT INTO `photos` VALUES (22,'22.jpg',108);
INSERT INTO `photos` VALUES (23,'23.jpg',129);
INSERT INTO `photos` VALUES (24,'24.jpg',103);
INSERT INTO `photos` VALUES (25,'25.jpg',101);
INSERT INTO `photos` VALUES (26,'26.jpg',135);
INSERT INTO `photos` VALUES (27,'27.jpg',140);
INSERT INTO `photos` VALUES (28,'28.jpg',110);
INSERT INTO `photos` VALUES (29,'29.jpg',105);
INSERT INTO `photos` VALUES (30,'30.jpg',106);
INSERT INTO `photos` VALUES (31,'31.jpg',107);
INSERT INTO `photos` VALUES (32,'32.jpg',108);
INSERT INTO `photos` VALUES (33,'33.jpg',111);
INSERT INTO `photos` VALUES (34,'34.jpg',112);
INSERT INTO `photos` VALUES (35,'35.jpg',120);
INSERT INTO `photos` VALUES (36,'36.jpg',128);
INSERT INTO `photos` VALUES (37,'37.jpg',129);
INSERT INTO `photos` VALUES (38,'38.jpg',103);
INSERT INTO `photos` VALUES (39,'39.jpg',129);
INSERT INTO `photos` VALUES (40,'40.jpg',101);
INSERT INTO `photos` VALUES (41,'41.jpg',135);
INSERT INTO `photos` VALUES (42,'42.jpg',140);
INSERT INTO `photos` VALUES (43,'43.jpg',110);
INSERT INTO `photos` VALUES (44,'44.jpg',105);
INSERT INTO `photos` VALUES (45,'45.jpg',106);
INSERT INTO `photos` VALUES (46,'46.jpg',107);
INSERT INTO `photos` VALUES (47,'47.jpg',108);
INSERT INTO `photos` VALUES (48,'48.jpg',111);
INSERT INTO `photos` VALUES (49,'49.jpg',112);
INSERT INTO `photos` VALUES (50,'50.jpg',120);
/*!40000 ALTER TABLE `photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `datedebut` date DEFAULT NULL,
  `datefin` date DEFAULT NULL,
  `hotel_id` int NOT NULL,
  `client_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_reservation_client` (`client_id`),
  KEY `FK_reservation_hotel` (`hotel_id`),
  CONSTRAINT `FK_reservation_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`),
  CONSTRAINT `FK_reservation_hotel` FOREIGN KEY (`hotel_id`) REFERENCES `hotels` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES (1,'2026-10-01','2026-10-04',103,2);
INSERT INTO `reservations` VALUES (2,'2026-10-02','2026-10-04',103,1);
INSERT INTO `reservations` VALUES (4,'2026-11-10','2026-11-11',101,1);
INSERT INTO `reservations` VALUES (5,'2026-11-12','2026-11-14',101,1);
INSERT INTO `reservations` VALUES (6,'2026-11-15','2026-11-17',101,1);
INSERT INTO `reservations` VALUES (8,'2026-11-06','2026-11-07',101,1);
INSERT INTO `reservations` VALUES (9,'2026-11-06','2026-11-10',101,2);
INSERT INTO `reservations` VALUES (10,'2026-12-17','2026-12-21',101,1);
INSERT INTO `reservations` VALUES (11,'2027-02-13','2027-02-15',111,1);
INSERT INTO `reservations` VALUES (12,'2027-01-08','2027-01-11',105,2);
INSERT INTO `reservations` VALUES (13,'2026-09-18','2026-09-20',101,4);
INSERT INTO `reservations` VALUES (14,'2026-12-26','2026-12-29',106,4);
INSERT INTO `reservations` VALUES (15,'2027-01-15','2027-01-18',101,4);
INSERT INTO `reservations` VALUES (16,'2026-10-12','2026-10-15',107,5);
INSERT INTO `reservations` VALUES (17,'2027-01-15','2027-01-17',101,5);
INSERT INTO `reservations` VALUES (18,'2027-03-05','2027-03-08',129,5);
INSERT INTO `reservations` VALUES (19,'2026-11-20','2026-11-22',110,6);
INSERT INTO `reservations` VALUES (20,'2026-12-15','2026-12-19',112,6);
INSERT INTO `reservations` VALUES (21,'2027-01-16','2027-01-19',101,6);
INSERT INTO `reservations` VALUES (22,'2026-09-04','2026-09-06',120,7);
INSERT INTO `reservations` VALUES (23,'2027-02-20','2027-02-24',128,7);
INSERT INTO `reservations` VALUES (24,'2026-10-30','2026-11-02',135,8);
INSERT INTO `reservations` VALUES (25,'2026-12-31','2027-01-02',103,8);
INSERT INTO `reservations` VALUES (26,'2027-04-10','2027-04-13',140,8);
INSERT INTO `reservations` VALUES (27,'2026-11-03','2026-11-05',108,9);
INSERT INTO `reservations` VALUES (28,'2026-12-18','2026-12-20',101,9);
INSERT INTO `reservations` VALUES (29,'2026-10-02','2026-10-04',111,10);
INSERT INTO `reservations` VALUES (30,'2027-01-08','2027-01-10',105,10);
INSERT INTO `reservations` VALUES (31,'2027-03-19','2027-03-21',103,10);
INSERT INTO `reservations` VALUES (32,'2026-12-07','2026-12-09',129,11);
INSERT INTO `reservations` VALUES (33,'2027-01-15','2027-01-16',101,11);
INSERT INTO `reservations` VALUES (34,'2026-11-13','2026-11-16',106,12);
INSERT INTO `reservations` VALUES (35,'2027-02-06','2027-02-08',107,12);
INSERT INTO `reservations` VALUES (36,'2026-12-11','2026-12-13',140,13);
INSERT INTO `reservations` VALUES (37,'2027-05-01','2027-05-04',135,13);
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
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

-- Dump completed on 2026-12-18 11:06:42
