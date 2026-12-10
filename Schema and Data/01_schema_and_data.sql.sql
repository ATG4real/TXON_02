-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce_db
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `city` varchar(50) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `signup_date` date DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Amara','Bello','amara.bello1@example.com','Lagos','Nigeria','2023-10-19'),(2,'Tunde','Boateng','tunde.boateng2@example.com','Lagos','Nigeria','2024-06-12'),(3,'Chioma','Bello','chioma.bello3@example.com','Accra','Ghana','2024-03-06'),(4,'Kofi','Adeyemi','kofi.adeyemi4@example.com','Accra','Ghana','2023-06-17'),(5,'Aisha','Okafor','aisha.okafor5@example.com','Lagos','Nigeria','2023-09-28'),(6,'Emeka','Yusuf','emeka.yusuf6@example.com','Accra','Ghana','2024-03-14'),(7,'Zainab','Abubakar','zainab.abubakar7@example.com','Kumasi','Ghana','2024-05-25'),(8,'Kwame','Chukwu','kwame.chukwu8@example.com','Ibadan','Nigeria','2024-01-16'),(9,'Ngozi','Afolabi','ngozi.afolabi9@example.com','Abuja','Nigeria','2023-06-04'),(10,'Seun','Nwosu','seun.nwosu10@example.com','Accra','Ghana','2023-11-22'),(11,'Fatima','Eze','fatima.eze11@example.com','Lagos','Nigeria','2024-06-25'),(12,'Yaw','Danjuma','yaw.danjuma12@example.com','Lagos','Nigeria','2023-12-12'),(13,'Bola','Bello','bola.bello13@example.com','Abuja','Nigeria','2023-11-24'),(14,'Ife','Addo','ife.addo14@example.com','Abuja','Nigeria','2023-06-23'),(15,'Musa','Kamau','musa.kamau15@example.com','Port Harcourt','Nigeria','2023-12-11'),(16,'Efua','Adeyemi','efua.adeyemi16@example.com','Accra','Ghana','2024-04-17'),(17,'Segun','Addo','segun.addo17@example.com','Mombasa','Kenya','2023-12-03'),(18,'Lola','Afolabi','lola.afolabi18@example.com','Lagos','Nigeria','2023-07-06'),(19,'Ade','Mensah','ade.mensah19@example.com','Accra','Ghana','2024-06-30'),(20,'Nana','Balogun','nana.balogun20@example.com','Houston','United States','2023-09-28'),(21,'Kemi','Bello','kemi.bello21@example.com','Abuja','Nigeria','2024-01-19'),(22,'Ibrahim','Asante','ibrahim.asante22@example.com','Lagos','Nigeria','2023-11-29'),(23,'Funke','Abubakar','funke.abubakar23@example.com','Accra','Ghana','2024-05-25'),(24,'Joy','Adeyemi','joy.adeyemi24@example.com','Accra','Ghana','2023-08-27'),(25,'Daniel','Chukwu','daniel.chukwu25@example.com','Kumasi','Ghana','2023-08-23'),(26,'Grace','Kamau','grace.kamau26@example.com','Abuja','Nigeria','2024-04-23'),(27,'Samuel','Chukwu','samuel.chukwu27@example.com','Lagos','Nigeria','2023-11-14'),(28,'Esther','Mensah','esther.mensah28@example.com','Lagos','Nigeria','2023-06-17'),(29,'David','Danjuma','david.danjuma29@example.com','Ibadan','Nigeria','2023-07-04'),(30,'Ruth','Abubakar','ruth.abubakar30@example.com','London','United Kingdom','2024-03-17'),(31,'Peter','Danjuma','peter.danjuma31@example.com','Lagos','Nigeria','2024-02-11'),(32,'Mary','Ogunleye','mary.ogunleye32@example.com','Mombasa','Kenya','2024-04-25'),(33,'John','Kamau','john.kamau33@example.com','Lagos','Nigeria','2023-08-11'),(34,'Sarah','Boateng','sarah.boateng34@example.com','Kumasi','Ghana','2024-03-02'),(35,'Michael','Eze','michael.eze35@example.com','Kumasi','Ghana','2024-01-06'),(36,'Linda','Afolabi','linda.afolabi36@example.com','Abuja','Nigeria','2023-09-21'),(37,'James','Owusu','james.owusu37@example.com','Port Harcourt','Nigeria','2023-07-17'),(38,'Susan','Mensah','susan.mensah38@example.com','Mombasa','Kenya','2023-08-18'),(39,'Paul','Nwosu','paul.nwosu39@example.com','Nairobi','Kenya','2024-01-03'),(40,'Hannah','Addo','hannah.addo40@example.com','Lagos','Nigeria','2023-12-13');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `item_id` int NOT NULL,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`item_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,19,1,7.25),(2,2,18,1,79.00),(3,2,14,3,6.50),(4,2,12,1,45.00),(5,3,16,4,18.00),(6,3,4,2,19.99),(7,3,14,4,6.50),(8,3,12,2,45.00),(9,4,20,4,4.99),(10,4,18,4,79.00),(11,4,16,3,18.00),(12,5,8,4,12.00),(13,5,3,2,9.50),(14,5,9,4,58.00),(15,6,11,2,24.99),(16,6,1,4,15.99),(17,6,16,2,18.00),(18,6,20,3,4.99),(19,7,11,1,24.99),(20,7,9,2,58.00),(21,7,19,1,7.25),(22,8,14,2,6.50),(23,8,16,4,18.00),(24,9,15,2,22.00),(25,9,1,4,15.99),(26,9,3,2,9.50),(27,9,10,3,89.00),(28,10,16,3,18.00),(29,10,18,4,79.00),(30,10,17,3,21.50),(31,11,15,3,22.00),(32,11,9,2,58.00),(33,11,10,1,89.00),(34,12,11,2,24.99),(35,12,4,2,19.99),(36,13,16,3,18.00),(37,13,9,1,58.00),(38,14,10,3,89.00),(39,14,8,2,12.00),(40,15,1,3,15.99),(41,15,18,1,79.00),(42,15,5,1,649.00),(43,16,5,1,649.00),(44,16,16,3,18.00),(45,16,4,4,19.99),(46,17,15,3,22.00),(47,17,11,4,24.99),(48,17,6,1,129.00),(49,17,2,1,59.90),(50,18,16,2,18.00),(51,18,3,3,9.50),(52,18,2,1,59.90),(53,18,5,2,649.00),(54,19,18,4,79.00),(55,20,17,4,21.50),(56,20,13,4,69.99),(57,21,19,1,7.25),(58,21,14,1,6.50),(59,21,10,2,89.00),(60,22,9,2,58.00),(61,22,3,2,9.50),(62,23,18,2,79.00),(63,23,3,1,9.50),(64,24,15,2,22.00),(65,24,16,3,18.00),(66,24,10,3,89.00),(67,24,2,4,59.90),(68,25,8,3,12.00),(69,26,14,2,6.50),(70,26,4,2,19.99),(71,27,5,2,649.00),(72,27,3,3,9.50),(73,27,2,3,59.90),(74,28,4,3,19.99),(75,28,15,4,22.00),(76,28,10,4,89.00),(77,28,13,1,69.99),(78,29,14,3,6.50),(79,30,1,1,15.99),(80,30,3,3,9.50),(81,30,8,1,12.00),(82,31,16,4,18.00),(83,31,17,3,21.50),(84,32,19,4,7.25),(85,32,14,1,6.50),(86,33,12,1,45.00),(87,33,14,2,6.50),(88,33,11,3,24.99),(89,33,18,4,79.00),(90,34,10,4,89.00),(91,34,13,1,69.99),(92,34,18,3,79.00),(93,34,2,3,59.90),(94,35,4,1,19.99),(95,35,13,4,69.99),(96,35,17,4,21.50),(97,36,7,3,74.50),(98,37,15,2,22.00),(99,37,2,3,59.90),(100,37,7,4,74.50),(101,37,9,4,58.00),(102,38,1,2,15.99),(103,39,10,1,89.00),(104,39,18,4,79.00),(105,40,8,1,12.00),(106,41,4,3,19.99),(107,41,5,4,649.00),(108,41,16,4,18.00),(109,41,10,4,89.00),(110,42,15,2,22.00),(111,42,18,4,79.00),(112,43,20,2,4.99),(113,43,17,1,21.50),(114,44,14,3,6.50),(115,44,11,1,24.99),(116,44,17,3,21.50),(117,45,19,2,7.25),(118,45,20,4,4.99),(119,45,16,4,18.00),(120,46,11,4,24.99),(121,46,18,4,79.00),(122,46,19,3,7.25),(123,47,8,4,12.00),(124,47,19,2,7.25),(125,48,2,4,59.90),(126,48,11,2,24.99),(127,48,16,4,18.00),(128,48,13,1,69.99),(129,49,17,3,21.50),(130,49,19,1,7.25),(131,50,4,2,19.99),(132,50,17,4,21.50),(133,50,15,2,22.00),(134,50,1,1,15.99),(135,51,9,3,58.00),(136,51,11,4,24.99),(137,51,13,3,69.99),(138,51,3,4,9.50),(139,52,20,1,4.99),(140,53,10,1,89.00),(141,53,8,4,12.00),(142,54,4,4,19.99),(143,55,10,1,89.00),(144,55,1,3,15.99),(145,56,10,3,89.00),(146,57,14,4,6.50),(147,57,5,2,649.00),(148,57,8,2,12.00),(149,58,3,2,9.50),(150,58,13,4,69.99),(151,59,8,3,12.00),(152,59,15,4,22.00),(153,60,1,2,15.99),(154,60,15,1,22.00),(155,60,10,4,89.00),(156,61,19,3,7.25),(157,61,10,4,89.00),(158,61,14,3,6.50),(159,62,13,1,69.99),(160,62,16,2,18.00),(161,63,19,1,7.25),(162,63,12,4,45.00),(163,63,10,3,89.00),(164,63,18,1,79.00),(165,64,20,4,4.99),(166,65,8,2,12.00),(167,65,12,3,45.00),(168,65,20,2,4.99),(169,66,2,3,59.90),(170,67,2,1,59.90),(171,67,19,3,7.25),(172,67,12,3,45.00),(173,67,5,4,649.00),(174,68,7,3,74.50),(175,68,5,3,649.00),(176,69,9,3,58.00),(177,69,16,3,18.00),(178,70,15,1,22.00),(179,71,8,3,12.00),(180,71,13,1,69.99),(181,72,1,4,15.99),(182,72,9,3,58.00),(183,72,18,3,79.00),(184,72,4,4,19.99),(185,73,4,1,19.99),(186,73,8,3,12.00),(187,73,16,2,18.00),(188,74,15,3,22.00),(189,75,4,3,19.99),(190,75,5,4,649.00),(191,75,2,1,59.90),(192,75,18,1,79.00),(193,76,18,4,79.00),(194,76,5,4,649.00),(195,77,18,4,79.00),(196,77,14,1,6.50),(197,77,5,4,649.00),(198,78,9,4,58.00),(199,78,2,4,59.90),(200,78,12,2,45.00),(201,78,7,3,74.50),(202,79,12,3,45.00),(203,80,13,3,69.99),(204,81,4,1,19.99),(205,81,15,2,22.00),(206,82,2,3,59.90),(207,83,5,2,649.00),(208,83,19,1,7.25),(209,84,19,2,7.25),(210,84,7,3,74.50),(211,85,20,3,4.99),(212,85,1,2,15.99),(213,86,18,2,79.00),(214,86,9,1,58.00),(215,87,5,1,649.00),(216,88,8,1,12.00),(217,88,19,2,7.25),(218,88,11,3,24.99),(219,89,5,4,649.00),(220,90,3,4,9.50),(221,91,12,2,45.00),(222,91,17,1,21.50),(223,91,4,3,19.99),(224,91,15,4,22.00),(225,92,2,4,59.90),(226,93,14,1,6.50),(227,93,4,1,19.99),(228,93,16,3,18.00),(229,93,15,2,22.00),(230,94,5,3,649.00),(231,95,13,4,69.99),(232,95,17,4,21.50),(233,95,10,1,89.00),(234,96,18,2,79.00),(235,97,15,4,22.00),(236,97,8,4,12.00),(237,97,14,4,6.50),(238,97,11,1,24.99),(239,98,14,3,6.50),(240,98,11,2,24.99),(241,98,9,4,58.00),(242,99,3,1,9.50),(243,100,14,1,6.50),(244,101,5,3,649.00),(245,101,18,1,79.00),(246,101,2,4,59.90),(247,102,14,3,6.50),(248,102,2,3,59.90),(249,102,10,1,89.00),(250,103,5,2,649.00),(251,103,16,1,18.00),(252,104,18,3,79.00),(253,104,12,2,45.00),(254,104,4,4,19.99),(255,105,20,3,4.99),(256,106,6,3,129.00),(257,107,11,2,24.99),(258,107,12,2,45.00),(259,107,1,4,15.99),(260,108,5,1,649.00),(261,109,17,2,21.50),(262,110,14,3,6.50),(263,110,15,3,22.00),(264,110,11,3,24.99),(265,110,6,1,129.00),(266,111,5,2,649.00),(267,112,3,3,9.50),(268,113,14,3,6.50),(269,113,16,2,18.00),(270,113,15,1,22.00),(271,113,20,3,4.99),(272,114,4,3,19.99),(273,114,10,1,89.00),(274,114,16,2,18.00),(275,114,17,4,21.50),(276,115,1,2,15.99),(277,116,7,3,74.50),(278,116,5,3,649.00),(279,116,9,1,58.00),(280,117,16,4,18.00),(281,118,5,2,649.00),(282,118,13,3,69.99),(283,119,13,1,69.99),(284,120,1,4,15.99),(285,120,15,4,22.00),(286,120,3,4,9.50),(287,120,11,3,24.99),(288,121,13,1,69.99),(289,122,6,1,129.00),(290,122,15,4,22.00),(291,122,12,1,45.00),(292,123,14,4,6.50),(293,123,19,1,7.25),(294,124,10,2,89.00),(295,124,11,1,24.99),(296,124,8,1,12.00),(297,124,19,2,7.25),(298,125,12,1,45.00),(299,125,5,2,649.00),(300,125,8,3,12.00),(301,126,6,1,129.00),(302,126,5,2,649.00),(303,127,15,3,22.00),(304,127,19,2,7.25),(305,127,20,4,4.99),(306,127,11,1,24.99),(307,128,15,3,22.00),(308,128,10,1,89.00),(309,128,9,3,58.00),(310,128,2,4,59.90),(311,129,2,1,59.90),(312,129,20,1,4.99),(313,129,12,4,45.00),(314,129,10,4,89.00),(315,130,15,2,22.00),(316,131,20,2,4.99),(317,131,16,1,18.00),(318,131,17,4,21.50),(319,132,11,1,24.99),(320,133,2,4,59.90),(321,133,8,4,12.00),(322,134,12,3,45.00),(323,134,20,4,4.99),(324,135,11,3,24.99),(325,135,2,1,59.90),(326,135,20,4,4.99),(327,135,3,3,9.50),(328,136,20,1,4.99),(329,136,5,2,649.00),(330,136,11,3,24.99),(331,137,13,3,69.99),(332,137,5,4,649.00),(333,137,3,3,9.50),(334,138,17,4,21.50),(335,138,3,3,9.50),(336,139,12,3,45.00),(337,140,7,4,74.50),(338,140,11,2,24.99),(339,141,5,1,649.00),(340,141,20,3,4.99),(341,142,17,1,21.50),(342,143,20,2,4.99),(343,143,5,2,649.00),(344,143,13,2,69.99),(345,144,15,4,22.00),(346,144,2,3,59.90),(347,145,15,4,22.00),(348,145,10,2,89.00),(349,146,10,2,89.00),(350,146,16,3,18.00),(351,147,15,4,22.00),(352,147,10,2,89.00),(353,147,13,2,69.99),(354,147,17,2,21.50),(355,148,2,1,59.90),(356,148,16,1,18.00),(357,148,12,3,45.00),(358,149,6,3,129.00),(359,150,17,2,21.50),(360,150,5,4,649.00),(361,150,14,3,6.50),(362,150,3,1,9.50),(363,151,2,2,59.90),(364,151,13,4,69.99),(365,151,17,1,21.50),(366,151,12,3,45.00),(367,152,1,1,15.99),(368,152,11,3,24.99),(369,153,5,3,649.00),(370,153,2,4,59.90),(371,154,16,1,18.00),(372,154,15,1,22.00),(373,155,9,2,58.00),(374,156,18,4,79.00),(375,156,17,1,21.50),(376,157,8,1,12.00),(377,157,10,2,89.00),(378,157,4,4,19.99),(379,158,3,2,9.50),(380,158,4,2,19.99),(381,158,16,3,18.00),(382,158,1,4,15.99),(383,159,20,3,4.99),(384,160,19,2,7.25),(385,160,14,1,6.50);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `order_date` date NOT NULL,
  `status` varchar(20) NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,22,'2024-01-03','Cancelled'),(2,13,'2024-01-05','Delivered'),(3,4,'2024-01-14','Cancelled'),(4,13,'2024-01-22','Delivered'),(5,28,'2024-01-23','Delivered'),(6,13,'2024-01-26','Delivered'),(7,17,'2024-01-26','Delivered'),(8,13,'2024-01-28','Delivered'),(9,8,'2024-02-01','Shipped'),(10,14,'2024-02-01','Delivered'),(11,24,'2024-02-08','Delivered'),(12,8,'2024-02-17','Delivered'),(13,28,'2024-02-17','Delivered'),(14,29,'2024-02-20','Delivered'),(15,29,'2024-02-24','Shipped'),(16,24,'2024-02-25','Delivered'),(17,27,'2024-02-25','Delivered'),(18,22,'2024-03-04','Delivered'),(19,22,'2024-03-09','Delivered'),(20,3,'2024-03-15','Delivered'),(21,31,'2024-03-19','Delivered'),(22,24,'2024-03-24','Pending'),(23,28,'2024-03-25','Shipped'),(24,3,'2024-03-26','Shipped'),(25,14,'2024-03-27','Delivered'),(26,13,'2024-04-01','Delivered'),(27,8,'2024-04-03','Delivered'),(28,30,'2024-04-06','Cancelled'),(29,22,'2024-04-09','Delivered'),(30,25,'2024-04-10','Delivered'),(31,9,'2024-04-17','Delivered'),(32,10,'2024-04-17','Delivered'),(33,13,'2024-04-18','Cancelled'),(34,8,'2024-04-26','Delivered'),(35,28,'2024-04-26','Delivered'),(36,30,'2024-04-27','Delivered'),(37,31,'2024-04-27','Delivered'),(38,10,'2024-04-30','Delivered'),(39,22,'2024-05-02','Delivered'),(40,28,'2024-05-04','Delivered'),(41,32,'2024-05-04','Delivered'),(42,17,'2024-05-08','Cancelled'),(43,14,'2024-05-11','Shipped'),(44,10,'2024-05-15','Delivered'),(45,21,'2024-05-15','Delivered'),(46,30,'2024-05-18','Delivered'),(47,9,'2024-05-19','Delivered'),(48,32,'2024-05-20','Delivered'),(49,31,'2024-05-23','Shipped'),(50,32,'2024-05-24','Delivered'),(51,31,'2024-05-25','Delivered'),(52,27,'2024-05-26','Delivered'),(53,21,'2024-05-28','Delivered'),(54,22,'2024-06-02','Delivered'),(55,10,'2024-06-07','Delivered'),(56,3,'2024-06-09','Delivered'),(57,13,'2024-06-09','Delivered'),(58,30,'2024-06-09','Delivered'),(59,32,'2024-06-09','Delivered'),(60,20,'2024-06-11','Pending'),(61,31,'2024-06-11','Shipped'),(62,1,'2024-06-21','Delivered'),(63,3,'2024-06-23','Delivered'),(64,16,'2024-06-23','Delivered'),(65,5,'2024-06-27','Cancelled'),(66,1,'2024-06-29','Delivered'),(67,32,'2024-07-01','Cancelled'),(68,3,'2024-07-04','Delivered'),(69,3,'2024-07-05','Delivered'),(70,3,'2024-07-05','Delivered'),(71,19,'2024-07-07','Delivered'),(72,19,'2024-07-14','Pending'),(73,31,'2024-07-17','Delivered'),(74,30,'2024-07-22','Delivered'),(75,16,'2024-07-23','Delivered'),(76,22,'2024-07-23','Delivered'),(77,7,'2024-07-27','Delivered'),(78,14,'2024-07-27','Delivered'),(79,10,'2024-07-29','Shipped'),(80,21,'2024-07-29','Delivered'),(81,26,'2024-07-29','Delivered'),(82,12,'2024-08-02','Delivered'),(83,5,'2024-08-03','Delivered'),(84,16,'2024-08-04','Shipped'),(85,30,'2024-08-06','Delivered'),(86,11,'2024-08-08','Delivered'),(87,3,'2024-08-13','Delivered'),(88,26,'2024-08-17','Delivered'),(89,10,'2024-08-20','Delivered'),(90,3,'2024-08-22','Delivered'),(91,26,'2024-08-22','Delivered'),(92,28,'2024-08-23','Delivered'),(93,7,'2024-08-28','Shipped'),(94,8,'2024-08-28','Delivered'),(95,5,'2024-08-31','Cancelled'),(96,16,'2024-09-03','Delivered'),(97,26,'2024-09-03','Delivered'),(98,32,'2024-09-08','Shipped'),(99,2,'2024-09-09','Delivered'),(100,31,'2024-09-13','Delivered'),(101,7,'2024-09-15','Delivered'),(102,7,'2024-09-16','Delivered'),(103,7,'2024-09-20','Delivered'),(104,32,'2024-09-20','Delivered'),(105,13,'2024-09-21','Delivered'),(106,30,'2024-09-22','Delivered'),(107,13,'2024-09-23','Cancelled'),(108,21,'2024-09-25','Delivered'),(109,3,'2024-09-30','Delivered'),(110,21,'2024-10-02','Cancelled'),(111,26,'2024-10-03','Pending'),(112,11,'2024-10-05','Delivered'),(113,13,'2024-10-05','Delivered'),(114,7,'2024-10-07','Cancelled'),(115,10,'2024-10-07','Shipped'),(116,2,'2024-10-10','Delivered'),(117,22,'2024-10-10','Delivered'),(118,2,'2024-10-11','Delivered'),(119,3,'2024-10-11','Delivered'),(120,3,'2024-10-12','Delivered'),(121,12,'2024-10-15','Delivered'),(122,22,'2024-10-15','Cancelled'),(123,22,'2024-10-16','Delivered'),(124,26,'2024-10-16','Delivered'),(125,1,'2024-10-21','Delivered'),(126,28,'2024-10-25','Delivered'),(127,13,'2024-10-26','Cancelled'),(128,7,'2024-10-27','Pending'),(129,30,'2024-10-29','Shipped'),(130,30,'2024-10-31','Cancelled'),(131,8,'2024-11-01','Cancelled'),(132,21,'2024-11-02','Pending'),(133,7,'2024-11-03','Shipped'),(134,24,'2024-11-04','Cancelled'),(135,3,'2024-11-09','Shipped'),(136,19,'2024-11-12','Cancelled'),(137,13,'2024-11-13','Delivered'),(138,30,'2024-11-14','Delivered'),(139,11,'2024-11-15','Cancelled'),(140,32,'2024-11-18','Delivered'),(141,31,'2024-11-21','Delivered'),(142,26,'2024-11-24','Delivered'),(143,32,'2024-11-25','Delivered'),(144,26,'2024-11-26','Delivered'),(145,31,'2024-11-28','Delivered'),(146,30,'2024-11-30','Delivered'),(147,21,'2024-12-01','Delivered'),(148,9,'2024-12-05','Delivered'),(149,28,'2024-12-07','Delivered'),(150,10,'2024-12-09','Delivered'),(151,13,'2024-12-11','Delivered'),(152,17,'2024-12-13','Pending'),(153,30,'2024-12-15','Delivered'),(154,7,'2024-12-16','Pending'),(155,21,'2024-12-18','Delivered'),(156,21,'2024-12-19','Delivered'),(157,10,'2024-12-22','Delivered'),(158,30,'2024-12-25','Delivered'),(159,1,'2024-12-28','Delivered'),(160,19,'2024-12-31','Cancelled');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Wireless Mouse','Electronics',15.99),(2,'Bluetooth Headphones','Electronics',59.90),(3,'Smartphone Case','Electronics',9.50),(4,'USB-C Charger','Electronics',19.99),(5,'Laptop 14-inch','Electronics',649.00),(6,'Smart Watch','Electronics',129.00),(7,'Running Shoes','Fashion',74.50),(8,'Cotton T-Shirt','Fashion',12.00),(9,'Denim Jacket','Fashion',58.00),(10,'Leather Handbag','Fashion',89.00),(11,'Sunglasses','Fashion',24.99),(12,'Blender','Home & Kitchen',45.00),(13,'Non-stick Pan Set','Home & Kitchen',69.99),(14,'Coffee Mug','Home & Kitchen',6.50),(15,'Desk Lamp','Home & Kitchen',22.00),(16,'Yoga Mat','Sports',18.00),(17,'Football','Sports',21.50),(18,'Dumbbell Set','Sports',79.00),(19,'Notebook Pack','Stationery',7.25),(20,'Gel Pen Box','Stationery',4.99);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-10 21:50:23
