-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: otel
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Table structure for table `ekhizmet`
--

DROP TABLE IF EXISTS `ekhizmet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ekhizmet` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ad` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `birim_fiyat` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ekhizmet`
--

LOCK TABLES `ekhizmet` WRITE;
/*!40000 ALTER TABLE `ekhizmet` DISABLE KEYS */;
INSERT INTO `ekhizmet` VALUES (1,'Kahvalti',300.00),(2,'Spa',800.00),(3,'Otopark',150.00),(4,'Oda servisi',250.00);
/*!40000 ALTER TABLE `ekhizmet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `islemlog`
--

DROP TABLE IF EXISTS `islemlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `islemlog` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tablo` varchar(30) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `islem` varchar(10) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `kayit_id` int DEFAULT NULL,
  `detay` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `zaman` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=364 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `islemlog`
--

LOCK TABLES `islemlog` WRITE;
/*!40000 ALTER TABLE `islemlog` DISABLE KEYS */;
INSERT INTO `islemlog` VALUES (1,'Rezervasyon','INSERT',1,'tamamlandi','2026-12-28 16:10:00'),(2,'Rezervasyon','INSERT',2,'tamamlandi','2026-12-28 16:10:00'),(3,'Rezervasyon','INSERT',3,'tamamlandi','2026-12-28 16:10:00'),(4,'Rezervasyon','INSERT',4,'tamamlandi','2026-12-28 16:10:00'),(5,'Rezervasyon','INSERT',5,'tamamlandi','2026-12-28 16:10:00'),(6,'Rezervasyon','INSERT',6,'tamamlandi','2026-12-28 16:10:00'),(7,'Rezervasyon','INSERT',7,'tamamlandi','2026-12-28 16:10:00'),(8,'Rezervasyon','INSERT',8,'tamamlandi','2026-12-28 16:10:00'),(9,'Rezervasyon','INSERT',9,'tamamlandi','2026-12-28 16:10:00'),(10,'Rezervasyon','INSERT',10,'tamamlandi','2026-12-28 16:10:00'),(11,'Rezervasyon','INSERT',11,'tamamlandi','2026-12-28 16:10:00'),(12,'Rezervasyon','INSERT',12,'tamamlandi','2026-12-28 16:10:00'),(13,'Rezervasyon','INSERT',13,'tamamlandi','2026-12-28 16:10:00'),(14,'Rezervasyon','INSERT',14,'tamamlandi','2026-12-28 16:10:00'),(15,'Rezervasyon','INSERT',15,'tamamlandi','2026-12-28 16:10:00'),(16,'Rezervasyon','INSERT',16,'tamamlandi','2026-12-28 16:10:00'),(17,'Rezervasyon','INSERT',17,'tamamlandi','2026-12-28 16:10:00'),(18,'Rezervasyon','INSERT',18,'tamamlandi','2026-12-28 16:10:00'),(19,'Rezervasyon','INSERT',19,'tamamlandi','2026-12-28 16:10:00'),(20,'Rezervasyon','INSERT',20,'tamamlandi','2026-12-28 16:10:00'),(21,'Rezervasyon','INSERT',21,'tamamlandi','2026-12-28 16:10:00'),(22,'Rezervasyon','INSERT',22,'tamamlandi','2026-12-28 16:10:00'),(23,'Rezervasyon','INSERT',23,'tamamlandi','2026-12-28 16:10:00'),(24,'Rezervasyon','INSERT',24,'tamamlandi','2026-12-28 16:10:00'),(25,'Rezervasyon','INSERT',25,'tamamlandi','2026-12-28 16:10:00'),(26,'Rezervasyon','INSERT',26,'tamamlandi','2026-12-28 16:10:00'),(27,'Rezervasyon','INSERT',27,'tamamlandi','2026-12-28 16:10:00'),(28,'Rezervasyon','INSERT',28,'tamamlandi','2026-12-28 16:10:00'),(29,'Rezervasyon','INSERT',29,'tamamlandi','2026-12-28 16:10:00'),(30,'Rezervasyon','INSERT',30,'tamamlandi','2026-12-28 16:10:00'),(31,'Rezervasyon','INSERT',31,'tamamlandi','2026-12-28 16:10:00'),(32,'Rezervasyon','INSERT',32,'tamamlandi','2026-12-28 16:10:00'),(33,'Rezervasyon','INSERT',33,'tamamlandi','2026-12-28 16:10:00'),(34,'Rezervasyon','INSERT',34,'tamamlandi','2026-12-28 16:10:00'),(35,'Rezervasyon','INSERT',35,'tamamlandi','2026-12-28 16:10:00'),(36,'Rezervasyon','INSERT',36,'tamamlandi','2026-12-28 16:10:00'),(37,'Rezervasyon','INSERT',37,'tamamlandi','2026-12-28 16:10:00'),(38,'Rezervasyon','INSERT',38,'tamamlandi','2026-12-28 16:10:00'),(39,'Rezervasyon','INSERT',39,'tamamlandi','2026-12-28 16:10:00'),(40,'Rezervasyon','INSERT',40,'tamamlandi','2026-12-28 16:10:00'),(41,'Rezervasyon','INSERT',41,'tamamlandi','2026-12-28 16:10:00'),(42,'Rezervasyon','INSERT',42,'tamamlandi','2026-12-28 16:10:00'),(43,'Rezervasyon','INSERT',43,'tamamlandi','2026-12-28 16:10:00'),(44,'Rezervasyon','INSERT',44,'tamamlandi','2026-12-28 16:10:00'),(45,'Rezervasyon','INSERT',45,'tamamlandi','2026-12-28 16:10:00'),(46,'Rezervasyon','INSERT',46,'tamamlandi','2026-12-28 16:10:00'),(47,'Rezervasyon','INSERT',47,'tamamlandi','2026-12-28 16:10:00'),(48,'Rezervasyon','INSERT',48,'tamamlandi','2026-12-28 16:10:00'),(49,'Rezervasyon','INSERT',49,'tamamlandi','2026-12-28 16:10:00'),(50,'Rezervasyon','INSERT',50,'tamamlandi','2026-12-28 16:10:00'),(51,'Rezervasyon','INSERT',51,'tamamlandi','2026-12-28 16:10:00'),(52,'Rezervasyon','INSERT',52,'tamamlandi','2026-12-28 16:10:00'),(53,'Rezervasyon','INSERT',53,'tamamlandi','2026-12-28 16:10:00'),(54,'Rezervasyon','INSERT',54,'tamamlandi','2026-12-28 16:10:00'),(55,'Rezervasyon','INSERT',55,'tamamlandi','2026-12-28 16:10:00'),(56,'Rezervasyon','INSERT',56,'tamamlandi','2026-12-28 16:10:00'),(57,'Rezervasyon','INSERT',57,'tamamlandi','2026-12-28 16:10:00'),(58,'Rezervasyon','INSERT',58,'tamamlandi','2026-12-28 16:10:00'),(59,'Rezervasyon','INSERT',59,'tamamlandi','2026-12-28 16:10:00'),(60,'Rezervasyon','INSERT',60,'tamamlandi','2026-12-28 16:10:00'),(61,'Rezervasyon','INSERT',61,'tamamlandi','2026-12-28 16:10:00'),(62,'Rezervasyon','INSERT',62,'tamamlandi','2026-12-28 16:10:00'),(63,'Rezervasyon','INSERT',63,'tamamlandi','2026-12-28 16:10:00'),(64,'Rezervasyon','INSERT',64,'tamamlandi','2026-12-28 16:10:00'),(65,'Rezervasyon','INSERT',65,'tamamlandi','2026-12-28 16:10:00'),(66,'Rezervasyon','INSERT',66,'tamamlandi','2026-12-28 16:10:00'),(67,'Rezervasyon','INSERT',67,'tamamlandi','2026-12-28 16:10:00'),(68,'Rezervasyon','INSERT',68,'tamamlandi','2026-12-28 16:10:00'),(69,'Rezervasyon','INSERT',69,'tamamlandi','2026-12-28 16:10:00'),(70,'Rezervasyon','INSERT',70,'tamamlandi','2026-12-28 16:10:00'),(71,'Rezervasyon','INSERT',71,'tamamlandi','2026-12-28 16:10:00'),(72,'Rezervasyon','INSERT',72,'tamamlandi','2026-12-28 16:10:00'),(73,'Rezervasyon','INSERT',73,'tamamlandi','2026-12-28 16:10:00'),(74,'Rezervasyon','INSERT',74,'tamamlandi','2026-12-28 16:10:00'),(75,'Rezervasyon','INSERT',75,'tamamlandi','2026-12-28 16:10:00'),(76,'Rezervasyon','INSERT',76,'tamamlandi','2026-12-28 16:10:00'),(77,'Rezervasyon','INSERT',77,'tamamlandi','2026-12-28 16:10:00'),(78,'Rezervasyon','INSERT',78,'tamamlandi','2026-12-28 16:10:00'),(79,'Rezervasyon','INSERT',79,'tamamlandi','2026-12-28 16:10:00'),(80,'Rezervasyon','INSERT',80,'tamamlandi','2026-12-28 16:10:00'),(81,'Rezervasyon','INSERT',81,'tamamlandi','2026-12-28 16:10:00'),(82,'Rezervasyon','INSERT',82,'tamamlandi','2026-12-28 16:10:00'),(83,'Rezervasyon','INSERT',83,'tamamlandi','2026-12-28 16:10:00'),(84,'Rezervasyon','INSERT',84,'tamamlandi','2026-12-28 16:10:00'),(85,'Rezervasyon','INSERT',85,'tamamlandi','2026-12-28 16:10:00'),(86,'Rezervasyon','INSERT',86,'tamamlandi','2026-12-28 16:10:00'),(87,'Rezervasyon','INSERT',87,'tamamlandi','2026-12-28 16:10:00'),(88,'Rezervasyon','INSERT',88,'tamamlandi','2026-12-28 16:10:00'),(89,'Rezervasyon','INSERT',89,'tamamlandi','2026-12-28 16:10:00'),(90,'Rezervasyon','INSERT',90,'tamamlandi','2026-12-28 16:10:00'),(91,'Rezervasyon','INSERT',91,'tamamlandi','2026-12-28 16:10:00'),(92,'Rezervasyon','INSERT',92,'tamamlandi','2026-12-28 16:10:00'),(93,'Rezervasyon','INSERT',93,'tamamlandi','2026-12-28 16:10:00'),(94,'Rezervasyon','INSERT',94,'tamamlandi','2026-12-28 16:10:00'),(95,'Rezervasyon','INSERT',95,'tamamlandi','2026-12-28 16:10:00'),(96,'Rezervasyon','INSERT',96,'tamamlandi','2026-12-28 16:10:00'),(97,'Rezervasyon','INSERT',97,'tamamlandi','2026-12-28 16:10:00'),(98,'Rezervasyon','INSERT',98,'tamamlandi','2026-12-28 16:10:00'),(99,'Rezervasyon','INSERT',99,'tamamlandi','2026-12-28 16:10:00'),(100,'Rezervasyon','INSERT',100,'tamamlandi','2026-12-28 16:10:00'),(101,'Rezervasyon','INSERT',101,'tamamlandi','2026-12-28 16:10:00'),(102,'Rezervasyon','INSERT',102,'tamamlandi','2026-12-28 16:10:00'),(103,'Rezervasyon','INSERT',103,'tamamlandi','2026-12-28 16:10:00'),(104,'Rezervasyon','INSERT',104,'tamamlandi','2026-12-28 16:10:00'),(105,'Rezervasyon','INSERT',105,'tamamlandi','2026-12-28 16:10:00'),(106,'Rezervasyon','INSERT',106,'tamamlandi','2026-12-28 16:10:00'),(107,'Rezervasyon','INSERT',107,'tamamlandi','2026-12-28 16:10:00'),(108,'Rezervasyon','INSERT',108,'tamamlandi','2026-12-28 16:10:00'),(109,'Rezervasyon','INSERT',109,'tamamlandi','2026-12-28 16:10:00'),(110,'Rezervasyon','INSERT',110,'tamamlandi','2026-12-28 16:10:00'),(111,'Rezervasyon','INSERT',111,'tamamlandi','2026-12-28 16:10:00'),(112,'Rezervasyon','INSERT',112,'tamamlandi','2026-12-28 16:10:00'),(113,'Rezervasyon','INSERT',113,'tamamlandi','2026-12-28 16:10:00'),(114,'Rezervasyon','INSERT',114,'tamamlandi','2026-12-28 16:10:00'),(115,'Rezervasyon','INSERT',115,'tamamlandi','2026-12-28 16:10:00'),(116,'Rezervasyon','INSERT',116,'tamamlandi','2026-12-28 16:10:00'),(117,'Rezervasyon','INSERT',117,'tamamlandi','2026-12-28 16:10:00'),(118,'Rezervasyon','INSERT',118,'tamamlandi','2026-12-28 16:10:00'),(119,'Rezervasyon','INSERT',119,'tamamlandi','2026-12-28 16:10:00'),(120,'Rezervasyon','INSERT',120,'tamamlandi','2026-12-28 16:10:00'),(121,'Rezervasyon','INSERT',121,'tamamlandi','2026-12-28 16:10:00'),(122,'Rezervasyon','INSERT',122,'tamamlandi','2026-12-28 16:10:00'),(123,'Rezervasyon','INSERT',123,'tamamlandi','2026-12-28 16:10:00'),(124,'Rezervasyon','INSERT',124,'tamamlandi','2026-12-28 16:10:00'),(125,'Rezervasyon','INSERT',125,'tamamlandi','2026-12-28 16:10:00'),(126,'Rezervasyon','INSERT',126,'tamamlandi','2026-12-28 16:10:00'),(127,'Rezervasyon','INSERT',127,'tamamlandi','2026-12-28 16:10:00'),(128,'Rezervasyon','INSERT',128,'tamamlandi','2026-12-28 16:10:00'),(129,'Rezervasyon','INSERT',129,'tamamlandi','2026-12-28 16:10:00'),(130,'Rezervasyon','INSERT',130,'tamamlandi','2026-12-28 16:10:00'),(131,'Rezervasyon','INSERT',131,'tamamlandi','2026-12-28 16:10:00'),(132,'Rezervasyon','INSERT',132,'tamamlandi','2026-12-28 16:10:00'),(133,'Rezervasyon','INSERT',133,'tamamlandi','2026-12-28 16:10:00'),(134,'Rezervasyon','INSERT',134,'tamamlandi','2026-12-28 16:10:00'),(135,'Rezervasyon','INSERT',135,'tamamlandi','2026-12-28 16:10:00'),(136,'Rezervasyon','INSERT',136,'tamamlandi','2026-12-28 16:10:00'),(137,'Rezervasyon','INSERT',137,'tamamlandi','2026-12-28 16:10:00'),(138,'Rezervasyon','INSERT',138,'tamamlandi','2026-12-28 16:10:00'),(139,'Rezervasyon','INSERT',139,'tamamlandi','2026-12-28 16:10:00'),(140,'Rezervasyon','INSERT',140,'tamamlandi','2026-12-28 16:10:00'),(141,'Rezervasyon','INSERT',141,'tamamlandi','2026-12-28 16:10:00'),(142,'Rezervasyon','INSERT',142,'tamamlandi','2026-12-28 16:10:00'),(143,'Rezervasyon','INSERT',143,'tamamlandi','2026-12-28 16:10:00'),(144,'Rezervasyon','INSERT',144,'tamamlandi','2026-12-28 16:10:00'),(145,'Rezervasyon','INSERT',145,'tamamlandi','2026-12-28 16:10:00'),(146,'Rezervasyon','INSERT',146,'tamamlandi','2026-12-28 16:10:00'),(147,'Rezervasyon','INSERT',147,'tamamlandi','2026-12-28 16:10:00'),(148,'Rezervasyon','INSERT',148,'tamamlandi','2026-12-28 16:10:00'),(149,'Rezervasyon','INSERT',149,'tamamlandi','2026-12-28 16:10:00'),(150,'Rezervasyon','INSERT',150,'tamamlandi','2026-12-28 16:10:00'),(151,'Rezervasyon','INSERT',151,'tamamlandi','2026-12-28 16:10:00'),(152,'Rezervasyon','INSERT',152,'tamamlandi','2026-12-28 16:10:00'),(153,'Rezervasyon','INSERT',153,'tamamlandi','2026-12-28 16:10:00'),(154,'Rezervasyon','INSERT',154,'tamamlandi','2026-12-28 16:10:00'),(155,'Rezervasyon','INSERT',155,'tamamlandi','2026-12-28 16:10:00'),(156,'Rezervasyon','INSERT',156,'tamamlandi','2026-12-28 16:10:00'),(157,'Rezervasyon','INSERT',157,'tamamlandi','2026-12-28 16:10:00'),(158,'Rezervasyon','INSERT',158,'tamamlandi','2026-12-28 16:10:00'),(159,'Rezervasyon','INSERT',159,'tamamlandi','2026-12-28 16:10:00'),(160,'Rezervasyon','INSERT',160,'tamamlandi','2026-12-28 16:10:00'),(161,'Rezervasyon','INSERT',161,'onayli','2026-12-28 16:10:00'),(162,'Rezervasyon','INSERT',162,'onayli','2026-12-28 16:10:00'),(163,'Rezervasyon','INSERT',163,'onayli','2026-12-28 16:10:00'),(164,'Rezervasyon','INSERT',164,'onayli','2026-12-28 16:10:00'),(165,'Rezervasyon','INSERT',165,'onayli','2026-12-28 16:10:00'),(166,'Rezervasyon','INSERT',166,'onayli','2026-12-28 16:10:00'),(167,'Rezervasyon','INSERT',167,'onayli','2026-12-28 16:10:00'),(168,'Rezervasyon','INSERT',168,'onayli','2026-12-28 16:10:00'),(169,'Rezervasyon','INSERT',169,'onayli','2026-12-28 16:10:00'),(170,'Rezervasyon','INSERT',170,'onayli','2026-12-28 16:10:00'),(171,'Rezervasyon','INSERT',171,'onayli','2026-12-28 16:10:00'),(172,'Rezervasyon','INSERT',172,'onayli','2026-12-28 16:10:00'),(173,'Rezervasyon','INSERT',173,'onayli','2026-12-28 16:10:00'),(174,'Rezervasyon','INSERT',174,'onayli','2026-12-28 16:10:00'),(175,'Rezervasyon','INSERT',175,'onayli','2026-12-28 16:10:00'),(176,'Rezervasyon','INSERT',176,'onayli','2026-12-28 16:10:00'),(177,'Rezervasyon','INSERT',177,'onayli','2026-12-28 16:10:00'),(178,'Rezervasyon','INSERT',178,'onayli','2026-12-28 16:10:00'),(179,'Rezervasyon','INSERT',179,'onayli','2026-12-28 16:10:00'),(180,'Rezervasyon','INSERT',180,'onayli','2026-12-28 16:10:00'),(181,'Rezervasyon','INSERT',181,'onayli','2026-12-28 16:10:00'),(182,'Rezervasyon','INSERT',182,'onayli','2026-12-28 16:10:00'),(183,'Rezervasyon','INSERT',183,'onayli','2026-12-28 16:10:00'),(184,'Rezervasyon','INSERT',184,'onayli','2026-12-28 16:10:00'),(185,'Rezervasyon','INSERT',185,'onayli','2026-12-28 16:10:00'),(186,'Rezervasyon','INSERT',186,'onayli','2026-12-28 16:10:00'),(187,'Rezervasyon','INSERT',187,'onayli','2026-12-28 16:10:00'),(188,'Rezervasyon','INSERT',188,'onayli','2026-12-28 16:10:00'),(189,'Rezervasyon','INSERT',189,'onayli','2026-12-28 16:10:00'),(190,'Rezervasyon','INSERT',190,'onayli','2026-12-28 16:10:00'),(191,'Rezervasyon','INSERT',191,'onayli','2026-12-28 16:10:00'),(192,'Rezervasyon','INSERT',192,'onayli','2026-12-28 16:10:00'),(193,'Rezervasyon','INSERT',193,'onayli','2026-12-28 16:10:00'),(194,'Rezervasyon','INSERT',194,'onayli','2026-12-28 16:10:00'),(195,'Rezervasyon','INSERT',195,'onayli','2026-12-28 16:10:00'),(196,'Rezervasyon','INSERT',196,'onayli','2026-12-28 16:10:00'),(197,'Rezervasyon','INSERT',197,'onayli','2026-12-28 16:10:00'),(198,'Rezervasyon','INSERT',198,'onayli','2026-12-28 16:10:00'),(199,'Rezervasyon','INSERT',199,'onayli','2026-12-28 16:10:00'),(200,'Rezervasyon','INSERT',200,'onayli','2026-12-28 16:10:00'),(201,'Odeme','INSERT',1,'2200.00','2026-12-28 16:10:00'),(202,'Odeme','INSERT',2,'4400.00','2026-12-28 16:10:00'),(203,'Odeme','INSERT',3,'6600.00','2026-12-28 16:10:00'),(204,'Odeme','INSERT',4,'8800.00','2026-12-28 16:10:00'),(205,'Odeme','INSERT',5,'11000.00','2026-12-28 16:10:00'),(206,'Odeme','INSERT',6,'2200.00','2026-12-28 16:10:00'),(207,'Odeme','INSERT',7,'4400.00','2026-12-28 16:10:00'),(208,'Odeme','INSERT',8,'6600.00','2026-12-28 16:10:00'),(209,'Odeme','INSERT',9,'8800.00','2026-12-28 16:10:00'),(210,'Odeme','INSERT',10,'11000.00','2026-12-28 16:10:00'),(211,'Odeme','INSERT',11,'3500.00','2026-12-28 16:10:00'),(212,'Odeme','INSERT',12,'7000.00','2026-12-28 16:10:00'),(213,'Odeme','INSERT',13,'10500.00','2026-12-28 16:10:00'),(214,'Odeme','INSERT',14,'14000.00','2026-12-28 16:10:00'),(215,'Odeme','INSERT',15,'17500.00','2026-12-28 16:10:00'),(216,'Odeme','INSERT',16,'3500.00','2026-12-28 16:10:00'),(217,'Odeme','INSERT',17,'11000.00','2026-12-28 16:10:00'),(218,'Odeme','INSERT',18,'16500.00','2026-12-28 16:10:00'),(219,'Odeme','INSERT',19,'22000.00','2026-12-28 16:10:00'),(220,'Odeme','INSERT',20,'27500.00','2026-12-28 16:10:00'),(221,'Odeme','INSERT',21,'2200.00','2026-12-28 16:10:00'),(222,'Odeme','INSERT',22,'4400.00','2026-12-28 16:10:00'),(223,'Odeme','INSERT',23,'6600.00','2026-12-28 16:10:00'),(224,'Odeme','INSERT',24,'8800.00','2026-12-28 16:10:00'),(225,'Odeme','INSERT',25,'8900.00','2026-12-28 16:10:00'),(226,'Odeme','INSERT',26,'2200.00','2026-12-28 16:10:00'),(227,'Odeme','INSERT',27,'4400.00','2026-12-28 16:10:00'),(228,'Odeme','INSERT',28,'5900.00','2026-12-28 16:10:00'),(229,'Odeme','INSERT',29,'8100.00','2026-12-28 16:10:00'),(230,'Odeme','INSERT',30,'10300.00','2026-12-28 16:10:00'),(231,'Odeme','INSERT',31,'3500.00','2026-12-28 16:10:00'),(232,'Odeme','INSERT',32,'7000.00','2026-12-28 16:10:00'),(233,'Odeme','INSERT',33,'10500.00','2026-12-28 16:10:00'),(234,'Odeme','INSERT',34,'12000.00','2026-12-28 16:10:00'),(235,'Odeme','INSERT',35,'15500.00','2026-12-28 16:10:00'),(236,'Odeme','INSERT',36,'3500.00','2026-12-28 16:10:00'),(237,'Odeme','INSERT',37,'11000.00','2026-12-28 16:10:00'),(238,'Odeme','INSERT',38,'16500.00','2026-12-28 16:10:00'),(239,'Odeme','INSERT',39,'22000.00','2026-12-28 16:10:00'),(240,'Odeme','INSERT',40,'23000.00','2026-12-28 16:10:00'),(241,'Odeme','INSERT',41,'1500.00','2026-12-28 16:10:00'),(242,'Odeme','INSERT',42,'3000.00','2026-12-28 16:10:00'),(243,'Odeme','INSERT',43,'4500.00','2026-12-28 16:10:00'),(244,'Odeme','INSERT',44,'6000.00','2026-12-28 16:10:00'),(245,'Odeme','INSERT',45,'7500.00','2026-12-28 16:10:00'),(246,'Odeme','INSERT',46,'1500.00','2026-12-28 16:10:00'),(247,'Odeme','INSERT',47,'3000.00','2026-12-28 16:10:00'),(248,'Odeme','INSERT',48,'4500.00','2026-12-28 16:10:00'),(249,'Odeme','INSERT',49,'6000.00','2026-12-28 16:10:00'),(250,'Odeme','INSERT',50,'7500.00','2026-12-28 16:10:00'),(251,'Odeme','INSERT',51,'2500.00','2026-12-28 16:10:00'),(252,'Odeme','INSERT',52,'5000.00','2026-12-28 16:10:00'),(253,'Odeme','INSERT',53,'7500.00','2026-12-28 16:10:00'),(254,'Odeme','INSERT',54,'10000.00','2026-12-28 16:10:00'),(255,'Odeme','INSERT',55,'12500.00','2026-12-28 16:10:00'),(256,'Odeme','INSERT',56,'2500.00','2026-12-28 16:10:00'),(257,'Odeme','INSERT',57,'8000.00','2026-12-28 16:10:00'),(258,'Odeme','INSERT',58,'12000.00','2026-12-28 16:10:00'),(259,'Odeme','INSERT',59,'16000.00','2026-12-28 16:10:00'),(260,'Odeme','INSERT',60,'20000.00','2026-12-28 16:10:00'),(261,'Odeme','INSERT',61,'1500.00','2026-12-28 16:10:00'),(262,'Odeme','INSERT',62,'3000.00','2026-12-28 16:10:00'),(263,'Odeme','INSERT',63,'4500.00','2026-12-28 16:10:00'),(264,'Odeme','INSERT',64,'6000.00','2026-12-28 16:10:00'),(265,'Odeme','INSERT',65,'7500.00','2026-12-28 16:10:00'),(266,'Odeme','INSERT',66,'1500.00','2026-12-28 16:10:00'),(267,'Odeme','INSERT',67,'3000.00','2026-12-28 16:10:00'),(268,'Odeme','INSERT',68,'4500.00','2026-12-28 16:10:00'),(269,'Odeme','INSERT',69,'6000.00','2026-12-28 16:10:00'),(270,'Odeme','INSERT',70,'7500.00','2026-12-28 16:10:00'),(271,'Odeme','INSERT',71,'2500.00','2026-12-28 16:10:00'),(272,'Odeme','INSERT',72,'5000.00','2026-12-28 16:10:00'),(273,'Odeme','INSERT',73,'7500.00','2026-12-28 16:10:00'),(274,'Odeme','INSERT',74,'10000.00','2026-12-28 16:10:00'),(275,'Odeme','INSERT',75,'12500.00','2026-12-28 16:10:00'),(276,'Odeme','INSERT',76,'2500.00','2026-12-28 16:10:00'),(277,'Odeme','INSERT',77,'8000.00','2026-12-28 16:10:00'),(278,'Odeme','INSERT',78,'12000.00','2026-12-28 16:10:00'),(279,'Odeme','INSERT',79,'16000.00','2026-12-28 16:10:00'),(280,'Odeme','INSERT',80,'20000.00','2026-12-28 16:10:00'),(281,'Odeme','INSERT',81,'1500.00','2026-12-28 16:10:00'),(282,'Odeme','INSERT',82,'3000.00','2026-12-28 16:10:00'),(283,'Odeme','INSERT',83,'4500.00','2026-12-28 16:10:00'),(284,'Odeme','INSERT',84,'6000.00','2026-12-28 16:10:00'),(285,'Odeme','INSERT',85,'7500.00','2026-12-28 16:10:00'),(286,'Odeme','INSERT',86,'1500.00','2026-12-28 16:10:00'),(287,'Odeme','INSERT',87,'3000.00','2026-12-28 16:10:00'),(288,'Odeme','INSERT',88,'4500.00','2026-12-28 16:10:00'),(289,'Odeme','INSERT',89,'6000.00','2026-12-28 16:10:00'),(290,'Odeme','INSERT',90,'7500.00','2026-12-28 16:10:00'),(291,'Odeme','INSERT',91,'2500.00','2026-12-28 16:10:00'),(292,'Odeme','INSERT',92,'5000.00','2026-12-28 16:10:00'),(293,'Odeme','INSERT',93,'7500.00','2026-12-28 16:10:00'),(294,'Odeme','INSERT',94,'10000.00','2026-12-28 16:10:00'),(295,'Odeme','INSERT',95,'12500.00','2026-12-28 16:10:00'),(296,'Odeme','INSERT',96,'2500.00','2026-12-28 16:10:00'),(297,'Odeme','INSERT',97,'8000.00','2026-12-28 16:10:00'),(298,'Odeme','INSERT',98,'12000.00','2026-12-28 16:10:00'),(299,'Odeme','INSERT',99,'16000.00','2026-12-28 16:10:00'),(300,'Odeme','INSERT',100,'20000.00','2026-12-28 16:10:00'),(301,'Odeme','INSERT',101,'1500.00','2026-12-28 16:10:00'),(302,'Odeme','INSERT',102,'3000.00','2026-12-28 16:10:00'),(303,'Odeme','INSERT',103,'4500.00','2026-12-28 16:10:00'),(304,'Odeme','INSERT',104,'6000.00','2026-12-28 16:10:00'),(305,'Odeme','INSERT',105,'7500.00','2026-12-28 16:10:00'),(306,'Odeme','INSERT',106,'1500.00','2026-12-28 16:10:00'),(307,'Odeme','INSERT',107,'3000.00','2026-12-28 16:10:00'),(308,'Odeme','INSERT',108,'4500.00','2026-12-28 16:10:00'),(309,'Odeme','INSERT',109,'6000.00','2026-12-28 16:10:00'),(310,'Odeme','INSERT',110,'7500.00','2026-12-28 16:10:00'),(311,'Odeme','INSERT',111,'2500.00','2026-12-28 16:10:00'),(312,'Odeme','INSERT',112,'5000.00','2026-12-28 16:10:00'),(313,'Odeme','INSERT',113,'7500.00','2026-12-28 16:10:00'),(314,'Odeme','INSERT',114,'10000.00','2026-12-28 16:10:00'),(315,'Odeme','INSERT',115,'12500.00','2026-12-28 16:10:00'),(316,'Odeme','INSERT',116,'2500.00','2026-12-28 16:10:00'),(317,'Odeme','INSERT',117,'8000.00','2026-12-28 16:10:00'),(318,'Odeme','INSERT',118,'12000.00','2026-12-28 16:10:00'),(319,'Odeme','INSERT',119,'16000.00','2026-12-28 16:10:00'),(320,'Odeme','INSERT',120,'20000.00','2026-12-28 16:10:00'),(321,'Odeme','INSERT',121,'1500.00','2026-12-28 16:10:00'),(322,'Odeme','INSERT',122,'3000.00','2026-12-28 16:10:00'),(323,'Odeme','INSERT',123,'4500.00','2026-12-28 16:10:00'),(324,'Odeme','INSERT',124,'6000.00','2026-12-28 16:10:00'),(325,'Odeme','INSERT',125,'7500.00','2026-12-28 16:10:00'),(326,'Odeme','INSERT',126,'1500.00','2026-12-28 16:10:00'),(327,'Odeme','INSERT',127,'3000.00','2026-12-28 16:10:00'),(328,'Odeme','INSERT',128,'4500.00','2026-12-28 16:10:00'),(329,'Odeme','INSERT',129,'6000.00','2026-12-28 16:10:00'),(330,'Odeme','INSERT',130,'7500.00','2026-12-28 16:10:00'),(331,'Odeme','INSERT',131,'2500.00','2026-12-28 16:10:00'),(332,'Odeme','INSERT',132,'5000.00','2026-12-28 16:10:00'),(333,'Odeme','INSERT',133,'7500.00','2026-12-28 16:10:00'),(334,'Odeme','INSERT',134,'10000.00','2026-12-28 16:10:00'),(335,'Odeme','INSERT',135,'12500.00','2026-12-28 16:10:00'),(336,'Odeme','INSERT',136,'2500.00','2026-12-28 16:10:00'),(337,'Odeme','INSERT',137,'8000.00','2026-12-28 16:10:00'),(338,'Odeme','INSERT',138,'12000.00','2026-12-28 16:10:00'),(339,'Odeme','INSERT',139,'16000.00','2026-12-28 16:10:00'),(340,'Odeme','INSERT',140,'20000.00','2026-12-28 16:10:00'),(341,'Odeme','INSERT',141,'1500.00','2026-12-28 16:10:00'),(342,'Odeme','INSERT',142,'3000.00','2026-12-28 16:10:00'),(343,'Odeme','INSERT',143,'4500.00','2026-12-28 16:10:00'),(344,'Odeme','INSERT',144,'6000.00','2026-12-28 16:10:00'),(345,'Odeme','INSERT',145,'7500.00','2026-12-28 16:10:00'),(346,'Odeme','INSERT',146,'1500.00','2026-12-28 16:10:00'),(347,'Odeme','INSERT',147,'3000.00','2026-12-28 16:10:00'),(348,'Odeme','INSERT',148,'4500.00','2026-12-28 16:10:00'),(349,'Odeme','INSERT',149,'6000.00','2026-12-28 16:10:00'),(350,'Odeme','INSERT',150,'7500.00','2026-12-28 16:10:00'),(351,'Odeme','INSERT',151,'2500.00','2026-12-28 16:10:00'),(352,'Odeme','INSERT',152,'5000.00','2026-12-28 16:10:00'),(353,'Odeme','INSERT',153,'7500.00','2026-12-28 16:10:00'),(354,'Odeme','INSERT',154,'10000.00','2026-12-28 16:10:00'),(355,'Odeme','INSERT',155,'12500.00','2026-12-28 16:10:00'),(356,'Odeme','INSERT',156,'2500.00','2026-12-28 16:10:00'),(357,'Odeme','INSERT',157,'8000.00','2026-12-28 16:10:00'),(358,'Odeme','INSERT',158,'12000.00','2026-12-28 16:10:00'),(359,'Odeme','INSERT',159,'16000.00','2026-12-28 16:10:00'),(360,'Odeme','INSERT',160,'20000.00','2026-12-28 16:10:00'),(361,'Rezervasyon','INSERT',256,'beklemede','2026-12-28 16:50:18'),(362,'Odeme','INSERT',256,'3800.00','2026-12-28 17:09:41'),(363,'Rezervasyon','UPDATE',162,'onayli -> tamamlandi','2026-12-28 17:09:41');
/*!40000 ALTER TABLE `islemlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konaklama`
--

DROP TABLE IF EXISTS `konaklama`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konaklama` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rezervasyon_id` int NOT NULL,
  `giris_zamani` datetime NOT NULL,
  `cikis_zamani` datetime DEFAULT NULL,
  `personel_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rezervasyon_id` (`rezervasyon_id`),
  KEY `personel_id` (`personel_id`),
  CONSTRAINT `konaklama_ibfk_1` FOREIGN KEY (`rezervasyon_id`) REFERENCES `rezervasyon` (`id`),
  CONSTRAINT `konaklama_ibfk_2` FOREIGN KEY (`personel_id`) REFERENCES `personel` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=259 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konaklama`
--

LOCK TABLES `konaklama` WRITE;
/*!40000 ALTER TABLE `konaklama` DISABLE KEYS */;
INSERT INTO `konaklama` VALUES (1,1,'2026-08-30 14:00:00','2026-08-31 11:00:00',2),(2,2,'2026-08-29 14:00:00','2026-08-31 11:00:00',2),(3,3,'2026-08-28 14:00:00','2026-08-31 11:00:00',2),(4,4,'2026-08-30 14:00:00','2026-09-03 11:00:00',2),(5,5,'2026-08-29 14:00:00','2026-09-03 11:00:00',2),(6,6,'2026-08-28 14:00:00','2026-08-29 11:00:00',2),(7,7,'2026-08-30 14:00:00','2026-09-01 11:00:00',2),(8,8,'2026-08-29 14:00:00','2026-09-01 11:00:00',2),(9,9,'2026-08-28 14:00:00','2026-09-01 11:00:00',2),(10,10,'2026-08-30 14:00:00','2026-09-04 11:00:00',2),(11,11,'2026-08-29 14:00:00','2026-08-30 11:00:00',2),(12,12,'2026-08-28 14:00:00','2026-08-30 11:00:00',2),(13,13,'2026-08-30 14:00:00','2026-09-02 11:00:00',2),(14,14,'2026-08-29 14:00:00','2026-09-02 11:00:00',2),(15,15,'2026-08-28 14:00:00','2026-09-02 11:00:00',2),(16,16,'2026-08-30 14:00:00','2026-08-31 11:00:00',2),(17,17,'2026-08-29 14:00:00','2026-08-31 11:00:00',2),(18,18,'2026-08-28 14:00:00','2026-08-31 11:00:00',2),(19,19,'2026-08-30 14:00:00','2026-09-03 11:00:00',2),(20,20,'2026-08-29 14:00:00','2026-09-03 11:00:00',2),(21,21,'2026-09-12 14:00:00','2026-09-13 11:00:00',2),(22,22,'2026-09-14 14:00:00','2026-09-16 11:00:00',2),(23,23,'2026-09-13 14:00:00','2026-09-16 11:00:00',2),(24,24,'2026-09-12 14:00:00','2026-09-16 11:00:00',2),(25,25,'2026-09-14 14:00:00','2026-09-19 11:00:00',2),(26,26,'2026-09-13 14:00:00','2026-09-14 11:00:00',2),(27,27,'2026-09-12 14:00:00','2026-09-14 11:00:00',2),(28,28,'2026-09-14 14:00:00','2026-09-17 11:00:00',2),(29,29,'2026-09-13 14:00:00','2026-09-17 11:00:00',2),(30,30,'2026-09-12 14:00:00','2026-09-17 11:00:00',2),(31,31,'2026-09-14 14:00:00','2026-09-15 11:00:00',2),(32,32,'2026-09-13 14:00:00','2026-09-15 11:00:00',2),(33,33,'2026-09-12 14:00:00','2026-09-15 11:00:00',2),(34,34,'2026-09-14 14:00:00','2026-09-18 11:00:00',2),(35,35,'2026-09-13 14:00:00','2026-09-18 11:00:00',2),(36,36,'2026-09-12 14:00:00','2026-09-13 11:00:00',2),(37,37,'2026-09-14 14:00:00','2026-09-16 11:00:00',2),(38,38,'2026-09-13 14:00:00','2026-09-16 11:00:00',2),(39,39,'2026-09-12 14:00:00','2026-09-16 11:00:00',2),(40,40,'2026-09-14 14:00:00','2026-09-19 11:00:00',2),(41,41,'2026-09-28 14:00:00','2026-09-29 11:00:00',2),(42,42,'2026-09-27 14:00:00','2026-09-29 11:00:00',2),(43,43,'2026-09-29 14:00:00','2026-10-02 11:00:00',2),(44,44,'2026-09-28 14:00:00','2026-10-02 11:00:00',2),(45,45,'2026-09-27 14:00:00','2026-10-02 11:00:00',2),(46,46,'2026-09-29 14:00:00','2026-09-30 11:00:00',2),(47,47,'2026-09-28 14:00:00','2026-09-30 11:00:00',2),(48,48,'2026-09-27 14:00:00','2026-09-30 11:00:00',2),(49,49,'2026-09-29 14:00:00','2026-10-03 11:00:00',2),(50,50,'2026-09-28 14:00:00','2026-10-03 11:00:00',2),(51,51,'2026-09-27 14:00:00','2026-09-28 11:00:00',2),(52,52,'2026-09-29 14:00:00','2026-10-01 11:00:00',2),(53,53,'2026-09-28 14:00:00','2026-10-01 11:00:00',2),(54,54,'2026-09-27 14:00:00','2026-10-01 11:00:00',2),(55,55,'2026-09-29 14:00:00','2026-10-04 11:00:00',2),(56,56,'2026-09-28 14:00:00','2026-09-29 11:00:00',2),(57,57,'2026-09-27 14:00:00','2026-09-29 11:00:00',2),(58,58,'2026-09-29 14:00:00','2026-10-02 11:00:00',2),(59,59,'2026-09-28 14:00:00','2026-10-02 11:00:00',2),(60,60,'2026-09-27 14:00:00','2026-10-02 11:00:00',2),(61,61,'2026-10-14 14:00:00','2026-10-15 11:00:00',2),(62,62,'2026-10-13 14:00:00','2026-10-15 11:00:00',2),(63,63,'2026-10-12 14:00:00','2026-10-15 11:00:00',2),(64,64,'2026-10-14 14:00:00','2026-10-18 11:00:00',2),(65,65,'2026-10-13 14:00:00','2026-10-18 11:00:00',2),(66,66,'2026-10-12 14:00:00','2026-10-13 11:00:00',2),(67,67,'2026-10-14 14:00:00','2026-10-16 11:00:00',2),(68,68,'2026-10-13 14:00:00','2026-10-16 11:00:00',2),(69,69,'2026-10-12 14:00:00','2026-10-16 11:00:00',2),(70,70,'2026-10-14 14:00:00','2026-10-19 11:00:00',2),(71,71,'2026-10-13 14:00:00','2026-10-14 11:00:00',2),(72,72,'2026-10-12 14:00:00','2026-10-14 11:00:00',2),(73,73,'2026-10-14 14:00:00','2026-10-17 11:00:00',2),(74,74,'2026-10-13 14:00:00','2026-10-17 11:00:00',2),(75,75,'2026-10-12 14:00:00','2026-10-17 11:00:00',2),(76,76,'2026-10-14 14:00:00','2026-10-15 11:00:00',2),(77,77,'2026-10-13 14:00:00','2026-10-15 11:00:00',2),(78,78,'2026-10-12 14:00:00','2026-10-15 11:00:00',2),(79,79,'2026-10-14 14:00:00','2026-10-18 11:00:00',2),(80,80,'2026-10-13 14:00:00','2026-10-18 11:00:00',2),(81,81,'2026-10-27 14:00:00','2026-10-28 11:00:00',2),(82,82,'2026-10-29 14:00:00','2026-10-31 11:00:00',2),(83,83,'2026-10-28 14:00:00','2026-10-31 11:00:00',2),(84,84,'2026-10-27 14:00:00','2026-10-31 11:00:00',2),(85,85,'2026-10-29 14:00:00','2026-11-03 11:00:00',2),(86,86,'2026-10-28 14:00:00','2026-10-29 11:00:00',2),(87,87,'2026-10-27 14:00:00','2026-10-29 11:00:00',2),(88,88,'2026-10-29 14:00:00','2026-11-01 11:00:00',2),(89,89,'2026-10-28 14:00:00','2026-11-01 11:00:00',2),(90,90,'2026-10-27 14:00:00','2026-11-01 11:00:00',2),(91,91,'2026-10-29 14:00:00','2026-10-30 11:00:00',2),(92,92,'2026-10-28 14:00:00','2026-10-30 11:00:00',2),(93,93,'2026-10-27 14:00:00','2026-10-30 11:00:00',2),(94,94,'2026-10-29 14:00:00','2026-11-02 11:00:00',2),(95,95,'2026-10-28 14:00:00','2026-11-02 11:00:00',2),(96,96,'2026-10-27 14:00:00','2026-10-28 11:00:00',2),(97,97,'2026-10-29 14:00:00','2026-10-31 11:00:00',2),(98,98,'2026-10-28 14:00:00','2026-10-31 11:00:00',2),(99,99,'2026-10-27 14:00:00','2026-10-31 11:00:00',2),(100,100,'2026-10-29 14:00:00','2026-11-03 11:00:00',2),(101,101,'2026-11-12 14:00:00','2026-11-13 11:00:00',2),(102,102,'2026-11-11 14:00:00','2026-11-13 11:00:00',2),(103,103,'2026-11-13 14:00:00','2026-11-16 11:00:00',2),(104,104,'2026-11-12 14:00:00','2026-11-16 11:00:00',2),(105,105,'2026-11-11 14:00:00','2026-11-16 11:00:00',2),(106,106,'2026-11-13 14:00:00','2026-11-14 11:00:00',2),(107,107,'2026-11-12 14:00:00','2026-11-14 11:00:00',2),(108,108,'2026-11-11 14:00:00','2026-11-14 11:00:00',2),(109,109,'2026-11-13 14:00:00','2026-11-17 11:00:00',2),(110,110,'2026-11-12 14:00:00','2026-11-17 11:00:00',2),(111,111,'2026-11-11 14:00:00','2026-11-12 11:00:00',2),(112,112,'2026-11-13 14:00:00','2026-11-15 11:00:00',2),(113,113,'2026-11-12 14:00:00','2026-11-15 11:00:00',2),(114,114,'2026-11-11 14:00:00','2026-11-15 11:00:00',2),(115,115,'2026-11-13 14:00:00','2026-11-18 11:00:00',2),(116,116,'2026-11-12 14:00:00','2026-11-13 11:00:00',2),(117,117,'2026-11-11 14:00:00','2026-11-13 11:00:00',2),(118,118,'2026-11-13 14:00:00','2026-11-16 11:00:00',2),(119,119,'2026-11-12 14:00:00','2026-11-16 11:00:00',2),(120,120,'2026-11-11 14:00:00','2026-11-16 11:00:00',2),(121,121,'2026-11-28 14:00:00','2026-11-29 11:00:00',2),(122,122,'2026-11-27 14:00:00','2026-11-29 11:00:00',2),(123,123,'2026-11-26 14:00:00','2026-11-29 11:00:00',2),(124,124,'2026-11-28 14:00:00','2026-12-02 11:00:00',2),(125,125,'2026-11-27 14:00:00','2026-12-02 11:00:00',2),(126,126,'2026-11-26 14:00:00','2026-11-27 11:00:00',2),(127,127,'2026-11-28 14:00:00','2026-11-30 11:00:00',2),(128,128,'2026-11-27 14:00:00','2026-11-30 11:00:00',2),(129,129,'2026-11-26 14:00:00','2026-11-30 11:00:00',2),(130,130,'2026-11-28 14:00:00','2026-12-03 11:00:00',2),(131,131,'2026-11-27 14:00:00','2026-11-28 11:00:00',2),(132,132,'2026-11-26 14:00:00','2026-11-28 11:00:00',2),(133,133,'2026-11-28 14:00:00','2026-12-01 11:00:00',2),(134,134,'2026-11-27 14:00:00','2026-12-01 11:00:00',2),(135,135,'2026-11-26 14:00:00','2026-12-01 11:00:00',2),(136,136,'2026-11-28 14:00:00','2026-11-29 11:00:00',2),(137,137,'2026-11-27 14:00:00','2026-11-29 11:00:00',2),(138,138,'2026-11-26 14:00:00','2026-11-29 11:00:00',2),(139,139,'2026-11-28 14:00:00','2026-12-02 11:00:00',2),(140,140,'2026-11-27 14:00:00','2026-12-02 11:00:00',2),(141,141,'2026-12-11 14:00:00','2026-12-12 11:00:00',2),(142,142,'2026-12-13 14:00:00','2026-12-15 11:00:00',2),(143,143,'2026-12-12 14:00:00','2026-12-15 11:00:00',2),(144,144,'2026-12-11 14:00:00','2026-12-15 11:00:00',2),(145,145,'2026-12-13 14:00:00','2026-12-18 11:00:00',2),(146,146,'2026-12-12 14:00:00','2026-12-13 11:00:00',2),(147,147,'2026-12-11 14:00:00','2026-12-13 11:00:00',2),(148,148,'2026-12-13 14:00:00','2026-12-16 11:00:00',2),(149,149,'2026-12-12 14:00:00','2026-12-16 11:00:00',2),(150,150,'2026-12-11 14:00:00','2026-12-16 11:00:00',2),(151,151,'2026-12-13 14:00:00','2026-12-14 11:00:00',2),(152,152,'2026-12-12 14:00:00','2026-12-14 11:00:00',2),(153,153,'2026-12-11 14:00:00','2026-12-14 11:00:00',2),(154,154,'2026-12-13 14:00:00','2026-12-17 11:00:00',2),(155,155,'2026-12-12 14:00:00','2026-12-17 11:00:00',2),(156,156,'2026-12-11 14:00:00','2026-12-12 11:00:00',2),(157,157,'2026-12-13 14:00:00','2026-12-15 11:00:00',2),(158,158,'2026-12-12 14:00:00','2026-12-15 11:00:00',2),(159,159,'2026-12-11 14:00:00','2026-12-15 11:00:00',2),(160,160,'2026-12-13 14:00:00','2026-12-18 11:00:00',2),(161,161,'2026-12-27 14:00:00',NULL,2),(162,162,'2026-12-26 14:00:00','2026-12-28 17:09:41',2),(163,164,'2026-12-27 14:00:00',NULL,2),(164,165,'2026-12-26 14:00:00',NULL,2),(165,167,'2026-12-27 14:00:00',NULL,2),(166,168,'2026-12-26 14:00:00',NULL,2),(167,170,'2026-12-27 14:00:00',NULL,2),(168,171,'2026-12-26 14:00:00',NULL,2),(169,173,'2026-12-27 14:00:00',NULL,2),(170,174,'2026-12-26 14:00:00',NULL,2),(171,176,'2026-12-27 14:00:00',NULL,2),(172,177,'2026-12-26 14:00:00',NULL,2),(173,179,'2026-12-27 14:00:00',NULL,2),(174,180,'2026-12-26 14:00:00',NULL,2),(256,163,'2026-12-28 17:07:28',NULL,1),(257,166,'2026-12-28 17:07:32',NULL,1),(258,169,'2026-12-28 17:07:33',NULL,1);
/*!40000 ALTER TABLE `konaklama` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konaklamahizmeti`
--

DROP TABLE IF EXISTS `konaklamahizmeti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konaklamahizmeti` (
  `id` int NOT NULL AUTO_INCREMENT,
  `konaklama_id` int NOT NULL,
  `ek_hizmet_id` int NOT NULL,
  `adet` int NOT NULL,
  `birim_fiyat` decimal(10,2) NOT NULL,
  `tarih` date NOT NULL,
  PRIMARY KEY (`id`),
  KEY `konaklama_id` (`konaklama_id`),
  KEY `ek_hizmet_id` (`ek_hizmet_id`),
  CONSTRAINT `konaklamahizmeti_ibfk_1` FOREIGN KEY (`konaklama_id`) REFERENCES `konaklama` (`id`),
  CONSTRAINT `konaklamahizmeti_ibfk_2` FOREIGN KEY (`ek_hizmet_id`) REFERENCES `ekhizmet` (`id`),
  CONSTRAINT `konaklamahizmeti_chk_1` CHECK ((`adet` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konaklamahizmeti`
--

LOCK TABLES `konaklamahizmeti` WRITE;
/*!40000 ALTER TABLE `konaklamahizmeti` DISABLE KEYS */;
INSERT INTO `konaklamahizmeti` VALUES (1,162,2,1,800.00,'2026-12-28');
/*!40000 ALTER TABLE `konaklamahizmeti` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kullanici`
--

DROP TABLE IF EXISTS `kullanici`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kullanici` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kullanici_adi` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `sifre_hash` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `rol` enum('misafir','resepsiyon','yonetici') COLLATE utf8mb4_turkish_ci NOT NULL,
  `misafir_id` int DEFAULT NULL,
  `personel_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kullanici_adi` (`kullanici_adi`),
  KEY `misafir_id` (`misafir_id`),
  KEY `personel_id` (`personel_id`),
  CONSTRAINT `kullanici_ibfk_1` FOREIGN KEY (`misafir_id`) REFERENCES `misafir` (`id`),
  CONSTRAINT `kullanici_ibfk_2` FOREIGN KEY (`personel_id`) REFERENCES `personel` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kullanici`
--

LOCK TABLES `kullanici` WRITE;
/*!40000 ALTER TABLE `kullanici` DISABLE KEYS */;
INSERT INTO `kullanici` VALUES (1,'yonetici','$2a$10$seGjuh0m9EU/VV6vaAtiq.ko.Ab8GR9ZWX4sO1VedeJ5Up0YzhlX6','yonetici',NULL,1),(2,'resepsiyon','$2a$10$seGjuh0m9EU/VV6vaAtiq.ko.Ab8GR9ZWX4sO1VedeJ5Up0YzhlX6','resepsiyon',NULL,2),(3,'test@example.com','$2a$10$ZRnz6LGvvEhE/eXbTG.v6uUFmyddEmv7k2ilgVcUQjYEVn8wHrHsK','misafir',64,NULL);
/*!40000 ALTER TABLE `kullanici` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `misafir`
--

DROP TABLE IF EXISTS `misafir`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `misafir` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ad` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `soyad` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `kimlik_no` varchar(20) COLLATE utf8mb4_turkish_ci NOT NULL,
  `telefon` varchar(20) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `eposta` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `dogum_tarihi` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kimlik_no` (`kimlik_no`),
  UNIQUE KEY `eposta` (`eposta`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `misafir`
--

LOCK TABLES `misafir` WRITE;
/*!40000 ALTER TABLE `misafir` DISABLE KEYS */;
INSERT INTO `misafir` VALUES (1,'Misafir1','Test','TEST1','05001','misafir1@example.com','1970-07-20'),(2,'Misafir2','Test','TEST2','05002','misafir2@example.com','1971-02-05'),(3,'Misafir3','Test','TEST3','05003','misafir3@example.com','1971-08-24'),(4,'Misafir4','Test','TEST4','05004','misafir4@example.com','1972-03-11'),(5,'Misafir5','Test','TEST5','05005','misafir5@example.com','1972-09-27'),(6,'Misafir6','Test','TEST6','05006','misafir6@example.com','1973-04-15'),(7,'Misafir7','Test','TEST7','05007','misafir7@example.com','1973-11-01'),(8,'Misafir8','Test','TEST8','05008','misafir8@example.com','1974-05-20'),(9,'Misafir9','Test','TEST9','05009','misafir9@example.com','1974-12-06'),(10,'Misafir10','Test','TEST10','050010','misafir10@example.com','1975-06-24'),(11,'Misafir11','Test','TEST11','050011','misafir11@example.com','1976-01-10'),(12,'Misafir12','Test','TEST12','050012','misafir12@example.com','1976-07-28'),(13,'Misafir13','Test','TEST13','050013','misafir13@example.com','1977-02-13'),(14,'Misafir14','Test','TEST14','050014','misafir14@example.com','1977-09-01'),(15,'Misafir15','Test','TEST15','050015','misafir15@example.com','1978-03-20'),(16,'Misafir16','Test','TEST16','050016','misafir16@example.com','1978-10-06'),(17,'Misafir17','Test','TEST17','050017','misafir17@example.com','1979-04-24'),(18,'Misafir18','Test','TEST18','050018','misafir18@example.com','1979-11-10'),(19,'Misafir19','Test','TEST19','050019','misafir19@example.com','1980-05-28'),(20,'Misafir20','Test','TEST20','050020','misafir20@example.com','1980-12-14'),(21,'Misafir21','Test','TEST21','050021','misafir21@example.com','1981-07-02'),(22,'Misafir22','Test','TEST22','050022','misafir22@example.com','1982-01-18'),(23,'Misafir23','Test','TEST23','050023','misafir23@example.com','1982-08-06'),(24,'Misafir24','Test','TEST24','050024','misafir24@example.com','1983-02-22'),(25,'Misafir25','Test','TEST25','050025','misafir25@example.com','1983-09-10'),(26,'Misafir26','Test','TEST26','050026','misafir26@example.com','1984-03-28'),(27,'Misafir27','Test','TEST27','050027','misafir27@example.com','1984-10-14'),(28,'Misafir28','Test','TEST28','050028','misafir28@example.com','1985-05-02'),(29,'Misafir29','Test','TEST29','050029','misafir29@example.com','1985-11-18'),(30,'Misafir30','Test','TEST30','050030','misafir30@example.com','1986-06-06'),(31,'Misafir31','Test','TEST31','050031','misafir31@example.com','1986-12-23'),(32,'Misafir32','Test','TEST32','050032','misafir32@example.com','1987-07-11'),(33,'Misafir33','Test','TEST33','050033','misafir33@example.com','1988-01-27'),(34,'Misafir34','Test','TEST34','050034','misafir34@example.com','1988-08-14'),(35,'Misafir35','Test','TEST35','050035','misafir35@example.com','1989-03-02'),(36,'Misafir36','Test','TEST36','050036','misafir36@example.com','1989-09-18'),(37,'Misafir37','Test','TEST37','050037','misafir37@example.com','1990-04-06'),(38,'Misafir38','Test','TEST38','050038','misafir38@example.com','1990-10-23'),(39,'Misafir39','Test','TEST39','050039','misafir39@example.com','1991-05-11'),(40,'Misafir40','Test','TEST40','050040','misafir40@example.com','1991-11-27'),(41,'Misafir41','Test','TEST41','050041','misafir41@example.com','1992-06-14'),(42,'Misafir42','Test','TEST42','050042','misafir42@example.com','1992-12-31'),(43,'Misafir43','Test','TEST43','050043','misafir43@example.com','1993-07-19'),(44,'Misafir44','Test','TEST44','050044','misafir44@example.com','1994-02-04'),(45,'Misafir45','Test','TEST45','050045','misafir45@example.com','1994-08-23'),(46,'Misafir46','Test','TEST46','050046','misafir46@example.com','1995-03-11'),(47,'Misafir47','Test','TEST47','050047','misafir47@example.com','1995-09-27'),(48,'Misafir48','Test','TEST48','050048','misafir48@example.com','1996-04-14'),(49,'Misafir49','Test','TEST49','050049','misafir49@example.com','1996-10-31'),(50,'Misafir50','Test','TEST50','050050','misafir50@example.com','1997-05-19'),(64,'Test','Misafir','TEST999','05000000000','test@example.com','2000-01-01');
/*!40000 ALTER TABLE `misafir` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oda`
--

DROP TABLE IF EXISTS `oda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `oda_no` varchar(10) COLLATE utf8mb4_turkish_ci NOT NULL,
  `kat` int NOT NULL,
  `oda_tipi_id` int NOT NULL,
  `durum` enum('bos','dolu','temizlikte','bakimda') COLLATE utf8mb4_turkish_ci NOT NULL DEFAULT 'bos',
  PRIMARY KEY (`id`),
  UNIQUE KEY `oda_no` (`oda_no`),
  KEY `oda_tipi_id` (`oda_tipi_id`),
  CONSTRAINT `oda_ibfk_1` FOREIGN KEY (`oda_tipi_id`) REFERENCES `odatipi` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oda`
--

LOCK TABLES `oda` WRITE;
/*!40000 ALTER TABLE `oda` DISABLE KEYS */;
INSERT INTO `oda` VALUES (1,'101',1,1,'dolu'),(2,'102',1,1,'bos'),(3,'103',1,1,'dolu'),(4,'104',1,1,'dolu'),(5,'105',1,1,'dolu'),(6,'201',2,1,'dolu'),(7,'202',2,1,'dolu'),(8,'203',2,1,'dolu'),(9,'204',2,1,'dolu'),(10,'205',2,1,'dolu'),(11,'301',3,2,'dolu'),(12,'302',3,2,'bos'),(13,'303',3,2,'dolu'),(14,'304',3,2,'dolu'),(15,'305',3,2,'bos'),(16,'401',4,2,'dolu'),(17,'402',4,3,'dolu'),(18,'403',4,3,'bos'),(19,'404',4,3,'dolu'),(20,'405',4,3,'dolu');
/*!40000 ALTER TABLE `oda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odatipi`
--

DROP TABLE IF EXISTS `odatipi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odatipi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ad` varchar(30) COLLATE utf8mb4_turkish_ci NOT NULL,
  `kapasite` int NOT NULL,
  `aciklama` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `temel_fiyat` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad` (`ad`),
  CONSTRAINT `odatipi_chk_1` CHECK ((`kapasite` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odatipi`
--

LOCK TABLES `odatipi` WRITE;
/*!40000 ALTER TABLE `odatipi` DISABLE KEYS */;
INSERT INTO `odatipi` VALUES (1,'Standart',2,'Standart oda',1500.00),(2,'Deluxe',3,'Deniz manzarali',2500.00),(3,'Suit',4,'Aile suiti',4000.00);
/*!40000 ALTER TABLE `odatipi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odeme`
--

DROP TABLE IF EXISTS `odeme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odeme` (
  `id` int NOT NULL AUTO_INCREMENT,
  `konaklama_id` int NOT NULL,
  `tutar` decimal(10,2) NOT NULL,
  `tur` enum('nakit','kart') COLLATE utf8mb4_turkish_ci NOT NULL,
  `tarih` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `konaklama_id` (`konaklama_id`),
  CONSTRAINT `odeme_ibfk_1` FOREIGN KEY (`konaklama_id`) REFERENCES `konaklama` (`id`),
  CONSTRAINT `odeme_chk_1` CHECK ((`tutar` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=257 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odeme`
--

LOCK TABLES `odeme` WRITE;
/*!40000 ALTER TABLE `odeme` DISABLE KEYS */;
INSERT INTO `odeme` VALUES (1,1,2200.00,'kart','2026-08-31 11:00:00'),(2,2,4400.00,'kart','2026-08-31 11:00:00'),(3,3,6600.00,'kart','2026-08-31 11:00:00'),(4,4,8800.00,'kart','2026-09-03 11:00:00'),(5,5,11000.00,'kart','2026-09-03 11:00:00'),(6,6,2200.00,'kart','2026-08-29 11:00:00'),(7,7,4400.00,'kart','2026-09-01 11:00:00'),(8,8,6600.00,'kart','2026-09-01 11:00:00'),(9,9,8800.00,'kart','2026-09-01 11:00:00'),(10,10,11000.00,'kart','2026-09-04 11:00:00'),(11,11,3500.00,'kart','2026-08-30 11:00:00'),(12,12,7000.00,'kart','2026-08-30 11:00:00'),(13,13,10500.00,'kart','2026-09-02 11:00:00'),(14,14,14000.00,'kart','2026-09-02 11:00:00'),(15,15,17500.00,'kart','2026-09-02 11:00:00'),(16,16,3500.00,'kart','2026-08-31 11:00:00'),(17,17,11000.00,'kart','2026-08-31 11:00:00'),(18,18,16500.00,'kart','2026-08-31 11:00:00'),(19,19,22000.00,'kart','2026-09-03 11:00:00'),(20,20,27500.00,'kart','2026-09-03 11:00:00'),(21,21,2200.00,'kart','2026-09-13 11:00:00'),(22,22,4400.00,'kart','2026-09-16 11:00:00'),(23,23,6600.00,'kart','2026-09-16 11:00:00'),(24,24,8800.00,'kart','2026-09-16 11:00:00'),(25,25,8900.00,'kart','2026-09-19 11:00:00'),(26,26,2200.00,'kart','2026-09-14 11:00:00'),(27,27,4400.00,'kart','2026-09-14 11:00:00'),(28,28,5900.00,'kart','2026-09-17 11:00:00'),(29,29,8100.00,'kart','2026-09-17 11:00:00'),(30,30,10300.00,'kart','2026-09-17 11:00:00'),(31,31,3500.00,'kart','2026-09-15 11:00:00'),(32,32,7000.00,'kart','2026-09-15 11:00:00'),(33,33,10500.00,'kart','2026-09-15 11:00:00'),(34,34,12000.00,'kart','2026-09-18 11:00:00'),(35,35,15500.00,'kart','2026-09-18 11:00:00'),(36,36,3500.00,'kart','2026-09-13 11:00:00'),(37,37,11000.00,'kart','2026-09-16 11:00:00'),(38,38,16500.00,'kart','2026-09-16 11:00:00'),(39,39,22000.00,'kart','2026-09-16 11:00:00'),(40,40,23000.00,'kart','2026-09-19 11:00:00'),(41,41,1500.00,'kart','2026-09-29 11:00:00'),(42,42,3000.00,'kart','2026-09-29 11:00:00'),(43,43,4500.00,'kart','2026-10-02 11:00:00'),(44,44,6000.00,'kart','2026-10-02 11:00:00'),(45,45,7500.00,'kart','2026-10-02 11:00:00'),(46,46,1500.00,'kart','2026-09-30 11:00:00'),(47,47,3000.00,'kart','2026-09-30 11:00:00'),(48,48,4500.00,'kart','2026-09-30 11:00:00'),(49,49,6000.00,'kart','2026-10-03 11:00:00'),(50,50,7500.00,'kart','2026-10-03 11:00:00'),(51,51,2500.00,'kart','2026-09-28 11:00:00'),(52,52,5000.00,'kart','2026-10-01 11:00:00'),(53,53,7500.00,'kart','2026-10-01 11:00:00'),(54,54,10000.00,'kart','2026-10-01 11:00:00'),(55,55,12500.00,'kart','2026-10-04 11:00:00'),(56,56,2500.00,'kart','2026-09-29 11:00:00'),(57,57,8000.00,'kart','2026-09-29 11:00:00'),(58,58,12000.00,'kart','2026-10-02 11:00:00'),(59,59,16000.00,'kart','2026-10-02 11:00:00'),(60,60,20000.00,'kart','2026-10-02 11:00:00'),(61,61,1500.00,'kart','2026-10-15 11:00:00'),(62,62,3000.00,'kart','2026-10-15 11:00:00'),(63,63,4500.00,'kart','2026-10-15 11:00:00'),(64,64,6000.00,'kart','2026-10-18 11:00:00'),(65,65,7500.00,'kart','2026-10-18 11:00:00'),(66,66,1500.00,'kart','2026-10-13 11:00:00'),(67,67,3000.00,'kart','2026-10-16 11:00:00'),(68,68,4500.00,'kart','2026-10-16 11:00:00'),(69,69,6000.00,'kart','2026-10-16 11:00:00'),(70,70,7500.00,'kart','2026-10-19 11:00:00'),(71,71,2500.00,'kart','2026-10-14 11:00:00'),(72,72,5000.00,'kart','2026-10-14 11:00:00'),(73,73,7500.00,'kart','2026-10-17 11:00:00'),(74,74,10000.00,'kart','2026-10-17 11:00:00'),(75,75,12500.00,'kart','2026-10-17 11:00:00'),(76,76,2500.00,'kart','2026-10-15 11:00:00'),(77,77,8000.00,'kart','2026-10-15 11:00:00'),(78,78,12000.00,'kart','2026-10-15 11:00:00'),(79,79,16000.00,'kart','2026-10-18 11:00:00'),(80,80,20000.00,'kart','2026-10-18 11:00:00'),(81,81,1500.00,'kart','2026-10-28 11:00:00'),(82,82,3000.00,'kart','2026-10-31 11:00:00'),(83,83,4500.00,'kart','2026-10-31 11:00:00'),(84,84,6000.00,'kart','2026-10-31 11:00:00'),(85,85,7500.00,'kart','2026-11-03 11:00:00'),(86,86,1500.00,'kart','2026-10-29 11:00:00'),(87,87,3000.00,'kart','2026-10-29 11:00:00'),(88,88,4500.00,'kart','2026-11-01 11:00:00'),(89,89,6000.00,'kart','2026-11-01 11:00:00'),(90,90,7500.00,'kart','2026-11-01 11:00:00'),(91,91,2500.00,'kart','2026-10-30 11:00:00'),(92,92,5000.00,'kart','2026-10-30 11:00:00'),(93,93,7500.00,'kart','2026-10-30 11:00:00'),(94,94,10000.00,'kart','2026-11-02 11:00:00'),(95,95,12500.00,'kart','2026-11-02 11:00:00'),(96,96,2500.00,'kart','2026-10-28 11:00:00'),(97,97,8000.00,'kart','2026-10-31 11:00:00'),(98,98,12000.00,'kart','2026-10-31 11:00:00'),(99,99,16000.00,'kart','2026-10-31 11:00:00'),(100,100,20000.00,'kart','2026-11-03 11:00:00'),(101,101,1500.00,'kart','2026-11-13 11:00:00'),(102,102,3000.00,'kart','2026-11-13 11:00:00'),(103,103,4500.00,'kart','2026-11-16 11:00:00'),(104,104,6000.00,'kart','2026-11-16 11:00:00'),(105,105,7500.00,'kart','2026-11-16 11:00:00'),(106,106,1500.00,'kart','2026-11-14 11:00:00'),(107,107,3000.00,'kart','2026-11-14 11:00:00'),(108,108,4500.00,'kart','2026-11-14 11:00:00'),(109,109,6000.00,'kart','2026-11-17 11:00:00'),(110,110,7500.00,'kart','2026-11-17 11:00:00'),(111,111,2500.00,'kart','2026-11-12 11:00:00'),(112,112,5000.00,'kart','2026-11-15 11:00:00'),(113,113,7500.00,'kart','2026-11-15 11:00:00'),(114,114,10000.00,'kart','2026-11-15 11:00:00'),(115,115,12500.00,'kart','2026-11-18 11:00:00'),(116,116,2500.00,'kart','2026-11-13 11:00:00'),(117,117,8000.00,'kart','2026-11-13 11:00:00'),(118,118,12000.00,'kart','2026-11-16 11:00:00'),(119,119,16000.00,'kart','2026-11-16 11:00:00'),(120,120,20000.00,'kart','2026-11-16 11:00:00'),(121,121,1500.00,'kart','2026-11-29 11:00:00'),(122,122,3000.00,'kart','2026-11-29 11:00:00'),(123,123,4500.00,'kart','2026-11-29 11:00:00'),(124,124,6000.00,'kart','2026-12-02 11:00:00'),(125,125,7500.00,'kart','2026-12-02 11:00:00'),(126,126,1500.00,'kart','2026-11-27 11:00:00'),(127,127,3000.00,'kart','2026-11-30 11:00:00'),(128,128,4500.00,'kart','2026-11-30 11:00:00'),(129,129,6000.00,'kart','2026-11-30 11:00:00'),(130,130,7500.00,'kart','2026-12-03 11:00:00'),(131,131,2500.00,'kart','2026-11-28 11:00:00'),(132,132,5000.00,'kart','2026-11-28 11:00:00'),(133,133,7500.00,'kart','2026-12-01 11:00:00'),(134,134,10000.00,'kart','2026-12-01 11:00:00'),(135,135,12500.00,'kart','2026-12-01 11:00:00'),(136,136,2500.00,'kart','2026-11-29 11:00:00'),(137,137,8000.00,'kart','2026-11-29 11:00:00'),(138,138,12000.00,'kart','2026-11-29 11:00:00'),(139,139,16000.00,'kart','2026-12-02 11:00:00'),(140,140,20000.00,'kart','2026-12-02 11:00:00'),(141,141,1500.00,'kart','2026-12-12 11:00:00'),(142,142,3000.00,'kart','2026-12-15 11:00:00'),(143,143,4500.00,'kart','2026-12-15 11:00:00'),(144,144,6000.00,'kart','2026-12-15 11:00:00'),(145,145,7500.00,'kart','2026-12-18 11:00:00'),(146,146,1500.00,'kart','2026-12-13 11:00:00'),(147,147,3000.00,'kart','2026-12-13 11:00:00'),(148,148,4500.00,'kart','2026-12-16 11:00:00'),(149,149,6000.00,'kart','2026-12-16 11:00:00'),(150,150,7500.00,'kart','2026-12-16 11:00:00'),(151,151,2500.00,'kart','2026-12-14 11:00:00'),(152,152,5000.00,'kart','2026-12-14 11:00:00'),(153,153,7500.00,'kart','2026-12-14 11:00:00'),(154,154,10000.00,'kart','2026-12-17 11:00:00'),(155,155,12500.00,'kart','2026-12-17 11:00:00'),(156,156,2500.00,'kart','2026-12-12 11:00:00'),(157,157,8000.00,'kart','2026-12-15 11:00:00'),(158,158,12000.00,'kart','2026-12-15 11:00:00'),(159,159,16000.00,'kart','2026-12-15 11:00:00'),(160,160,20000.00,'kart','2026-12-18 11:00:00'),(256,162,3800.00,'kart','2026-12-28 17:09:41');
/*!40000 ALTER TABLE `odeme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personel`
--

DROP TABLE IF EXISTS `personel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personel` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ad` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `soyad` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `gorev` enum('resepsiyon','kat_gorevlisi','yonetici') COLLATE utf8mb4_turkish_ci NOT NULL,
  `ise_giris` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personel`
--

LOCK TABLES `personel` WRITE;
/*!40000 ALTER TABLE `personel` DISABLE KEYS */;
INSERT INTO `personel` VALUES (1,'Ayse','Yilmaz','yonetici','2020-01-01'),(2,'Mehmet','Kaya','resepsiyon','2022-03-01'),(3,'Fatma','Demir','kat_gorevlisi','2023-05-01');
/*!40000 ALTER TABLE `personel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rezervasyon`
--

DROP TABLE IF EXISTS `rezervasyon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rezervasyon` (
  `id` int NOT NULL AUTO_INCREMENT,
  `misafir_id` int NOT NULL,
  `oda_id` int NOT NULL,
  `giris` date NOT NULL,
  `cikis` date NOT NULL,
  `kisi` int NOT NULL,
  `durum` enum('beklemede','onayli','iptal','tamamlandi') COLLATE utf8mb4_turkish_ci NOT NULL DEFAULT 'beklemede',
  `oda_ucreti` decimal(10,2) DEFAULT NULL,
  `olusturma` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `misafir_id` (`misafir_id`),
  KEY `ix_rez_oda_tarih` (`oda_id`,`giris`,`cikis`),
  KEY `ix_rez_giris` (`giris`),
  KEY `ix_rez_cikis` (`cikis`),
  CONSTRAINT `rezervasyon_ibfk_1` FOREIGN KEY (`misafir_id`) REFERENCES `misafir` (`id`),
  CONSTRAINT `rezervasyon_ibfk_2` FOREIGN KEY (`oda_id`) REFERENCES `oda` (`id`),
  CONSTRAINT `rezervasyon_chk_1` CHECK ((`cikis` > `giris`)),
  CONSTRAINT `rezervasyon_chk_2` CHECK ((`kisi` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=257 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rezervasyon`
--

LOCK TABLES `rezervasyon` WRITE;
/*!40000 ALTER TABLE `rezervasyon` DISABLE KEYS */;
INSERT INTO `rezervasyon` VALUES (1,1,1,'2026-08-30','2026-08-31',1,'tamamlandi',2200.00,'2026-12-28 16:10:00'),(2,2,2,'2026-08-29','2026-08-31',2,'tamamlandi',4400.00,'2026-12-28 16:10:00'),(3,3,3,'2026-08-28','2026-08-31',1,'tamamlandi',6600.00,'2026-12-28 16:10:00'),(4,4,4,'2026-08-30','2026-09-03',2,'tamamlandi',8800.00,'2026-12-28 16:10:00'),(5,5,5,'2026-08-29','2026-09-03',1,'tamamlandi',11000.00,'2026-12-28 16:10:00'),(6,6,6,'2026-08-28','2026-08-29',2,'tamamlandi',2200.00,'2026-12-28 16:10:00'),(7,7,7,'2026-08-30','2026-09-01',1,'tamamlandi',4400.00,'2026-12-28 16:10:00'),(8,8,8,'2026-08-29','2026-09-01',2,'tamamlandi',6600.00,'2026-12-28 16:10:00'),(9,9,9,'2026-08-28','2026-09-01',1,'tamamlandi',8800.00,'2026-12-28 16:10:00'),(10,10,10,'2026-08-30','2026-09-04',2,'tamamlandi',11000.00,'2026-12-28 16:10:00'),(11,11,11,'2026-08-29','2026-08-30',1,'tamamlandi',3500.00,'2026-12-28 16:10:00'),(12,12,12,'2026-08-28','2026-08-30',2,'tamamlandi',7000.00,'2026-12-28 16:10:00'),(13,13,13,'2026-08-30','2026-09-02',1,'tamamlandi',10500.00,'2026-12-28 16:10:00'),(14,14,14,'2026-08-29','2026-09-02',2,'tamamlandi',14000.00,'2026-12-28 16:10:00'),(15,15,15,'2026-08-28','2026-09-02',1,'tamamlandi',17500.00,'2026-12-28 16:10:00'),(16,16,16,'2026-08-30','2026-08-31',2,'tamamlandi',3500.00,'2026-12-28 16:10:00'),(17,17,17,'2026-08-29','2026-08-31',1,'tamamlandi',11000.00,'2026-12-28 16:10:00'),(18,18,18,'2026-08-28','2026-08-31',2,'tamamlandi',16500.00,'2026-12-28 16:10:00'),(19,19,19,'2026-08-30','2026-09-03',1,'tamamlandi',22000.00,'2026-12-28 16:10:00'),(20,20,20,'2026-08-29','2026-09-03',2,'tamamlandi',27500.00,'2026-12-28 16:10:00'),(21,21,1,'2026-09-12','2026-09-13',1,'tamamlandi',2200.00,'2026-12-28 16:10:00'),(22,22,2,'2026-09-14','2026-09-16',2,'tamamlandi',4400.00,'2026-12-28 16:10:00'),(23,23,3,'2026-09-13','2026-09-16',1,'tamamlandi',6600.00,'2026-12-28 16:10:00'),(24,24,4,'2026-09-12','2026-09-16',2,'tamamlandi',8800.00,'2026-12-28 16:10:00'),(25,25,5,'2026-09-14','2026-09-19',1,'tamamlandi',8900.00,'2026-12-28 16:10:00'),(26,26,6,'2026-09-13','2026-09-14',2,'tamamlandi',2200.00,'2026-12-28 16:10:00'),(27,27,7,'2026-09-12','2026-09-14',1,'tamamlandi',4400.00,'2026-12-28 16:10:00'),(28,28,8,'2026-09-14','2026-09-17',2,'tamamlandi',5900.00,'2026-12-28 16:10:00'),(29,29,9,'2026-09-13','2026-09-17',1,'tamamlandi',8100.00,'2026-12-28 16:10:00'),(30,30,10,'2026-09-12','2026-09-17',2,'tamamlandi',10300.00,'2026-12-28 16:10:00'),(31,31,11,'2026-09-14','2026-09-15',1,'tamamlandi',3500.00,'2026-12-28 16:10:00'),(32,32,12,'2026-09-13','2026-09-15',2,'tamamlandi',7000.00,'2026-12-28 16:10:00'),(33,33,13,'2026-09-12','2026-09-15',1,'tamamlandi',10500.00,'2026-12-28 16:10:00'),(34,34,14,'2026-09-14','2026-09-18',2,'tamamlandi',12000.00,'2026-12-28 16:10:00'),(35,35,15,'2026-09-13','2026-09-18',1,'tamamlandi',15500.00,'2026-12-28 16:10:00'),(36,36,16,'2026-09-12','2026-09-13',2,'tamamlandi',3500.00,'2026-12-28 16:10:00'),(37,37,17,'2026-09-14','2026-09-16',1,'tamamlandi',11000.00,'2026-12-28 16:10:00'),(38,38,18,'2026-09-13','2026-09-16',2,'tamamlandi',16500.00,'2026-12-28 16:10:00'),(39,39,19,'2026-09-12','2026-09-16',1,'tamamlandi',22000.00,'2026-12-28 16:10:00'),(40,40,20,'2026-09-14','2026-09-19',2,'tamamlandi',23000.00,'2026-12-28 16:10:00'),(41,41,1,'2026-09-28','2026-09-29',1,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(42,42,2,'2026-09-27','2026-09-29',2,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(43,43,3,'2026-09-29','2026-10-02',1,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(44,44,4,'2026-09-28','2026-10-02',2,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(45,45,5,'2026-09-27','2026-10-02',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(46,46,6,'2026-09-29','2026-09-30',2,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(47,47,7,'2026-09-28','2026-09-30',1,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(48,48,8,'2026-09-27','2026-09-30',2,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(49,49,9,'2026-09-29','2026-10-03',1,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(50,50,10,'2026-09-28','2026-10-03',2,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(51,1,11,'2026-09-27','2026-09-28',1,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(52,2,12,'2026-09-29','2026-10-01',2,'tamamlandi',5000.00,'2026-12-28 16:10:00'),(53,3,13,'2026-09-28','2026-10-01',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(54,4,14,'2026-09-27','2026-10-01',2,'tamamlandi',10000.00,'2026-12-28 16:10:00'),(55,5,15,'2026-09-29','2026-10-04',1,'tamamlandi',12500.00,'2026-12-28 16:10:00'),(56,6,16,'2026-09-28','2026-09-29',2,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(57,7,17,'2026-09-27','2026-09-29',1,'tamamlandi',8000.00,'2026-12-28 16:10:00'),(58,8,18,'2026-09-29','2026-10-02',2,'tamamlandi',12000.00,'2026-12-28 16:10:00'),(59,9,19,'2026-09-28','2026-10-02',1,'tamamlandi',16000.00,'2026-12-28 16:10:00'),(60,10,20,'2026-09-27','2026-10-02',2,'tamamlandi',20000.00,'2026-12-28 16:10:00'),(61,11,1,'2026-10-14','2026-10-15',1,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(62,12,2,'2026-10-13','2026-10-15',2,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(63,13,3,'2026-10-12','2026-10-15',1,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(64,14,4,'2026-10-14','2026-10-18',2,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(65,15,5,'2026-10-13','2026-10-18',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(66,16,6,'2026-10-12','2026-10-13',2,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(67,17,7,'2026-10-14','2026-10-16',1,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(68,18,8,'2026-10-13','2026-10-16',2,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(69,19,9,'2026-10-12','2026-10-16',1,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(70,20,10,'2026-10-14','2026-10-19',2,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(71,21,11,'2026-10-13','2026-10-14',1,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(72,22,12,'2026-10-12','2026-10-14',2,'tamamlandi',5000.00,'2026-12-28 16:10:00'),(73,23,13,'2026-10-14','2026-10-17',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(74,24,14,'2026-10-13','2026-10-17',2,'tamamlandi',10000.00,'2026-12-28 16:10:00'),(75,25,15,'2026-10-12','2026-10-17',1,'tamamlandi',12500.00,'2026-12-28 16:10:00'),(76,26,16,'2026-10-14','2026-10-15',2,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(77,27,17,'2026-10-13','2026-10-15',1,'tamamlandi',8000.00,'2026-12-28 16:10:00'),(78,28,18,'2026-10-12','2026-10-15',2,'tamamlandi',12000.00,'2026-12-28 16:10:00'),(79,29,19,'2026-10-14','2026-10-18',1,'tamamlandi',16000.00,'2026-12-28 16:10:00'),(80,30,20,'2026-10-13','2026-10-18',2,'tamamlandi',20000.00,'2026-12-28 16:10:00'),(81,31,1,'2026-10-27','2026-10-28',1,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(82,32,2,'2026-10-29','2026-10-31',2,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(83,33,3,'2026-10-28','2026-10-31',1,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(84,34,4,'2026-10-27','2026-10-31',2,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(85,35,5,'2026-10-29','2026-11-03',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(86,36,6,'2026-10-28','2026-10-29',2,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(87,37,7,'2026-10-27','2026-10-29',1,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(88,38,8,'2026-10-29','2026-11-01',2,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(89,39,9,'2026-10-28','2026-11-01',1,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(90,40,10,'2026-10-27','2026-11-01',2,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(91,41,11,'2026-10-29','2026-10-30',1,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(92,42,12,'2026-10-28','2026-10-30',2,'tamamlandi',5000.00,'2026-12-28 16:10:00'),(93,43,13,'2026-10-27','2026-10-30',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(94,44,14,'2026-10-29','2026-11-02',2,'tamamlandi',10000.00,'2026-12-28 16:10:00'),(95,45,15,'2026-10-28','2026-11-02',1,'tamamlandi',12500.00,'2026-12-28 16:10:00'),(96,46,16,'2026-10-27','2026-10-28',2,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(97,47,17,'2026-10-29','2026-10-31',1,'tamamlandi',8000.00,'2026-12-28 16:10:00'),(98,48,18,'2026-10-28','2026-10-31',2,'tamamlandi',12000.00,'2026-12-28 16:10:00'),(99,49,19,'2026-10-27','2026-10-31',1,'tamamlandi',16000.00,'2026-12-28 16:10:00'),(100,50,20,'2026-10-29','2026-11-03',2,'tamamlandi',20000.00,'2026-12-28 16:10:00'),(101,1,1,'2026-11-12','2026-11-13',1,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(102,2,2,'2026-11-11','2026-11-13',2,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(103,3,3,'2026-11-13','2026-11-16',1,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(104,4,4,'2026-11-12','2026-11-16',2,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(105,5,5,'2026-11-11','2026-11-16',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(106,6,6,'2026-11-13','2026-11-14',2,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(107,7,7,'2026-11-12','2026-11-14',1,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(108,8,8,'2026-11-11','2026-11-14',2,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(109,9,9,'2026-11-13','2026-11-17',1,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(110,10,10,'2026-11-12','2026-11-17',2,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(111,11,11,'2026-11-11','2026-11-12',1,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(112,12,12,'2026-11-13','2026-11-15',2,'tamamlandi',5000.00,'2026-12-28 16:10:00'),(113,13,13,'2026-11-12','2026-11-15',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(114,14,14,'2026-11-11','2026-11-15',2,'tamamlandi',10000.00,'2026-12-28 16:10:00'),(115,15,15,'2026-11-13','2026-11-18',1,'tamamlandi',12500.00,'2026-12-28 16:10:00'),(116,16,16,'2026-11-12','2026-11-13',2,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(117,17,17,'2026-11-11','2026-11-13',1,'tamamlandi',8000.00,'2026-12-28 16:10:00'),(118,18,18,'2026-11-13','2026-11-16',2,'tamamlandi',12000.00,'2026-12-28 16:10:00'),(119,19,19,'2026-11-12','2026-11-16',1,'tamamlandi',16000.00,'2026-12-28 16:10:00'),(120,20,20,'2026-11-11','2026-11-16',2,'tamamlandi',20000.00,'2026-12-28 16:10:00'),(121,21,1,'2026-11-28','2026-11-29',1,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(122,22,2,'2026-11-27','2026-11-29',2,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(123,23,3,'2026-11-26','2026-11-29',1,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(124,24,4,'2026-11-28','2026-12-02',2,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(125,25,5,'2026-11-27','2026-12-02',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(126,26,6,'2026-11-26','2026-11-27',2,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(127,27,7,'2026-11-28','2026-11-30',1,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(128,28,8,'2026-11-27','2026-11-30',2,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(129,29,9,'2026-11-26','2026-11-30',1,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(130,30,10,'2026-11-28','2026-12-03',2,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(131,31,11,'2026-11-27','2026-11-28',1,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(132,32,12,'2026-11-26','2026-11-28',2,'tamamlandi',5000.00,'2026-12-28 16:10:00'),(133,33,13,'2026-11-28','2026-12-01',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(134,34,14,'2026-11-27','2026-12-01',2,'tamamlandi',10000.00,'2026-12-28 16:10:00'),(135,35,15,'2026-11-26','2026-12-01',1,'tamamlandi',12500.00,'2026-12-28 16:10:00'),(136,36,16,'2026-11-28','2026-11-29',2,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(137,37,17,'2026-11-27','2026-11-29',1,'tamamlandi',8000.00,'2026-12-28 16:10:00'),(138,38,18,'2026-11-26','2026-11-29',2,'tamamlandi',12000.00,'2026-12-28 16:10:00'),(139,39,19,'2026-11-28','2026-12-02',1,'tamamlandi',16000.00,'2026-12-28 16:10:00'),(140,40,20,'2026-11-27','2026-12-02',2,'tamamlandi',20000.00,'2026-12-28 16:10:00'),(141,41,1,'2026-12-11','2026-12-12',1,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(142,42,2,'2026-12-13','2026-12-15',2,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(143,43,3,'2026-12-12','2026-12-15',1,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(144,44,4,'2026-12-11','2026-12-15',2,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(145,45,5,'2026-12-13','2026-12-18',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(146,46,6,'2026-12-12','2026-12-13',2,'tamamlandi',1500.00,'2026-12-28 16:10:00'),(147,47,7,'2026-12-11','2026-12-13',1,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(148,48,8,'2026-12-13','2026-12-16',2,'tamamlandi',4500.00,'2026-12-28 16:10:00'),(149,49,9,'2026-12-12','2026-12-16',1,'tamamlandi',6000.00,'2026-12-28 16:10:00'),(150,50,10,'2026-12-11','2026-12-16',2,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(151,1,11,'2026-12-13','2026-12-14',1,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(152,2,12,'2026-12-12','2026-12-14',2,'tamamlandi',5000.00,'2026-12-28 16:10:00'),(153,3,13,'2026-12-11','2026-12-14',1,'tamamlandi',7500.00,'2026-12-28 16:10:00'),(154,4,14,'2026-12-13','2026-12-17',2,'tamamlandi',10000.00,'2026-12-28 16:10:00'),(155,5,15,'2026-12-12','2026-12-17',1,'tamamlandi',12500.00,'2026-12-28 16:10:00'),(156,6,16,'2026-12-11','2026-12-12',2,'tamamlandi',2500.00,'2026-12-28 16:10:00'),(157,7,17,'2026-12-13','2026-12-15',1,'tamamlandi',8000.00,'2026-12-28 16:10:00'),(158,8,18,'2026-12-12','2026-12-15',2,'tamamlandi',12000.00,'2026-12-28 16:10:00'),(159,9,19,'2026-12-11','2026-12-15',1,'tamamlandi',16000.00,'2026-12-28 16:10:00'),(160,10,20,'2026-12-13','2026-12-18',2,'tamamlandi',20000.00,'2026-12-28 16:10:00'),(161,11,1,'2026-12-27','2026-12-29',1,'onayli',3500.00,'2026-12-28 16:10:00'),(162,12,2,'2026-12-26','2026-12-28',2,'tamamlandi',3000.00,'2026-12-28 16:10:00'),(163,13,3,'2026-12-28','2026-12-30',1,'onayli',4000.00,'2026-12-28 16:10:00'),(164,14,4,'2026-12-27','2026-12-29',2,'onayli',3500.00,'2026-12-28 16:10:00'),(165,15,5,'2026-12-26','2026-12-28',1,'onayli',3000.00,'2026-12-28 16:10:00'),(166,16,6,'2026-12-28','2026-12-30',2,'onayli',4000.00,'2026-12-28 16:10:00'),(167,17,7,'2026-12-27','2026-12-29',1,'onayli',3500.00,'2026-12-28 16:10:00'),(168,18,8,'2026-12-26','2026-12-28',2,'onayli',3000.00,'2026-12-28 16:10:00'),(169,19,9,'2026-12-28','2026-12-30',1,'onayli',4000.00,'2026-12-28 16:10:00'),(170,20,10,'2026-12-27','2026-12-29',2,'onayli',3500.00,'2026-12-28 16:10:00'),(171,21,11,'2026-12-26','2026-12-28',1,'onayli',5000.00,'2026-12-28 16:10:00'),(172,22,12,'2026-12-28','2026-12-30',2,'onayli',6400.00,'2026-12-28 16:10:00'),(173,23,13,'2026-12-27','2026-12-29',1,'onayli',5700.00,'2026-12-28 16:10:00'),(174,24,14,'2026-12-26','2026-12-28',2,'onayli',5000.00,'2026-12-28 16:10:00'),(175,25,15,'2026-12-28','2026-12-30',1,'onayli',6400.00,'2026-12-28 16:10:00'),(176,26,16,'2026-12-27','2026-12-29',2,'onayli',5700.00,'2026-12-28 16:10:00'),(177,27,17,'2026-12-26','2026-12-28',1,'onayli',8000.00,'2026-12-28 16:10:00'),(178,28,18,'2026-12-28','2026-12-30',2,'onayli',10000.00,'2026-12-28 16:10:00'),(179,29,19,'2026-12-27','2026-12-29',1,'onayli',9000.00,'2026-12-28 16:10:00'),(180,30,20,'2026-12-26','2026-12-28',2,'onayli',8000.00,'2026-12-28 16:10:00'),(181,31,1,'2027-01-12','2027-01-13',1,'onayli',1500.00,'2026-12-28 16:10:00'),(182,32,2,'2027-01-11','2027-01-13',2,'onayli',3000.00,'2026-12-28 16:10:00'),(183,33,3,'2027-01-10','2027-01-13',1,'onayli',4500.00,'2026-12-28 16:10:00'),(184,34,4,'2027-01-12','2027-01-16',2,'onayli',6000.00,'2026-12-28 16:10:00'),(185,35,5,'2027-01-11','2027-01-16',1,'onayli',7500.00,'2026-12-28 16:10:00'),(186,36,6,'2027-01-10','2027-01-11',2,'onayli',1500.00,'2026-12-28 16:10:00'),(187,37,7,'2027-01-12','2027-01-14',1,'onayli',3000.00,'2026-12-28 16:10:00'),(188,38,8,'2027-01-11','2027-01-14',2,'onayli',4500.00,'2026-12-28 16:10:00'),(189,39,9,'2027-01-10','2027-01-14',1,'onayli',6000.00,'2026-12-28 16:10:00'),(190,40,10,'2027-01-12','2027-01-17',2,'onayli',7500.00,'2026-12-28 16:10:00'),(191,41,11,'2027-01-11','2027-01-12',1,'onayli',2500.00,'2026-12-28 16:10:00'),(192,42,12,'2027-01-10','2027-01-12',2,'onayli',5000.00,'2026-12-28 16:10:00'),(193,43,13,'2027-01-12','2027-01-15',1,'onayli',7500.00,'2026-12-28 16:10:00'),(194,44,14,'2027-01-11','2027-01-15',2,'onayli',10000.00,'2026-12-28 16:10:00'),(195,45,15,'2027-01-10','2027-01-15',1,'onayli',12500.00,'2026-12-28 16:10:00'),(196,46,16,'2027-01-12','2027-01-13',2,'onayli',2500.00,'2026-12-28 16:10:00'),(197,47,17,'2027-01-11','2027-01-13',1,'onayli',8000.00,'2026-12-28 16:10:00'),(198,48,18,'2027-01-10','2027-01-13',2,'onayli',12000.00,'2026-12-28 16:10:00'),(199,49,19,'2027-01-12','2027-01-16',1,'onayli',16000.00,'2026-12-28 16:10:00'),(200,50,20,'2027-01-11','2027-01-16',2,'onayli',20000.00,'2026-12-28 16:10:00'),(256,64,1,'2027-05-10','2027-05-13',2,'beklemede',4500.00,'2026-12-28 16:50:18');
/*!40000 ALTER TABLE `rezervasyon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sezonfiyati`
--

DROP TABLE IF EXISTS `sezonfiyati`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sezonfiyati` (
  `id` int NOT NULL AUTO_INCREMENT,
  `oda_tipi_id` int NOT NULL,
  `baslangic` date NOT NULL,
  `bitis` date NOT NULL,
  `fiyat` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `oda_tipi_id` (`oda_tipi_id`),
  CONSTRAINT `sezonfiyati_ibfk_1` FOREIGN KEY (`oda_tipi_id`) REFERENCES `odatipi` (`id`),
  CONSTRAINT `sezonfiyati_chk_1` CHECK ((`bitis` >= `baslangic`))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sezonfiyati`
--

LOCK TABLES `sezonfiyati` WRITE;
/*!40000 ALTER TABLE `sezonfiyati` DISABLE KEYS */;
INSERT INTO `sezonfiyati` VALUES (1,1,'2026-06-01','2026-09-15',2200.00),(2,2,'2026-06-01','2026-09-15',3500.00),(3,3,'2026-06-01','2026-09-15',5500.00),(4,1,'2026-12-28','2027-01-03',2000.00),(5,2,'2026-12-28','2027-01-03',3200.00),(6,3,'2026-12-28','2027-01-03',5000.00);
/*!40000 ALTER TABLE `sezonfiyati` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temizlikkaydi`
--

DROP TABLE IF EXISTS `temizlikkaydi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temizlikkaydi` (
  `id` int NOT NULL AUTO_INCREMENT,
  `oda_id` int NOT NULL,
  `personel_id` int NOT NULL,
  `tarih` datetime DEFAULT CURRENT_TIMESTAMP,
  `durum` enum('basladi','tamamlandi') COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `oda_id` (`oda_id`),
  KEY `personel_id` (`personel_id`),
  CONSTRAINT `temizlikkaydi_ibfk_1` FOREIGN KEY (`oda_id`) REFERENCES `oda` (`id`),
  CONSTRAINT `temizlikkaydi_ibfk_2` FOREIGN KEY (`personel_id`) REFERENCES `personel` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temizlikkaydi`
--

LOCK TABLES `temizlikkaydi` WRITE;
/*!40000 ALTER TABLE `temizlikkaydi` DISABLE KEYS */;
INSERT INTO `temizlikkaydi` VALUES (1,2,1,'2026-12-28 17:09:59','tamamlandi');
/*!40000 ALTER TABLE `temizlikkaydi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_bugun_giris_cikis`
--

DROP TABLE IF EXISTS `vw_bugun_giris_cikis`;
/*!50001 DROP VIEW IF EXISTS `vw_bugun_giris_cikis`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_bugun_giris_cikis` AS SELECT 
 1 AS `islem`,
 1 AS `rezervasyon_id`,
 1 AS `konaklama_id`,
 1 AS `ad`,
 1 AS `soyad`,
 1 AS `oda_no`,
 1 AS `durum`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_oda_durum`
--

DROP TABLE IF EXISTS `vw_oda_durum`;
/*!50001 DROP VIEW IF EXISTS `vw_oda_durum`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_oda_durum` AS SELECT 
 1 AS `id`,
 1 AS `oda_no`,
 1 AS `kat`,
 1 AS `tip`,
 1 AS `durum`,
 1 AS `son_temizlik`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_bugun_giris_cikis`
--

/*!50001 DROP VIEW IF EXISTS `vw_bugun_giris_cikis`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_bugun_giris_cikis` AS select if((`r`.`giris` = curdate()),'giris','cikis') AS `islem`,`r`.`id` AS `rezervasyon_id`,`k`.`id` AS `konaklama_id`,`m`.`ad` AS `ad`,`m`.`soyad` AS `soyad`,`o`.`oda_no` AS `oda_no`,`r`.`durum` AS `durum` from (((`rezervasyon` `r` join `misafir` `m` on((`m`.`id` = `r`.`misafir_id`))) join `oda` `o` on((`o`.`id` = `r`.`oda_id`))) left join `konaklama` `k` on((`k`.`rezervasyon_id` = `r`.`id`))) where (((`r`.`giris` = curdate()) or (`r`.`cikis` = curdate())) and (`r`.`durum` <> 'iptal')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_oda_durum`
--

/*!50001 DROP VIEW IF EXISTS `vw_oda_durum`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_oda_durum` AS select `o`.`id` AS `id`,`o`.`oda_no` AS `oda_no`,`o`.`kat` AS `kat`,`t`.`ad` AS `tip`,`o`.`durum` AS `durum`,max(`tk`.`tarih`) AS `son_temizlik` from ((`oda` `o` join `odatipi` `t` on((`t`.`id` = `o`.`oda_tipi_id`))) left join `temizlikkaydi` `tk` on(((`tk`.`oda_id` = `o`.`id`) and (`tk`.`durum` = 'tamamlandi')))) group by `o`.`id`,`o`.`oda_no`,`o`.`kat`,`t`.`ad`,`o`.`durum` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-28 20:17:20
