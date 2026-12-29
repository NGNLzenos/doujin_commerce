-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: doujin_commerce_db
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `admin_roles`
--

DROP TABLE IF EXISTS `admin_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_roles` (
  `admin_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  `assigned_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`,`role_id`),
  KEY `fk_admin_roles_role_idx` (`role_id`),
  CONSTRAINT `fk_admin_roles_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`),
  CONSTRAINT `fk_admin_roles_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_roles`
--

LOCK TABLES `admin_roles` WRITE;
/*!40000 ALTER TABLE `admin_roles` DISABLE KEYS */;
INSERT INTO `admin_roles` VALUES (1,1,'2026-10-05 15:42:44'),(2,2,'2026-10-05 15:42:44'),(3,3,'2026-10-05 15:42:44'),(4,4,'2026-10-05 15:42:44'),(5,5,'2026-10-05 15:42:44'),(6,6,'2026-10-05 15:42:44');
/*!40000 ALTER TABLE `admin_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `admin_id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `username_UNIQUE` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'owner','SEED_ONLY_NOT_REAL_PASSWORD_HASH','系統負責人','owner@example.com','ACTIVE',NULL,'2026-10-05 15:42:38','2026-10-05 15:42:38'),(2,'tw_agent','SEED_ONLY_NOT_REAL_PASSWORD_HASH','台灣代理人','tw_agent@example.com','ACTIVE',NULL,'2026-10-05 15:42:38','2026-10-05 15:42:38'),(3,'jp_operator','SEED_ONLY_NOT_REAL_PASSWORD_HASH','日本營運人員','jp_operator@example.com','ACTIVE',NULL,'2026-10-05 15:42:38','2026-10-05 15:42:38'),(4,'inventory_mgr','SEED_ONLY_NOT_REAL_PASSWORD_HASH','庫存物流管理','inventory@example.com','ACTIVE',NULL,'2026-10-05 15:42:38','2026-10-05 15:42:38'),(5,'event_staff','SEED_ONLY_NOT_REAL_PASSWORD_HASH','展場販售人員','event@example.com','ACTIVE',NULL,'2026-10-05 15:42:38','2026-10-05 15:42:38'),(6,'customer_service','SEED_ONLY_NOT_REAL_PASSWORD_HASH','網路訂單客服','service@example.com','ACTIVE',NULL,'2026-10-05 15:42:38','2026-10-05 15:42:38');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `artists`
--

DROP TABLE IF EXISTS `artists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artists` (
  `artist_id` bigint NOT NULL AUTO_INCREMENT,
  `artist_name` varchar(100) NOT NULL,
  `country_code` char(2) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `social_url` varchar(500) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`artist_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artists`
--

LOCK TABLES `artists` WRITE;
/*!40000 ALTER TABLE `artists` DISABLE KEYS */;
INSERT INTO `artists` VALUES (1,'KYARORU','JP',NULL,NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51');
/*!40000 ALTER TABLE `artists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` bigint NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `platform_name` varchar(50) DEFAULT NULL,
  `platform_user_id` varchar(100) DEFAULT NULL,
  `country_code` char(2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Website Customer A','customer_a@example.com',NULL,'官方網站','WEB-CUST-001','TW','2026-10-05 14:59:08','2026-10-05 14:59:08'),(2,'Website Customer B','customer_b@example.com',NULL,'官方網站','WEB-CUST-002','TW','2026-10-05 14:59:08','2026-10-05 14:59:08'),(3,'Website Customer C','customer_c@example.com',NULL,'官方網站','WEB-CUST-003','TW','2026-10-05 14:59:08','2026-10-05 14:59:08'),(4,'BuyAnime Customer A',NULL,NULL,'買動漫','BA-CUST-001','TW','2026-10-05 15:18:33','2026-10-05 15:18:33'),(5,'BuyAnime Customer B',NULL,NULL,'買動漫','BA-CUST-002','TW','2026-10-05 15:18:33','2026-10-05 15:18:33'),(6,'BuyAnime Customer C',NULL,NULL,'買動漫','BA-CUST-003','TW','2026-10-05 15:18:33','2026-10-05 15:18:33');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factories`
--

DROP TABLE IF EXISTS `factories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factories` (
  `factory_id` bigint NOT NULL AUTO_INCREMENT,
  `factory_name` varchar(150) NOT NULL,
  `country_code` char(2) NOT NULL DEFAULT 'CN',
  `contact_name` varchar(100) DEFAULT NULL,
  `contact_info` varchar(255) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`factory_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factories`
--

LOCK TABLES `factories` WRITE;
/*!40000 ALTER TABLE `factories` DISABLE KEYS */;
INSERT INTO `factories` VALUES (1,'China Production Factory','CN',NULL,NULL,NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51');
/*!40000 ALTER TABLE `factories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventories`
--

DROP TABLE IF EXISTS `inventories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventories` (
  `inventory_id` bigint NOT NULL AUTO_INCREMENT,
  `variant_id` bigint NOT NULL,
  `location_id` bigint NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `reserved_quantity` int NOT NULL DEFAULT '0',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`inventory_id`),
  UNIQUE KEY `uq_inventories_variant_location` (`variant_id`,`location_id`),
  KEY `fk_inventories_variant_idx` (`variant_id`),
  KEY `fk_inventories_location_idx` (`location_id`),
  CONSTRAINT `fk_inventories_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`),
  CONSTRAINT `fk_inventories_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`),
  CONSTRAINT `chk_inventories_quantity` CHECK ((`quantity` >= 0)),
  CONSTRAINT `chk_inventories_reserved_quantity` CHECK ((`reserved_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventories`
--

LOCK TABLES `inventories` WRITE;
/*!40000 ALTER TABLE `inventories` DISABLE KEYS */;
INSERT INTO `inventories` VALUES (1,1,1,0,0,'2026-10-03 21:57:19'),(2,2,1,0,0,'2026-10-03 21:57:19'),(3,3,1,0,0,'2026-10-05 14:43:27'),(4,4,1,0,0,'2026-10-05 14:43:27'),(5,5,1,0,0,'2026-10-05 14:43:27'),(6,6,1,0,0,'2026-10-05 14:43:27'),(7,7,1,0,0,'2026-10-05 14:43:27'),(8,8,1,0,0,'2026-10-03 21:57:19'),(9,1,2,0,0,'2026-10-05 14:41:28'),(10,2,2,0,0,'2026-10-05 14:41:28'),(11,3,2,0,0,'2026-10-05 14:41:28'),(12,4,2,0,0,'2026-10-05 14:41:28'),(13,5,2,0,0,'2026-10-05 14:41:28'),(14,6,2,0,0,'2026-10-05 14:41:28'),(15,7,2,0,0,'2026-10-05 14:41:28'),(16,8,2,0,0,'2026-10-05 14:41:28'),(17,1,4,0,0,'2026-10-05 14:34:11'),(18,2,4,0,0,'2026-10-05 14:34:11'),(19,3,4,0,0,'2026-10-05 14:34:11'),(20,4,4,0,0,'2026-10-05 14:34:11'),(21,5,4,0,0,'2026-10-05 14:34:11'),(22,6,4,0,0,'2026-10-05 14:34:11'),(23,7,4,0,0,'2026-10-05 14:34:11'),(24,8,4,0,0,'2026-10-05 14:34:11'),(32,1,3,0,0,'2026-10-05 15:32:12'),(33,2,3,0,0,'2026-10-05 14:54:25'),(34,3,3,3,0,'2026-10-05 15:33:49'),(35,4,3,31,0,'2026-10-05 15:33:49'),(36,5,3,45,0,'2026-10-05 15:33:49'),(37,6,3,64,0,'2026-10-05 15:33:49'),(38,7,3,66,0,'2026-10-05 15:33:49'),(39,8,3,0,0,'2026-10-05 14:54:25'),(47,1,5,0,0,'2026-10-05 14:57:40'),(48,2,5,0,0,'2026-10-05 14:56:07'),(49,3,5,0,0,'2026-10-05 14:57:40'),(50,4,5,0,0,'2026-10-05 14:57:40'),(51,5,5,0,0,'2026-10-05 14:57:40'),(52,6,5,0,0,'2026-10-05 14:57:40'),(53,7,5,0,0,'2026-10-05 14:57:40'),(54,8,5,0,0,'2026-10-05 14:56:07'),(62,1,6,0,0,'2026-10-05 15:33:03'),(63,3,6,0,0,'2026-10-05 15:33:45'),(64,4,6,0,0,'2026-10-05 15:33:45'),(65,5,6,0,0,'2026-10-05 15:33:45'),(66,6,6,0,0,'2026-10-05 15:33:45'),(67,7,6,0,0,'2026-10-05 15:33:45'),(69,9,1,200,0,'2026-10-05 15:35:57'),(70,10,1,100,0,'2026-10-05 15:35:57'),(71,11,1,70,0,'2026-10-05 15:35:57'),(72,12,1,70,0,'2026-10-05 15:35:57'),(73,13,1,70,0,'2026-10-05 15:35:57'),(74,14,1,70,0,'2026-10-05 15:35:57'),(75,15,1,70,0,'2026-10-05 15:35:57'),(76,16,1,20,0,'2026-10-05 15:35:57'),(77,9,2,0,0,'2026-10-05 15:38:34'),(78,10,2,0,0,'2026-10-05 15:38:34'),(79,11,2,0,0,'2026-10-05 15:38:34'),(80,12,2,0,0,'2026-10-05 15:38:34'),(81,13,2,0,0,'2026-10-05 15:38:34'),(82,14,2,0,0,'2026-10-05 15:38:34'),(83,15,2,0,0,'2026-10-05 15:38:34'),(84,16,2,0,0,'2026-10-05 15:38:34'),(92,9,4,0,0,'2026-10-05 15:39:58'),(93,10,4,0,0,'2026-10-05 15:39:58'),(94,11,4,0,0,'2026-10-05 15:39:58'),(95,12,4,0,0,'2026-10-05 15:39:58'),(96,13,4,0,0,'2026-10-05 15:39:58'),(97,14,4,0,0,'2026-10-05 15:39:58'),(98,15,4,0,0,'2026-10-05 15:39:58'),(99,16,4,0,0,'2026-10-05 15:39:58'),(107,9,3,280,0,'2026-10-05 15:51:14'),(108,10,3,170,0,'2026-10-05 15:51:14'),(109,11,3,60,0,'2026-10-05 15:51:14'),(110,12,3,70,0,'2026-10-05 15:51:14'),(111,13,3,80,0,'2026-10-05 15:51:14'),(112,14,3,85,0,'2026-10-05 15:51:14'),(113,15,3,50,0,'2026-10-05 15:51:14'),(114,16,3,10,0,'2026-10-05 15:51:14');
/*!40000 ALTER TABLE `inventories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_transactions`
--

DROP TABLE IF EXISTS `inventory_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_transactions` (
  `transaction_id` bigint NOT NULL AUTO_INCREMENT,
  `variant_id` bigint NOT NULL,
  `location_id` bigint NOT NULL,
  `transaction_type` varchar(30) NOT NULL,
  `quantity_change` int NOT NULL,
  `reference_type` varchar(30) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `note` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`transaction_id`),
  KEY `fk_inventory_transactions_location_idx` (`location_id`),
  KEY `fk_inventory_transactions_variant_idx` (`variant_id`),
  CONSTRAINT `fk_inventory_transactions_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`),
  CONSTRAINT `fk_inventory_transactions_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=431 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_transactions`
--

LOCK TABLES `inventory_transactions` WRITE;
/*!40000 ALTER TABLE `inventory_transactions` DISABLE KEYS */;
INSERT INTO `inventory_transactions` VALUES (1,1,1,'PRODUCTION',1000,NULL,NULL,'C107 初始生產完成','2026-10-03 21:56:22'),(2,2,1,'PRODUCTION',600,NULL,NULL,'C107 初始生產完成','2026-10-03 21:56:22'),(3,3,1,'PRODUCTION',200,NULL,NULL,'C107 初始生產完成','2026-10-03 21:56:22'),(4,4,1,'PRODUCTION',200,NULL,NULL,'C107 初始生產完成','2026-10-03 21:56:22'),(5,5,1,'PRODUCTION',200,NULL,NULL,'C107 初始生產完成','2026-10-03 21:56:22'),(6,6,1,'PRODUCTION',200,NULL,NULL,'C107 初始生產完成','2026-10-03 21:56:22'),(7,7,1,'PRODUCTION',200,NULL,NULL,'C107 初始生產完成','2026-10-03 21:56:22'),(8,8,1,'PRODUCTION',50,NULL,NULL,'C107 初始生產完成','2026-10-03 21:56:22'),(24,1,2,'TRANSFER_OUT',-1000,'SHIPMENT',2,'C107 移至 COMIKET 展場','2026-10-03 22:54:03'),(25,2,2,'TRANSFER_OUT',-600,'SHIPMENT',2,'C107 移至 COMIKET 展場','2026-10-03 22:54:03'),(26,3,2,'TRANSFER_OUT',-150,'SHIPMENT',2,'C107 移至 COMIKET 展場','2026-10-03 22:54:03'),(27,4,2,'TRANSFER_OUT',-150,'SHIPMENT',2,'C107 移至 COMIKET 展場','2026-10-03 22:54:03'),(28,5,2,'TRANSFER_OUT',-150,'SHIPMENT',2,'C107 移至 COMIKET 展場','2026-10-03 22:54:03'),(29,6,2,'TRANSFER_OUT',-150,'SHIPMENT',2,'C107 移至 COMIKET 展場','2026-10-03 22:54:03'),(30,7,2,'TRANSFER_OUT',-150,'SHIPMENT',2,'C107 移至 COMIKET 展場','2026-10-03 22:54:03'),(31,8,2,'TRANSFER_OUT',-50,'SHIPMENT',2,'C107 移至 COMIKET 展場','2026-10-03 22:54:03'),(39,1,4,'TRANSFER_IN',1000,'SHIPMENT',2,'C107 抵達 COMIKET 展場','2026-10-03 22:54:16'),(40,2,4,'TRANSFER_IN',600,'SHIPMENT',2,'C107 抵達 COMIKET 展場','2026-10-03 22:54:16'),(41,3,4,'TRANSFER_IN',150,'SHIPMENT',2,'C107 抵達 COMIKET 展場','2026-10-03 22:54:16'),(42,4,4,'TRANSFER_IN',150,'SHIPMENT',2,'C107 抵達 COMIKET 展場','2026-10-03 22:54:16'),(43,5,4,'TRANSFER_IN',150,'SHIPMENT',2,'C107 抵達 COMIKET 展場','2026-10-03 22:54:16'),(44,6,4,'TRANSFER_IN',150,'SHIPMENT',2,'C107 抵達 COMIKET 展場','2026-10-03 22:54:16'),(45,7,4,'TRANSFER_IN',150,'SHIPMENT',2,'C107 抵達 COMIKET 展場','2026-10-03 22:54:16'),(46,8,4,'TRANSFER_IN',50,'SHIPMENT',2,'C107 抵達 COMIKET 展場','2026-10-03 22:54:16'),(54,1,4,'SALE',-650,'ORDER',1,'C107 COMIKET 現場銷售','2026-10-03 23:01:44'),(55,2,4,'SALE',-400,'ORDER',1,'C107 COMIKET 現場銷售','2026-10-03 23:01:44'),(56,3,4,'SALE',-99,'ORDER',1,'C107 COMIKET 現場銷售','2026-10-03 23:01:44'),(57,4,4,'SALE',-79,'ORDER',1,'C107 COMIKET 現場銷售','2026-10-03 23:01:44'),(58,5,4,'SALE',-76,'ORDER',1,'C107 COMIKET 現場銷售','2026-10-03 23:01:44'),(59,6,4,'SALE',-78,'ORDER',1,'C107 COMIKET 現場銷售','2026-10-03 23:01:44'),(60,7,4,'SALE',-100,'ORDER',1,'C107 COMIKET 現場銷售','2026-10-03 23:01:44'),(61,8,4,'SALE',-45,'ORDER',1,'C107 COMIKET 現場銷售','2026-10-03 23:01:44'),(69,1,4,'TRANSFER_OUT',-350,'SHIPMENT',3,'COMIKET 展後剩貨退回日本倉','2026-10-05 14:34:05'),(70,2,4,'TRANSFER_OUT',-200,'SHIPMENT',3,'COMIKET 展後剩貨退回日本倉','2026-10-05 14:34:05'),(71,3,4,'TRANSFER_OUT',-51,'SHIPMENT',3,'COMIKET 展後剩貨退回日本倉','2026-10-05 14:34:05'),(72,4,4,'TRANSFER_OUT',-71,'SHIPMENT',3,'COMIKET 展後剩貨退回日本倉','2026-10-05 14:34:05'),(73,5,4,'TRANSFER_OUT',-74,'SHIPMENT',3,'COMIKET 展後剩貨退回日本倉','2026-10-05 14:34:05'),(74,6,4,'TRANSFER_OUT',-72,'SHIPMENT',3,'COMIKET 展後剩貨退回日本倉','2026-10-05 14:34:05'),(75,7,4,'TRANSFER_OUT',-50,'SHIPMENT',3,'COMIKET 展後剩貨退回日本倉','2026-10-05 14:34:05'),(76,8,4,'TRANSFER_OUT',-5,'SHIPMENT',3,'COMIKET 展後剩貨退回日本倉','2026-10-05 14:34:05'),(84,1,2,'TRANSFER_IN',350,'SHIPMENT',3,'COMIKET 展後剩貨返回日本倉','2026-10-05 14:35:00'),(85,2,2,'TRANSFER_IN',200,'SHIPMENT',3,'COMIKET 展後剩貨返回日本倉','2026-10-05 14:35:00'),(86,3,2,'TRANSFER_IN',51,'SHIPMENT',3,'COMIKET 展後剩貨返回日本倉','2026-10-05 14:35:00'),(87,4,2,'TRANSFER_IN',71,'SHIPMENT',3,'COMIKET 展後剩貨返回日本倉','2026-10-05 14:35:00'),(88,5,2,'TRANSFER_IN',74,'SHIPMENT',3,'COMIKET 展後剩貨返回日本倉','2026-10-05 14:35:00'),(89,6,2,'TRANSFER_IN',72,'SHIPMENT',3,'COMIKET 展後剩貨返回日本倉','2026-10-05 14:35:00'),(90,7,2,'TRANSFER_IN',50,'SHIPMENT',3,'COMIKET 展後剩貨返回日本倉','2026-10-05 14:35:00'),(91,8,2,'TRANSFER_IN',5,'SHIPMENT',3,'COMIKET 展後剩貨返回日本倉','2026-10-05 14:35:00'),(99,1,2,'TRANSFER_OUT',-350,'SHIPMENT',4,'C107 日本剩貨轉運台灣','2026-10-05 14:41:11'),(100,2,2,'TRANSFER_OUT',-200,'SHIPMENT',4,'C107 日本剩貨轉運台灣','2026-10-05 14:41:11'),(101,3,2,'TRANSFER_OUT',-51,'SHIPMENT',4,'C107 日本剩貨轉運台灣','2026-10-05 14:41:11'),(102,4,2,'TRANSFER_OUT',-71,'SHIPMENT',4,'C107 日本剩貨轉運台灣','2026-10-05 14:41:11'),(103,5,2,'TRANSFER_OUT',-74,'SHIPMENT',4,'C107 日本剩貨轉運台灣','2026-10-05 14:41:11'),(104,6,2,'TRANSFER_OUT',-72,'SHIPMENT',4,'C107 日本剩貨轉運台灣','2026-10-05 14:41:11'),(105,7,2,'TRANSFER_OUT',-50,'SHIPMENT',4,'C107 日本剩貨轉運台灣','2026-10-05 14:41:11'),(106,8,2,'TRANSFER_OUT',-5,'SHIPMENT',4,'C107 日本剩貨轉運台灣','2026-10-05 14:41:11'),(114,1,3,'TRANSFER_IN',350,'SHIPMENT',4,'C107 日本剩貨抵達台灣','2026-10-05 14:41:38'),(115,2,3,'TRANSFER_IN',200,'SHIPMENT',4,'C107 日本剩貨抵達台灣','2026-10-05 14:41:38'),(116,3,3,'TRANSFER_IN',51,'SHIPMENT',4,'C107 日本剩貨抵達台灣','2026-10-05 14:41:38'),(117,4,3,'TRANSFER_IN',71,'SHIPMENT',4,'C107 日本剩貨抵達台灣','2026-10-05 14:41:38'),(118,5,3,'TRANSFER_IN',74,'SHIPMENT',4,'C107 日本剩貨抵達台灣','2026-10-05 14:41:38'),(119,6,3,'TRANSFER_IN',72,'SHIPMENT',4,'C107 日本剩貨抵達台灣','2026-10-05 14:41:38'),(120,7,3,'TRANSFER_IN',50,'SHIPMENT',4,'C107 日本剩貨抵達台灣','2026-10-05 14:41:38'),(121,8,3,'TRANSFER_IN',5,'SHIPMENT',4,'C107 日本剩貨抵達台灣','2026-10-05 14:41:38'),(129,3,1,'TRANSFER_OUT',-50,'SHIPMENT',5,'C107 中國剩餘商品補運台灣','2026-10-05 14:43:22'),(130,4,1,'TRANSFER_OUT',-50,'SHIPMENT',5,'C107 中國剩餘商品補運台灣','2026-10-05 14:43:22'),(131,5,1,'TRANSFER_OUT',-50,'SHIPMENT',5,'C107 中國剩餘商品補運台灣','2026-10-05 14:43:22'),(132,6,1,'TRANSFER_OUT',-50,'SHIPMENT',5,'C107 中國剩餘商品補運台灣','2026-10-05 14:43:22'),(133,7,1,'TRANSFER_OUT',-50,'SHIPMENT',5,'C107 中國剩餘商品補運台灣','2026-10-05 14:43:22'),(136,3,3,'TRANSFER_IN',50,'SHIPMENT',5,'C107 中國剩餘商品抵達台灣','2026-10-05 14:43:48'),(137,4,3,'TRANSFER_IN',50,'SHIPMENT',5,'C107 中國剩餘商品抵達台灣','2026-10-05 14:43:48'),(138,5,3,'TRANSFER_IN',50,'SHIPMENT',5,'C107 中國剩餘商品抵達台灣','2026-10-05 14:43:48'),(139,6,3,'TRANSFER_IN',50,'SHIPMENT',5,'C107 中國剩餘商品抵達台灣','2026-10-05 14:43:48'),(140,7,3,'TRANSFER_IN',50,'SHIPMENT',5,'C107 中國剩餘商品抵達台灣','2026-10-05 14:43:48'),(143,1,3,'TRANSFER_OUT',-300,'SHIPMENT',6,'C107 商品配貨至 FF 展場','2026-10-05 14:54:20'),(144,2,3,'TRANSFER_OUT',-200,'SHIPMENT',6,'C107 商品配貨至 FF 展場','2026-10-05 14:54:20'),(145,3,3,'TRANSFER_OUT',-101,'SHIPMENT',6,'C107 商品配貨至 FF 展場','2026-10-05 14:54:20'),(146,4,3,'TRANSFER_OUT',-121,'SHIPMENT',6,'C107 商品配貨至 FF 展場','2026-10-05 14:54:20'),(147,5,3,'TRANSFER_OUT',-124,'SHIPMENT',6,'C107 商品配貨至 FF 展場','2026-10-05 14:54:20'),(148,6,3,'TRANSFER_OUT',-122,'SHIPMENT',6,'C107 商品配貨至 FF 展場','2026-10-05 14:54:20'),(149,7,3,'TRANSFER_OUT',-100,'SHIPMENT',6,'C107 商品配貨至 FF 展場','2026-10-05 14:54:20'),(150,8,3,'TRANSFER_OUT',-5,'SHIPMENT',6,'C107 商品配貨至 FF 展場','2026-10-05 14:54:20'),(158,1,5,'TRANSFER_IN',300,'SHIPMENT',6,'C107 商品抵達 FF 展場','2026-10-05 14:54:35'),(159,2,5,'TRANSFER_IN',200,'SHIPMENT',6,'C107 商品抵達 FF 展場','2026-10-05 14:54:35'),(160,3,5,'TRANSFER_IN',101,'SHIPMENT',6,'C107 商品抵達 FF 展場','2026-10-05 14:54:35'),(161,4,5,'TRANSFER_IN',121,'SHIPMENT',6,'C107 商品抵達 FF 展場','2026-10-05 14:54:35'),(162,5,5,'TRANSFER_IN',124,'SHIPMENT',6,'C107 商品抵達 FF 展場','2026-10-05 14:54:35'),(163,6,5,'TRANSFER_IN',122,'SHIPMENT',6,'C107 商品抵達 FF 展場','2026-10-05 14:54:35'),(164,7,5,'TRANSFER_IN',100,'SHIPMENT',6,'C107 商品抵達 FF 展場','2026-10-05 14:54:35'),(165,8,5,'TRANSFER_IN',5,'SHIPMENT',6,'C107 商品抵達 FF 展場','2026-10-05 14:54:35'),(173,1,5,'SALE',-220,'ORDER',2,'C107 FF 現場銷售','2026-10-05 14:56:03'),(174,2,5,'SALE',-200,'ORDER',2,'C107 FF 現場銷售','2026-10-05 14:56:03'),(175,3,5,'SALE',-62,'ORDER',2,'C107 FF 現場銷售','2026-10-05 14:56:03'),(176,4,5,'SALE',-59,'ORDER',2,'C107 FF 現場銷售','2026-10-05 14:56:03'),(177,5,5,'SALE',-40,'ORDER',2,'C107 FF 現場銷售','2026-10-05 14:56:03'),(178,6,5,'SALE',-38,'ORDER',2,'C107 FF 現場銷售','2026-10-05 14:56:03'),(179,7,5,'SALE',-15,'ORDER',2,'C107 FF 現場銷售','2026-10-05 14:56:03'),(180,8,5,'SALE',-5,'ORDER',2,'C107 FF 現場銷售','2026-10-05 14:56:03'),(188,1,5,'TRANSFER_OUT',-80,'SHIPMENT',7,'C107 FF 展後剩貨退回台灣倉','2026-10-05 14:57:36'),(189,3,5,'TRANSFER_OUT',-39,'SHIPMENT',7,'C107 FF 展後剩貨退回台灣倉','2026-10-05 14:57:36'),(190,4,5,'TRANSFER_OUT',-62,'SHIPMENT',7,'C107 FF 展後剩貨退回台灣倉','2026-10-05 14:57:36'),(191,5,5,'TRANSFER_OUT',-84,'SHIPMENT',7,'C107 FF 展後剩貨退回台灣倉','2026-10-05 14:57:36'),(192,6,5,'TRANSFER_OUT',-84,'SHIPMENT',7,'C107 FF 展後剩貨退回台灣倉','2026-10-05 14:57:36'),(193,7,5,'TRANSFER_OUT',-85,'SHIPMENT',7,'C107 FF 展後剩貨退回台灣倉','2026-10-05 14:57:36'),(195,1,3,'TRANSFER_IN',80,'SHIPMENT',7,'C107 FF 展後剩貨返回台灣倉','2026-10-05 14:57:49'),(196,3,3,'TRANSFER_IN',39,'SHIPMENT',7,'C107 FF 展後剩貨返回台灣倉','2026-10-05 14:57:49'),(197,4,3,'TRANSFER_IN',62,'SHIPMENT',7,'C107 FF 展後剩貨返回台灣倉','2026-10-05 14:57:49'),(198,5,3,'TRANSFER_IN',84,'SHIPMENT',7,'C107 FF 展後剩貨返回台灣倉','2026-10-05 14:57:49'),(199,6,3,'TRANSFER_IN',84,'SHIPMENT',7,'C107 FF 展後剩貨返回台灣倉','2026-10-05 14:57:49'),(200,7,3,'TRANSFER_IN',85,'SHIPMENT',7,'C107 FF 展後剩貨返回台灣倉','2026-10-05 14:57:49'),(202,1,3,'SALE',-2,'ORDER',3,'C107 官方網站訂單出貨','2026-10-05 15:00:13'),(203,7,3,'SALE',-1,'ORDER',3,'C107 官方網站訂單出貨','2026-10-05 15:00:13'),(204,3,3,'SALE',-1,'ORDER',4,'C107 官方網站訂單出貨','2026-10-05 15:00:13'),(205,6,3,'SALE',-1,'ORDER',4,'C107 官方網站訂單出貨','2026-10-05 15:00:13'),(206,1,3,'SALE',-1,'ORDER',5,'C107 官方網站訂單出貨','2026-10-05 15:00:13'),(207,4,3,'SALE',-1,'ORDER',5,'C107 官方網站訂單出貨','2026-10-05 15:00:13'),(208,5,3,'SALE',-1,'ORDER',5,'C107 官方網站訂單出貨','2026-10-05 15:00:13'),(209,1,3,'SALE',-1,'ORDER',6,'C107 買動漫訂單出貨','2026-10-05 15:19:00'),(210,7,3,'SALE',-1,'ORDER',6,'C107 買動漫訂單出貨','2026-10-05 15:19:00'),(211,4,3,'SALE',-1,'ORDER',7,'C107 買動漫訂單出貨','2026-10-05 15:19:00'),(212,5,3,'SALE',-1,'ORDER',7,'C107 買動漫訂單出貨','2026-10-05 15:19:00'),(213,1,3,'SALE',-2,'ORDER',8,'C107 買動漫訂單出貨','2026-10-05 15:19:00'),(214,3,3,'SALE',-1,'ORDER',8,'C107 買動漫訂單出貨','2026-10-05 15:19:00'),(215,6,3,'SALE',-1,'ORDER',8,'C107 買動漫訂單出貨','2026-10-05 15:19:00'),(216,1,3,'TRANSFER_OUT',-124,'SHIPMENT',8,'C107 商品配貨至 TICA 展場','2026-10-05 15:32:06'),(217,3,3,'TRANSFER_OUT',-37,'SHIPMENT',8,'C107 商品配貨至 TICA 展場','2026-10-05 15:32:06'),(218,4,3,'TRANSFER_OUT',-60,'SHIPMENT',8,'C107 商品配貨至 TICA 展場','2026-10-05 15:32:06'),(219,5,3,'TRANSFER_OUT',-82,'SHIPMENT',8,'C107 商品配貨至 TICA 展場','2026-10-05 15:32:06'),(220,6,3,'TRANSFER_OUT',-82,'SHIPMENT',8,'C107 商品配貨至 TICA 展場','2026-10-05 15:32:06'),(221,7,3,'TRANSFER_OUT',-83,'SHIPMENT',8,'C107 商品配貨至 TICA 展場','2026-10-05 15:32:06'),(223,1,6,'TRANSFER_IN',124,'SHIPMENT',8,'C107 商品抵達 TICA 展場','2026-10-05 15:32:22'),(224,3,6,'TRANSFER_IN',37,'SHIPMENT',8,'C107 商品抵達 TICA 展場','2026-10-05 15:32:22'),(225,4,6,'TRANSFER_IN',60,'SHIPMENT',8,'C107 商品抵達 TICA 展場','2026-10-05 15:32:22'),(226,5,6,'TRANSFER_IN',82,'SHIPMENT',8,'C107 商品抵達 TICA 展場','2026-10-05 15:32:22'),(227,6,6,'TRANSFER_IN',82,'SHIPMENT',8,'C107 商品抵達 TICA 展場','2026-10-05 15:32:22'),(228,7,6,'TRANSFER_IN',83,'SHIPMENT',8,'C107 商品抵達 TICA 展場','2026-10-05 15:32:22'),(230,1,6,'SALE',-124,'ORDER',9,'C107 TICA 現場銷售','2026-10-05 15:32:58'),(231,3,6,'SALE',-34,'ORDER',9,'C107 TICA 現場銷售','2026-10-05 15:32:58'),(232,4,6,'SALE',-29,'ORDER',9,'C107 TICA 現場銷售','2026-10-05 15:32:58'),(233,5,6,'SALE',-37,'ORDER',9,'C107 TICA 現場銷售','2026-10-05 15:32:58'),(234,6,6,'SALE',-18,'ORDER',9,'C107 TICA 現場銷售','2026-10-05 15:32:58'),(235,7,6,'SALE',-17,'ORDER',9,'C107 TICA 現場銷售','2026-10-05 15:32:58'),(237,3,6,'TRANSFER_OUT',-3,'SHIPMENT',9,'C107 TICA 展後剩貨退回台灣倉','2026-10-05 15:33:41'),(238,4,6,'TRANSFER_OUT',-31,'SHIPMENT',9,'C107 TICA 展後剩貨退回台灣倉','2026-10-05 15:33:41'),(239,5,6,'TRANSFER_OUT',-45,'SHIPMENT',9,'C107 TICA 展後剩貨退回台灣倉','2026-10-05 15:33:41'),(240,6,6,'TRANSFER_OUT',-64,'SHIPMENT',9,'C107 TICA 展後剩貨退回台灣倉','2026-10-05 15:33:41'),(241,7,6,'TRANSFER_OUT',-66,'SHIPMENT',9,'C107 TICA 展後剩貨退回台灣倉','2026-10-05 15:33:41'),(244,3,3,'TRANSFER_IN',3,'SHIPMENT',9,'C107 TICA 展後剩貨返回台灣倉','2026-10-05 15:33:52'),(245,4,3,'TRANSFER_IN',31,'SHIPMENT',9,'C107 TICA 展後剩貨返回台灣倉','2026-10-05 15:33:52'),(246,5,3,'TRANSFER_IN',45,'SHIPMENT',9,'C107 TICA 展後剩貨返回台灣倉','2026-10-05 15:33:52'),(247,6,3,'TRANSFER_IN',64,'SHIPMENT',9,'C107 TICA 展後剩貨返回台灣倉','2026-10-05 15:33:52'),(248,7,3,'TRANSFER_IN',66,'SHIPMENT',9,'C107 TICA 展後剩貨返回台灣倉','2026-10-05 15:33:52'),(251,9,1,'PRODUCTION',1200,'PRODUCTION',NULL,'C108 中國工廠完成生產','2026-10-05 15:35:14'),(252,10,1,'PRODUCTION',700,'PRODUCTION',NULL,'C108 中國工廠完成生產','2026-10-05 15:35:14'),(253,11,1,'PRODUCTION',250,'PRODUCTION',NULL,'C108 中國工廠完成生產','2026-10-05 15:35:14'),(254,12,1,'PRODUCTION',250,'PRODUCTION',NULL,'C108 中國工廠完成生產','2026-10-05 15:35:14'),(255,13,1,'PRODUCTION',250,'PRODUCTION',NULL,'C108 中國工廠完成生產','2026-10-05 15:35:14'),(256,14,1,'PRODUCTION',250,'PRODUCTION',NULL,'C108 中國工廠完成生產','2026-10-05 15:35:14'),(257,15,1,'PRODUCTION',250,'PRODUCTION',NULL,'C108 中國工廠完成生產','2026-10-05 15:35:14'),(258,16,1,'PRODUCTION',80,'PRODUCTION',NULL,'C108 中國工廠完成生產','2026-10-05 15:35:14'),(266,9,1,'TRANSFER_OUT',-1000,'SHIPMENT',10,'C108 中國運往日本','2026-10-05 15:36:05'),(267,10,1,'TRANSFER_OUT',-600,'SHIPMENT',10,'C108 中國運往日本','2026-10-05 15:36:05'),(268,11,1,'TRANSFER_OUT',-180,'SHIPMENT',10,'C108 中國運往日本','2026-10-05 15:36:05'),(269,12,1,'TRANSFER_OUT',-180,'SHIPMENT',10,'C108 中國運往日本','2026-10-05 15:36:05'),(270,13,1,'TRANSFER_OUT',-180,'SHIPMENT',10,'C108 中國運往日本','2026-10-05 15:36:05'),(271,14,1,'TRANSFER_OUT',-180,'SHIPMENT',10,'C108 中國運往日本','2026-10-05 15:36:05'),(272,15,1,'TRANSFER_OUT',-180,'SHIPMENT',10,'C108 中國運往日本','2026-10-05 15:36:05'),(273,16,1,'TRANSFER_OUT',-60,'SHIPMENT',10,'C108 中國運往日本','2026-10-05 15:36:05'),(281,9,2,'TRANSFER_IN',1000,'SHIPMENT',10,'C108 商品抵達日本','2026-10-05 15:36:05'),(282,10,2,'TRANSFER_IN',600,'SHIPMENT',10,'C108 商品抵達日本','2026-10-05 15:36:05'),(283,11,2,'TRANSFER_IN',180,'SHIPMENT',10,'C108 商品抵達日本','2026-10-05 15:36:05'),(284,12,2,'TRANSFER_IN',180,'SHIPMENT',10,'C108 商品抵達日本','2026-10-05 15:36:05'),(285,13,2,'TRANSFER_IN',180,'SHIPMENT',10,'C108 商品抵達日本','2026-10-05 15:36:05'),(286,14,2,'TRANSFER_IN',180,'SHIPMENT',10,'C108 商品抵達日本','2026-10-05 15:36:05'),(287,15,2,'TRANSFER_IN',180,'SHIPMENT',10,'C108 商品抵達日本','2026-10-05 15:36:05'),(288,16,2,'TRANSFER_IN',60,'SHIPMENT',10,'C108 商品抵達日本','2026-10-05 15:36:05'),(296,9,2,'TRANSFER_OUT',-1000,'SHIPMENT',11,'C108 日本倉移至 COMIKET','2026-10-05 15:38:30'),(297,10,2,'TRANSFER_OUT',-600,'SHIPMENT',11,'C108 日本倉移至 COMIKET','2026-10-05 15:38:30'),(298,11,2,'TRANSFER_OUT',-180,'SHIPMENT',11,'C108 日本倉移至 COMIKET','2026-10-05 15:38:30'),(299,12,2,'TRANSFER_OUT',-180,'SHIPMENT',11,'C108 日本倉移至 COMIKET','2026-10-05 15:38:30'),(300,13,2,'TRANSFER_OUT',-180,'SHIPMENT',11,'C108 日本倉移至 COMIKET','2026-10-05 15:38:30'),(301,14,2,'TRANSFER_OUT',-180,'SHIPMENT',11,'C108 日本倉移至 COMIKET','2026-10-05 15:38:30'),(302,15,2,'TRANSFER_OUT',-180,'SHIPMENT',11,'C108 日本倉移至 COMIKET','2026-10-05 15:38:30'),(303,16,2,'TRANSFER_OUT',-60,'SHIPMENT',11,'C108 日本倉移至 COMIKET','2026-10-05 15:38:30'),(311,9,4,'TRANSFER_IN',1000,'SHIPMENT',11,'C108 商品抵達 COMIKET','2026-10-05 15:38:50'),(312,10,4,'TRANSFER_IN',600,'SHIPMENT',11,'C108 商品抵達 COMIKET','2026-10-05 15:38:50'),(313,11,4,'TRANSFER_IN',180,'SHIPMENT',11,'C108 商品抵達 COMIKET','2026-10-05 15:38:50'),(314,12,4,'TRANSFER_IN',180,'SHIPMENT',11,'C108 商品抵達 COMIKET','2026-10-05 15:38:50'),(315,13,4,'TRANSFER_IN',180,'SHIPMENT',11,'C108 商品抵達 COMIKET','2026-10-05 15:38:50'),(316,14,4,'TRANSFER_IN',180,'SHIPMENT',11,'C108 商品抵達 COMIKET','2026-10-05 15:38:50'),(317,15,4,'TRANSFER_IN',180,'SHIPMENT',11,'C108 商品抵達 COMIKET','2026-10-05 15:38:50'),(318,16,4,'TRANSFER_IN',60,'SHIPMENT',11,'C108 商品抵達 COMIKET','2026-10-05 15:38:50'),(326,9,4,'SALE',-720,'ORDER',10,'C108 COMIKET 現場銷售','2026-10-05 15:39:28'),(327,10,4,'SALE',-430,'ORDER',10,'C108 COMIKET 現場銷售','2026-10-05 15:39:28'),(328,11,4,'SALE',-120,'ORDER',10,'C108 COMIKET 現場銷售','2026-10-05 15:39:28'),(329,12,4,'SALE',-110,'ORDER',10,'C108 COMIKET 現場銷售','2026-10-05 15:39:28'),(330,13,4,'SALE',-100,'ORDER',10,'C108 COMIKET 現場銷售','2026-10-05 15:39:28'),(331,14,4,'SALE',-95,'ORDER',10,'C108 COMIKET 現場銷售','2026-10-05 15:39:28'),(332,15,4,'SALE',-130,'ORDER',10,'C108 COMIKET 現場銷售','2026-10-05 15:39:28'),(333,16,4,'SALE',-50,'ORDER',10,'C108 COMIKET 現場銷售','2026-10-05 15:39:28'),(341,9,4,'TRANSFER_OUT',-280,'SHIPMENT',12,'C108 COMIKET 剩貨退回日本','2026-10-05 15:39:55'),(342,10,4,'TRANSFER_OUT',-170,'SHIPMENT',12,'C108 COMIKET 剩貨退回日本','2026-10-05 15:39:55'),(343,11,4,'TRANSFER_OUT',-60,'SHIPMENT',12,'C108 COMIKET 剩貨退回日本','2026-10-05 15:39:55'),(344,12,4,'TRANSFER_OUT',-70,'SHIPMENT',12,'C108 COMIKET 剩貨退回日本','2026-10-05 15:39:55'),(345,13,4,'TRANSFER_OUT',-80,'SHIPMENT',12,'C108 COMIKET 剩貨退回日本','2026-10-05 15:39:55'),(346,14,4,'TRANSFER_OUT',-85,'SHIPMENT',12,'C108 COMIKET 剩貨退回日本','2026-10-05 15:39:55'),(347,15,4,'TRANSFER_OUT',-50,'SHIPMENT',12,'C108 COMIKET 剩貨退回日本','2026-10-05 15:39:55'),(348,16,4,'TRANSFER_OUT',-10,'SHIPMENT',12,'C108 COMIKET 剩貨退回日本','2026-10-05 15:39:55'),(356,9,2,'TRANSFER_IN',280,'SHIPMENT',12,'C108 COMIKET 剩貨返回日本','2026-10-05 15:40:38'),(357,10,2,'TRANSFER_IN',170,'SHIPMENT',12,'C108 COMIKET 剩貨返回日本','2026-10-05 15:40:38'),(358,11,2,'TRANSFER_IN',60,'SHIPMENT',12,'C108 COMIKET 剩貨返回日本','2026-10-05 15:40:38'),(359,12,2,'TRANSFER_IN',70,'SHIPMENT',12,'C108 COMIKET 剩貨返回日本','2026-10-05 15:40:38'),(360,13,2,'TRANSFER_IN',80,'SHIPMENT',12,'C108 COMIKET 剩貨返回日本','2026-10-05 15:40:38'),(361,14,2,'TRANSFER_IN',85,'SHIPMENT',12,'C108 COMIKET 剩貨返回日本','2026-10-05 15:40:38'),(362,15,2,'TRANSFER_IN',50,'SHIPMENT',12,'C108 COMIKET 剩貨返回日本','2026-10-05 15:40:38'),(363,16,2,'TRANSFER_IN',10,'SHIPMENT',12,'C108 COMIKET 剩貨返回日本','2026-10-05 15:40:38'),(371,9,2,'TRANSFER_OUT',-280,'SHIPMENT',13,'C108 日本剩貨運往台灣（歷史資料修復）','2026-10-05 15:51:21'),(372,10,2,'TRANSFER_OUT',-170,'SHIPMENT',13,'C108 日本剩貨運往台灣（歷史資料修復）','2026-10-05 15:51:21'),(373,11,2,'TRANSFER_OUT',-60,'SHIPMENT',13,'C108 日本剩貨運往台灣（歷史資料修復）','2026-10-05 15:51:21'),(374,12,2,'TRANSFER_OUT',-70,'SHIPMENT',13,'C108 日本剩貨運往台灣（歷史資料修復）','2026-10-05 15:51:21'),(375,13,2,'TRANSFER_OUT',-80,'SHIPMENT',13,'C108 日本剩貨運往台灣（歷史資料修復）','2026-10-05 15:51:21'),(376,14,2,'TRANSFER_OUT',-85,'SHIPMENT',13,'C108 日本剩貨運往台灣（歷史資料修復）','2026-10-05 15:51:21'),(377,15,2,'TRANSFER_OUT',-50,'SHIPMENT',13,'C108 日本剩貨運往台灣（歷史資料修復）','2026-10-05 15:51:21'),(378,16,2,'TRANSFER_OUT',-10,'SHIPMENT',13,'C108 日本剩貨運往台灣（歷史資料修復）','2026-10-05 15:51:21'),(386,9,3,'TRANSFER_IN',280,'SHIPMENT',13,'C108 日本剩貨抵達台灣（歷史資料修復）','2026-10-05 15:51:26'),(387,10,3,'TRANSFER_IN',170,'SHIPMENT',13,'C108 日本剩貨抵達台灣（歷史資料修復）','2026-10-05 15:51:26'),(388,11,3,'TRANSFER_IN',60,'SHIPMENT',13,'C108 日本剩貨抵達台灣（歷史資料修復）','2026-10-05 15:51:26'),(389,12,3,'TRANSFER_IN',70,'SHIPMENT',13,'C108 日本剩貨抵達台灣（歷史資料修復）','2026-10-05 15:51:26'),(390,13,3,'TRANSFER_IN',80,'SHIPMENT',13,'C108 日本剩貨抵達台灣（歷史資料修復）','2026-10-05 15:51:26'),(391,14,3,'TRANSFER_IN',85,'SHIPMENT',13,'C108 日本剩貨抵達台灣（歷史資料修復）','2026-10-05 15:51:26'),(392,15,3,'TRANSFER_IN',50,'SHIPMENT',13,'C108 日本剩貨抵達台灣（歷史資料修復）','2026-10-05 15:51:26'),(393,16,3,'TRANSFER_IN',10,'SHIPMENT',13,'C108 日本剩貨抵達台灣（歷史資料修復）','2026-10-05 15:51:26'),(401,1,1,'TRANSFER_OUT',-1000,'SHIPMENT',1,'C107 中國第一批商品運往日本（歷史資料修復）','2026-10-05 15:53:27'),(402,2,1,'TRANSFER_OUT',-600,'SHIPMENT',1,'C107 中國第一批商品運往日本（歷史資料修復）','2026-10-05 15:53:27'),(403,3,1,'TRANSFER_OUT',-150,'SHIPMENT',1,'C107 中國第一批商品運往日本（歷史資料修復）','2026-10-05 15:53:27'),(404,4,1,'TRANSFER_OUT',-150,'SHIPMENT',1,'C107 中國第一批商品運往日本（歷史資料修復）','2026-10-05 15:53:27'),(405,5,1,'TRANSFER_OUT',-150,'SHIPMENT',1,'C107 中國第一批商品運往日本（歷史資料修復）','2026-10-05 15:53:27'),(406,6,1,'TRANSFER_OUT',-150,'SHIPMENT',1,'C107 中國第一批商品運往日本（歷史資料修復）','2026-10-05 15:53:27'),(407,7,1,'TRANSFER_OUT',-150,'SHIPMENT',1,'C107 中國第一批商品運往日本（歷史資料修復）','2026-10-05 15:53:27'),(408,8,1,'TRANSFER_OUT',-50,'SHIPMENT',1,'C107 中國第一批商品運往日本（歷史資料修復）','2026-10-05 15:53:27'),(416,1,2,'TRANSFER_IN',1000,'SHIPMENT',1,'C107 第一批商品抵達日本（歷史資料修復）','2026-10-05 15:53:30'),(417,2,2,'TRANSFER_IN',600,'SHIPMENT',1,'C107 第一批商品抵達日本（歷史資料修復）','2026-10-05 15:53:30'),(418,3,2,'TRANSFER_IN',150,'SHIPMENT',1,'C107 第一批商品抵達日本（歷史資料修復）','2026-10-05 15:53:30'),(419,4,2,'TRANSFER_IN',150,'SHIPMENT',1,'C107 第一批商品抵達日本（歷史資料修復）','2026-10-05 15:53:30'),(420,5,2,'TRANSFER_IN',150,'SHIPMENT',1,'C107 第一批商品抵達日本（歷史資料修復）','2026-10-05 15:53:30'),(421,6,2,'TRANSFER_IN',150,'SHIPMENT',1,'C107 第一批商品抵達日本（歷史資料修復）','2026-10-05 15:53:30'),(422,7,2,'TRANSFER_IN',150,'SHIPMENT',1,'C107 第一批商品抵達日本（歷史資料修復）','2026-10-05 15:53:30'),(423,8,2,'TRANSFER_IN',50,'SHIPMENT',1,'C107 第一批商品抵達日本（歷史資料修復）','2026-10-05 15:53:30');
/*!40000 ALTER TABLE `inventory_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locations`
--

DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations` (
  `location_id` bigint NOT NULL AUTO_INCREMENT,
  `location_name` varchar(150) NOT NULL,
  `country_code` char(2) NOT NULL,
  `location_type` varchar(30) NOT NULL,
  `address` varchar(500) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`location_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locations`
--

LOCK TABLES `locations` WRITE;
/*!40000 ALTER TABLE `locations` DISABLE KEYS */;
INSERT INTO `locations` VALUES (1,'中國工廠倉儲','CN','FACTORY',NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(2,'日本倉儲（畫師家）','JP','WAREHOUSE',NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(3,'台灣倉儲（代理人家）','TW','WAREHOUSE',NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(4,'COMIKET展場','JP','EVENT',NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(5,'FF展場','TW','EVENT',NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(6,'TICA展場','TW','EVENT',NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51');
/*!40000 ALTER TABLE `locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `permission_id` bigint NOT NULL AUTO_INCREMENT,
  `permission_code` varchar(100) NOT NULL,
  `permission_name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`permission_id`),
  UNIQUE KEY `permission_code_UNIQUE` (`permission_code`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'PRODUCT_VIEW','查看商品','查看商品與SKU資料','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(2,'PRODUCT_EDIT','編輯商品','新增或修改商品與SKU資料','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(3,'INVENTORY_VIEW','查看庫存','查看各地點庫存','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(4,'INVENTORY_ADJUST','調整庫存','進行庫存增加、減少或人工調整','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(5,'ORDER_VIEW','查看訂單','查看銷售訂單與訂單明細','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(6,'ORDER_CREATE','建立訂單','建立新的銷售訂單','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(7,'ORDER_EDIT','修改訂單','修改既有銷售訂單','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(8,'SHIPMENT_VIEW','查看物流','查看物流批次與物流狀態','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(9,'SHIPMENT_EDIT','編輯物流','建立或修改物流批次與物流歷程','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(10,'CUSTOMER_VIEW','查看顧客','查看顧客相關資料','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(11,'REPORT_VIEW','查看營運報表','查看銷售、庫存與物流報表','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(12,'ADMIN_VIEW','查看管理員與權限','查看管理員、角色與權限設定','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(13,'ADMIN_MANAGE','管理管理員與權限','新增、修改管理員、角色及權限','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_categories`
--

DROP TABLE IF EXISTS `product_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_categories` (
  `category_id` bigint NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name_UNIQUE` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_categories`
--

LOCK TABLES `product_categories` WRITE;
/*!40000 ALTER TABLE `product_categories` DISABLE KEYS */;
INSERT INTO `product_categories` VALUES (1,'新刊','同人誌或新刊本體','2026-10-03 21:30:51','2026-10-03 21:30:51'),(2,'套組','包含新刊與其他周邊的組合商品','2026-10-03 21:30:51','2026-10-03 21:30:51'),(3,'滑鼠墊','滑鼠墊類商品','2026-10-03 21:30:51','2026-10-03 21:30:51'),(4,'掛軸','掛軸類商品','2026-10-03 21:30:51','2026-10-03 21:30:51'),(5,'壓克力立牌','壓克力立牌類商品','2026-10-03 21:30:51','2026-10-03 21:30:51'),(6,'抱枕','抱枕類商品','2026-10-03 21:30:51','2026-10-03 21:30:51');
/*!40000 ALTER TABLE `product_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variants`
--

DROP TABLE IF EXISTS `product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variants` (
  `variant_id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `factory_id` bigint DEFAULT NULL,
  `sku` varchar(50) NOT NULL,
  `variant_name` varchar(100) NOT NULL,
  `manufacturing_cost` decimal(10,2) DEFAULT NULL,
  `default_price` decimal(10,2) DEFAULT NULL,
  `weight_grams` int DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`variant_id`),
  UNIQUE KEY `sku_UNIQUE` (`sku`),
  KEY `fk_product_variants_product_idx` (`product_id`),
  KEY `fk_product_variants_factory_idx` (`factory_id`),
  CONSTRAINT `fk_product_variants_factory` FOREIGN KEY (`factory_id`) REFERENCES `factories` (`factory_id`),
  CONSTRAINT `fk_product_variants_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `chk_product_variants_default_price` CHECK (((`default_price` is null) or (`default_price` >= 0))),
  CONSTRAINT `chk_product_variants_manufacturing_cost` CHECK (((`manufacturing_cost` is null) or (`manufacturing_cost` >= 0))),
  CONSTRAINT `chk_product_variants_weight` CHECK (((`weight_grams` is null) or (`weight_grams` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (1,1,1,'KYA-C107-BOOK','標準版',20.00,250.00,100,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(2,2,1,'KYA-C107-SET','標準套組',200.00,900.00,900,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(3,3,1,'KYA-C107-MOUSE-A','A版',200.00,700.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(4,3,1,'KYA-C107-MOUSE-B','B版',200.00,700.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(5,4,1,'KYA-C107-TAPESTRY-A','A版',200.00,700.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(6,4,1,'KYA-C107-TAPESTRY-B','B版',200.00,700.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(7,5,1,'KYA-C107-ACRYLIC','標準版',100.00,600.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(8,6,1,'KYA-C107-PILLOW','標準版',300.00,1000.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(9,7,1,'KYA-C108-BOOK','標準版',20.00,250.00,100,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(10,8,1,'KYA-C108-SET','標準套組',200.00,900.00,900,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(11,9,1,'KYA-C108-MOUSE-A','A版',200.00,700.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(12,9,1,'KYA-C108-MOUSE-B','B版',200.00,700.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(13,10,1,'KYA-C108-TAPESTRY-A','A版',200.00,700.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(14,10,1,'KYA-C108-TAPESTRY-B','B版',200.00,700.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(15,11,1,'KYA-C108-ACRYLIC','標準版',100.00,600.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20'),(16,12,1,'KYA-C108-PILLOW','標準版',300.00,1000.00,NULL,'ACTIVE','2026-10-03 21:45:20','2026-10-03 21:45:20');
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` bigint NOT NULL AUTO_INCREMENT,
  `artist_id` bigint NOT NULL,
  `category_id` bigint NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `description` text,
  `release_date` date DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  KEY `fk_products_artist_idx` (`artist_id`),
  KEY `fk_products_category_idx` (`category_id`),
  CONSTRAINT `fk_products_artist` FOREIGN KEY (`artist_id`) REFERENCES `artists` (`artist_id`),
  CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `product_categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,1,'C107 新刊','KYARORU C107 新刊',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(2,1,2,'C107 套組','KYARORU C107 套組',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(3,1,3,'C107 滑鼠墊','KYARORU C107 滑鼠墊',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(4,1,4,'C107 掛軸','KYARORU C107 掛軸',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(5,1,5,'C107 壓克力立牌','KYARORU C107 壓克力立牌',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(6,1,6,'C107 抱枕','KYARORU C107 抱枕',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(7,1,1,'C108 新刊','KYARORU C108 新刊',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(8,1,2,'C108 套組','KYARORU C108 套組',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(9,1,3,'C108 滑鼠墊','KYARORU C108 滑鼠墊',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(10,1,4,'C108 掛軸','KYARORU C108 掛軸',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(11,1,5,'C108 壓克力立牌','KYARORU C108 壓克力立牌',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05'),(12,1,6,'C108 抱枕','KYARORU C108 抱枕',NULL,'ACTIVE','2026-10-03 21:45:05','2026-10-03 21:45:05');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permissions`
--

DROP TABLE IF EXISTS `role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permissions` (
  `role_id` bigint NOT NULL,
  `permission_id` bigint NOT NULL,
  `assigned_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`role_id`,`permission_id`),
  KEY `fk_role_permissions_permission_idx` (`permission_id`),
  CONSTRAINT `fk_role_permissions_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`),
  CONSTRAINT `fk_role_permissions_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permissions`
--

LOCK TABLES `role_permissions` WRITE;
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
INSERT INTO `role_permissions` VALUES (1,1,'2026-10-05 15:42:51'),(1,2,'2026-10-05 15:42:51'),(1,3,'2026-10-05 15:42:51'),(1,4,'2026-10-05 15:42:51'),(1,5,'2026-10-05 15:42:51'),(1,6,'2026-10-05 15:42:51'),(1,7,'2026-10-05 15:42:51'),(1,8,'2026-10-05 15:42:51'),(1,9,'2026-10-05 15:42:51'),(1,10,'2026-10-05 15:42:51'),(1,11,'2026-10-05 15:42:51'),(1,12,'2026-10-05 15:42:51'),(1,13,'2026-10-05 15:42:51'),(2,1,'2026-10-05 15:42:58'),(2,2,'2026-10-05 15:42:58'),(2,3,'2026-10-05 15:42:58'),(2,4,'2026-10-05 15:42:58'),(2,5,'2026-10-05 15:42:58'),(2,6,'2026-10-05 15:42:58'),(2,7,'2026-10-05 15:42:58'),(2,8,'2026-10-05 15:42:58'),(2,9,'2026-10-05 15:42:58'),(2,10,'2026-10-05 15:42:58'),(2,11,'2026-10-05 15:42:58'),(3,1,'2026-10-05 15:43:02'),(3,3,'2026-10-05 15:43:02'),(3,4,'2026-10-05 15:43:02'),(3,5,'2026-10-05 15:43:02'),(3,6,'2026-10-05 15:43:02'),(3,7,'2026-10-05 15:43:02'),(3,8,'2026-10-05 15:43:02'),(3,9,'2026-10-05 15:43:02'),(4,1,'2026-10-05 15:43:07'),(4,3,'2026-10-05 15:43:07'),(4,4,'2026-10-05 15:43:07'),(4,8,'2026-10-05 15:43:07'),(4,9,'2026-10-05 15:43:07'),(5,1,'2026-10-05 15:43:12'),(5,3,'2026-10-05 15:43:12'),(5,5,'2026-10-05 15:43:12'),(5,6,'2026-10-05 15:43:12'),(6,1,'2026-10-05 15:43:15'),(6,3,'2026-10-05 15:43:15'),(6,5,'2026-10-05 15:43:15'),(6,6,'2026-10-05 15:43:15'),(6,7,'2026-10-05 15:43:15'),(6,8,'2026-10-05 15:43:15'),(6,10,'2026-10-05 15:43:15');
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` bigint NOT NULL AUTO_INCREMENT,
  `role_code` varchar(50) NOT NULL,
  `role_name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_code_UNIQUE` (`role_code`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'OWNER','系統負責人／老闆','擁有完整營運與系統管理權限','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(2,'TAIWAN_AGENT','台灣代理人','負責台灣商品、庫存、訂單與物流','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(3,'JAPAN_OPERATOR','日本營運人員','負責日本庫存、COMIKET與日本出貨相關作業','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(4,'INVENTORY_MANAGER','庫存物流管理','負責庫存異動與跨境物流管理','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(5,'EVENT_STAFF','展場販售人員','負責活動現場銷售與庫存查看','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(6,'CUSTOMER_SERVICE','網路訂單客服','負責官網與買動漫訂單、顧客與出貨查詢','ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_channels`
--

DROP TABLE IF EXISTS `sales_channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_channels` (
  `channel_id` bigint NOT NULL AUTO_INCREMENT,
  `channel_name` varchar(100) NOT NULL,
  `channel_type` varchar(20) NOT NULL,
  `country_code` char(2) DEFAULT NULL,
  `location_id` bigint DEFAULT NULL,
  `platform_fee_rate` decimal(5,2) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`channel_id`),
  UNIQUE KEY `channel_name_UNIQUE` (`channel_name`),
  KEY `fk_sales_channels_location_idx` (`location_id`),
  CONSTRAINT `fk_sales_channels_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`),
  CONSTRAINT `chk_sales_channels_fee_rate` CHECK (((`platform_fee_rate` is null) or (`platform_fee_rate` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_channels`
--

LOCK TABLES `sales_channels` WRITE;
/*!40000 ALTER TABLE `sales_channels` DISABLE KEYS */;
INSERT INTO `sales_channels` VALUES (1,'COMIKET','EVENT','JP',4,NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(2,'FF','EVENT','TW',5,NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(3,'TICA','EVENT','TW',6,NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(4,'官方網站','ONLINE',NULL,NULL,NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51'),(5,'買動漫','ONLINE','TW',NULL,NULL,'ACTIVE','2026-10-03 21:30:51','2026-10-03 21:30:51');
/*!40000 ALTER TABLE `sales_channels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_order_items`
--

DROP TABLE IF EXISTS `sales_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_order_items` (
  `order_item_id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `variant_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(12,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `fk_sales_order_items_order_idx` (`order_id`),
  KEY `fk_sales_order_items_variant_idx` (`variant_id`),
  CONSTRAINT `fk_sales_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `sales_orders` (`order_id`),
  CONSTRAINT `fk_sales_order_items_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`),
  CONSTRAINT `chk_sales_order_items_discount_amount` CHECK ((`discount_amount` >= 0)),
  CONSTRAINT `chk_sales_order_items_quantity` CHECK ((`quantity` > 0)),
  CONSTRAINT `chk_sales_order_items_subtotal` CHECK ((`subtotal` >= 0)),
  CONSTRAINT `chk_sales_order_items_unit_price` CHECK ((`unit_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_order_items`
--

LOCK TABLES `sales_order_items` WRITE;
/*!40000 ALTER TABLE `sales_order_items` DISABLE KEYS */;
INSERT INTO `sales_order_items` VALUES (1,1,1,650,1250.00,0.00,812500.00),(2,1,2,400,4500.00,0.00,1800000.00),(3,1,3,99,3500.00,0.00,346500.00),(4,1,4,79,3500.00,0.00,276500.00),(5,1,5,76,3500.00,0.00,266000.00),(6,1,6,78,3500.00,0.00,273000.00),(7,1,7,100,3000.00,0.00,300000.00),(8,1,8,45,5000.00,0.00,225000.00),(9,2,1,220,250.00,0.00,55000.00),(10,2,2,200,900.00,0.00,180000.00),(11,2,3,62,700.00,0.00,43400.00),(12,2,4,59,700.00,0.00,41300.00),(13,2,5,40,700.00,0.00,28000.00),(14,2,6,38,700.00,0.00,26600.00),(15,2,7,15,600.00,0.00,9000.00),(16,2,8,5,1000.00,0.00,5000.00),(17,3,1,2,250.00,0.00,500.00),(18,3,7,1,600.00,0.00,600.00),(19,4,3,1,700.00,0.00,700.00),(20,4,6,1,700.00,0.00,700.00),(21,5,1,1,250.00,0.00,250.00),(22,5,4,1,700.00,0.00,700.00),(23,5,5,1,700.00,0.00,700.00),(24,6,1,1,250.00,0.00,250.00),(25,6,7,1,600.00,0.00,600.00),(26,7,4,1,700.00,0.00,700.00),(27,7,5,1,700.00,0.00,700.00),(28,8,1,2,250.00,0.00,500.00),(29,8,3,1,700.00,0.00,700.00),(30,8,6,1,700.00,0.00,700.00),(31,9,1,124,250.00,0.00,31000.00),(32,9,3,34,700.00,0.00,23800.00),(33,9,4,29,700.00,0.00,20300.00),(34,9,5,37,700.00,0.00,25900.00),(35,9,6,18,700.00,0.00,12600.00),(36,9,7,17,600.00,0.00,10200.00),(37,10,9,720,1250.00,0.00,900000.00),(38,10,10,430,4500.00,0.00,1935000.00),(39,10,11,120,3500.00,0.00,420000.00),(40,10,12,110,3500.00,0.00,385000.00),(41,10,13,100,3500.00,0.00,350000.00),(42,10,14,95,3500.00,0.00,332500.00),(43,10,15,130,3000.00,0.00,390000.00),(44,10,16,50,5000.00,0.00,250000.00);
/*!40000 ALTER TABLE `sales_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_orders`
--

DROP TABLE IF EXISTS `sales_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_orders` (
  `order_id` bigint NOT NULL AUTO_INCREMENT,
  `order_number` varchar(50) NOT NULL,
  `customer_id` bigint DEFAULT NULL,
  `channel_id` bigint NOT NULL,
  `fulfillment_location_id` bigint NOT NULL,
  `order_date` datetime NOT NULL,
  `order_status` varchar(30) NOT NULL,
  `payment_status` varchar(30) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `shipping_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(12,2) NOT NULL,
  `currency` char(3) NOT NULL,
  `shipping_method` varchar(100) DEFAULT NULL,
  `tracking_number` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `order_number_UNIQUE` (`order_number`),
  KEY `fk_sales_orders_customer_idx` (`customer_id`),
  KEY `fk_sales_orders_channel_idx` (`channel_id`),
  KEY `fk_sales_orders_fulfillment_location_idx` (`fulfillment_location_id`),
  CONSTRAINT `fk_sales_orders_channel` FOREIGN KEY (`channel_id`) REFERENCES `sales_channels` (`channel_id`),
  CONSTRAINT `fk_sales_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `fk_sales_orders_fulfillment_location` FOREIGN KEY (`fulfillment_location_id`) REFERENCES `locations` (`location_id`),
  CONSTRAINT `chk_sales_orders_discount_amount` CHECK ((`discount_amount` >= 0)),
  CONSTRAINT `chk_sales_orders_shipping_fee` CHECK ((`shipping_fee` >= 0)),
  CONSTRAINT `chk_sales_orders_subtotal` CHECK ((`subtotal` >= 0)),
  CONSTRAINT `chk_sales_orders_total_amount` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_orders`
--

LOCK TABLES `sales_orders` WRITE;
/*!40000 ALTER TABLE `sales_orders` DISABLE KEYS */;
INSERT INTO `sales_orders` VALUES (1,'COMIKET-C107-DAY-001',NULL,1,4,'2026-10-03 23:01:12','COMPLETED','PAID',4299500.00,0.00,0.00,4299500.00,'JPY',NULL,NULL,'2026-10-03 23:01:12','2026-10-03 23:01:12'),(2,'FF-C107-DAY-001',NULL,2,5,'2026-10-05 14:55:49','COMPLETED','PAID',388300.00,0.00,0.00,388300.00,'TWD',NULL,NULL,'2026-10-05 14:55:49','2026-10-05 14:55:49'),(3,'WEB-C107-001',1,4,3,'2026-10-05 14:59:24','COMPLETED','PAID',1100.00,0.00,60.00,1160.00,'TWD','宅配',NULL,'2026-10-05 14:59:24','2026-10-05 14:59:24'),(4,'WEB-C107-002',2,4,3,'2026-10-05 14:59:43','COMPLETED','PAID',1400.00,0.00,60.00,1460.00,'TWD','超商取貨',NULL,'2026-10-05 14:59:43','2026-10-05 14:59:43'),(5,'WEB-C107-003',3,4,3,'2026-10-05 14:59:59','COMPLETED','PAID',1650.00,0.00,60.00,1710.00,'TWD','宅配',NULL,'2026-10-05 14:59:59','2026-10-05 14:59:59'),(6,'BA-C107-001',4,5,3,'2026-10-05 15:18:46','COMPLETED','PAID',850.00,0.00,60.00,910.00,'TWD','超商取貨',NULL,'2026-10-05 15:18:46','2026-10-05 15:18:46'),(7,'BA-C107-002',5,5,3,'2026-10-05 15:18:51','COMPLETED','PAID',1400.00,0.00,60.00,1460.00,'TWD','超商取貨',NULL,'2026-10-05 15:18:51','2026-10-05 15:18:51'),(8,'BA-C107-003',6,5,3,'2026-10-05 15:18:56','COMPLETED','PAID',1900.00,0.00,60.00,1960.00,'TWD','宅配',NULL,'2026-10-05 15:18:56','2026-10-05 15:18:56'),(9,'TICA-C107-DAY-001',NULL,3,6,'2026-10-05 15:32:48','COMPLETED','PAID',123800.00,0.00,0.00,123800.00,'TWD',NULL,NULL,'2026-10-05 15:32:48','2026-10-05 15:32:48'),(10,'COMIKET-C108-DAY-001',NULL,1,4,'2026-10-05 15:39:19','COMPLETED','PAID',4962500.00,0.00,0.00,4962500.00,'JPY',NULL,NULL,'2026-10-05 15:39:19','2026-10-05 15:39:19');
/*!40000 ALTER TABLE `sales_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipment_items`
--

DROP TABLE IF EXISTS `shipment_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipment_items` (
  `shipment_item_id` bigint NOT NULL AUTO_INCREMENT,
  `shipment_id` bigint NOT NULL,
  `variant_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`shipment_item_id`),
  KEY `fk_shipment_items_variant_idx` (`variant_id`),
  KEY `fk_shipment_items_shipment` (`shipment_id`),
  CONSTRAINT `fk_shipment_items_shipment` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`shipment_id`),
  CONSTRAINT `fk_shipment_items_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`),
  CONSTRAINT `chk_shipment_items_quantity` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=155 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipment_items`
--

LOCK TABLES `shipment_items` WRITE;
/*!40000 ALTER TABLE `shipment_items` DISABLE KEYS */;
INSERT INTO `shipment_items` VALUES (20,2,1,1000),(21,2,2,600),(22,2,3,150),(23,2,4,150),(24,2,5,150),(25,2,6,150),(26,2,7,150),(27,2,8,50),(35,3,1,350),(36,3,2,200),(37,3,3,51),(38,3,4,71),(39,3,5,74),(40,3,6,72),(41,3,7,50),(42,3,8,5),(50,4,1,350),(51,4,2,200),(52,4,3,51),(53,4,4,71),(54,4,5,74),(55,4,6,72),(56,4,7,50),(57,4,8,5),(65,5,3,50),(66,5,4,50),(67,5,5,50),(68,5,6,50),(69,5,7,50),(72,6,1,300),(73,6,2,200),(74,6,3,101),(75,6,4,121),(76,6,5,124),(77,6,6,122),(78,6,7,100),(79,6,8,5),(80,7,1,80),(81,7,3,39),(82,7,4,62),(83,7,5,84),(84,7,6,84),(85,7,7,85),(87,8,1,124),(88,8,3,37),(89,8,4,60),(90,8,5,82),(91,8,6,82),(92,8,7,83),(94,9,3,3),(95,9,4,31),(96,9,5,45),(97,9,6,64),(98,9,7,66),(101,10,9,1000),(102,10,10,600),(103,10,11,180),(104,10,12,180),(105,10,13,180),(106,10,14,180),(107,10,15,180),(108,10,16,60),(109,11,9,1000),(110,11,10,600),(111,11,11,180),(112,11,12,180),(113,11,13,180),(114,11,14,180),(115,11,15,180),(116,11,16,60),(124,12,9,280),(125,12,10,170),(126,12,11,60),(127,12,12,70),(128,12,13,80),(129,12,14,85),(130,12,15,50),(131,12,16,10),(139,13,9,280),(140,13,10,170),(141,13,11,60),(142,13,12,70),(143,13,13,80),(144,13,14,85),(145,13,15,50),(146,13,16,10),(147,1,1,1000),(148,1,2,600),(149,1,3,150),(150,1,4,150),(151,1,5,150),(152,1,6,150),(153,1,7,150),(154,1,8,50);
/*!40000 ALTER TABLE `shipment_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipment_tracking`
--

DROP TABLE IF EXISTS `shipment_tracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipment_tracking` (
  `tracking_event_id` bigint NOT NULL AUTO_INCREMENT,
  `shipment_id` bigint NOT NULL,
  `status` varchar(30) NOT NULL,
  `location_description` varchar(200) DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `event_time` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`tracking_event_id`),
  KEY `fk_shipment_tracking_shipment_idx` (`shipment_id`),
  CONSTRAINT `fk_shipment_tracking_shipment` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`shipment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipment_tracking`
--

LOCK TABLES `shipment_tracking` WRITE;
/*!40000 ALTER TABLE `shipment_tracking` DISABLE KEYS */;
INSERT INTO `shipment_tracking` VALUES (1,2,'PICKED_UP','日本倉儲（畫師家）','C107 COMIKET 販售商品開始搬運','2026-10-03 22:19:38','2026-10-03 22:19:38'),(2,2,'LOCAL_DELIVERY','日本國內','商品運送至 COMIKET 展場','2026-10-03 22:19:38','2026-10-03 22:19:38'),(3,2,'DELIVERED','COMIKET展場','商品已抵達展場並完成備貨','2026-10-03 22:19:38','2026-10-03 22:19:38'),(4,4,'PICKED_UP','日本倉儲','C107 日本剩餘商品完成取貨','2026-10-05 14:41:45','2026-10-05 14:41:45'),(5,4,'INTERNATIONAL_TRANSIT','日本 → 台灣','國際運輸中','2026-10-05 14:41:45','2026-10-05 14:41:45'),(6,4,'CUSTOMS_CLEARANCE','台灣海關','商品進行進口清關','2026-10-05 14:41:45','2026-10-05 14:41:45'),(7,4,'CUSTOMS_RELEASED','台灣海關','商品完成清關','2026-10-05 14:41:45','2026-10-05 14:41:45'),(8,4,'LOCAL_DELIVERY','台灣','台灣本地配送中','2026-10-05 14:41:45','2026-10-05 14:41:45'),(9,4,'DELIVERED','台灣倉儲（代理人家）','商品抵達台灣倉並完成入庫','2026-10-05 14:41:45','2026-10-05 14:41:45'),(10,13,'PICKED_UP','日本倉儲（畫師家）','C108 日本剩貨完成取貨','2026-10-05 15:51:29','2026-10-05 15:51:29'),(11,13,'INTERNATIONAL_TRANSIT','日本 → 台灣','國際運輸中','2026-10-05 15:51:29','2026-10-05 15:51:29'),(12,13,'CUSTOMS_CLEARANCE','台灣海關','進行進口清關','2026-10-05 15:51:29','2026-10-05 15:51:29'),(13,13,'DELIVERED','台灣倉儲（代理人家）','C108 商品抵達台灣並完成入庫','2026-10-05 15:51:29','2026-10-05 15:51:29'),(14,1,'PICKED_UP','中國工廠倉儲','C107 第一批商品完成取貨','2026-10-05 15:53:35','2026-10-05 15:53:35'),(15,1,'INTERNATIONAL_TRANSIT','中國 → 日本','國際運輸中','2026-10-05 15:53:35','2026-10-05 15:53:35'),(16,1,'CUSTOMS_CLEARANCE','日本海關','商品進行進口清關','2026-10-05 15:53:35','2026-10-05 15:53:35'),(17,1,'DELIVERED','日本倉儲（畫師家）','商品抵達日本並完成入庫','2026-10-05 15:53:35','2026-10-05 15:53:35');
/*!40000 ALTER TABLE `shipment_tracking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipments`
--

DROP TABLE IF EXISTS `shipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipments` (
  `shipment_id` bigint NOT NULL AUTO_INCREMENT,
  `shipment_number` varchar(50) NOT NULL,
  `origin_location_id` bigint NOT NULL,
  `destination_location_id` bigint NOT NULL,
  `carrier_name` varchar(100) DEFAULT NULL,
  `tracking_number` varchar(150) DEFAULT NULL,
  `status` varchar(30) NOT NULL,
  `shipping_cost` decimal(12,2) NOT NULL DEFAULT '0.00',
  `customs_duty` decimal(12,2) NOT NULL DEFAULT '0.00',
  `other_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `currency` char(3) NOT NULL,
  `shipped_at` datetime DEFAULT NULL,
  `estimated_arrival_at` datetime DEFAULT NULL,
  `arrived_at` datetime DEFAULT NULL,
  `note` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`shipment_id`),
  UNIQUE KEY `shipment_number_UNIQUE` (`shipment_number`),
  KEY `fk_shipments_origin_idx` (`origin_location_id`),
  KEY `fk_shipments_destination_idx` (`destination_location_id`),
  CONSTRAINT `fk_shipments_destination` FOREIGN KEY (`destination_location_id`) REFERENCES `locations` (`location_id`),
  CONSTRAINT `fk_shipments_origin` FOREIGN KEY (`origin_location_id`) REFERENCES `locations` (`location_id`),
  CONSTRAINT `chk_shipments_customs_duty` CHECK ((`customs_duty` >= 0)),
  CONSTRAINT `chk_shipments_other_fee` CHECK ((`other_fee` >= 0)),
  CONSTRAINT `chk_shipments_shipping_cost` CHECK ((`shipping_cost` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipments`
--

LOCK TABLES `shipments` WRITE;
/*!40000 ALTER TABLE `shipments` DISABLE KEYS */;
INSERT INTO `shipments` VALUES (1,'SHP-C107-CN-JP-001',1,2,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'CNY',NULL,NULL,NULL,'C107 第一批商品由中國工廠運送至日本，供 COMIKET 販售','2026-10-03 21:56:52','2026-10-03 21:56:52'),(2,'SHP-C107-JP-COMIKET-001',2,4,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'JPY','2026-10-03 22:17:38',NULL,'2026-10-03 22:17:38','C107 商品由日本倉儲移至 COMIKET 展場','2026-10-03 22:17:38','2026-10-03 22:17:38'),(3,'SHP-C107-COMIKET-JP-001',4,2,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'JPY','2026-10-05 14:33:49',NULL,'2026-10-05 14:33:49','C107 COMIKET 展後剩餘商品退回日本倉儲','2026-10-05 14:33:49','2026-10-05 14:33:49'),(4,'SHP-C107-JP-TW-001',2,3,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'JPY','2026-10-05 14:40:33',NULL,'2026-10-05 14:40:33','C107 COMIKET 展後日本剩餘商品轉運至台灣','2026-10-05 14:40:33','2026-10-05 14:40:33'),(5,'SHP-C107-CN-TW-001',1,3,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'CNY','2026-10-05 14:42:50',NULL,'2026-10-05 14:42:50','C107 中國工廠剩餘商品補運台灣','2026-10-05 14:42:50','2026-10-05 14:42:50'),(6,'SHP-C107-TW-FF-001',3,5,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'TWD','2026-10-05 14:53:46',NULL,'2026-10-05 14:53:46','C107 商品由台灣倉配貨至 FF 展場','2026-10-05 14:53:46','2026-10-05 14:53:46'),(7,'SHP-C107-FF-TW-001',5,3,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'TWD','2026-10-05 14:57:26',NULL,'2026-10-05 14:57:26','C107 FF 展後剩餘商品退回台灣倉','2026-10-05 14:57:26','2026-10-05 14:57:26'),(8,'SHP-C107-TW-TICA-001',3,6,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'TWD','2026-10-05 15:31:54',NULL,'2026-10-05 15:31:54','C107 商品由台灣倉配貨至 TICA 展場','2026-10-05 15:31:54','2026-10-05 15:31:54'),(9,'SHP-C107-TICA-TW-001',6,3,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'TWD','2026-10-05 15:33:25',NULL,'2026-10-05 15:33:25','C107 TICA 展後剩餘商品退回台灣倉','2026-10-05 15:33:25','2026-10-05 15:33:25'),(10,'SHP-C108-CN-JP-001',1,2,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'CNY','2026-10-05 15:35:47',NULL,'2026-10-05 15:35:47','C108 第一批商品中國運往日本','2026-10-05 15:35:47','2026-10-05 15:35:47'),(11,'SHP-C108-JP-COMIKET-001',2,4,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'JPY','2026-10-05 15:38:17',NULL,'2026-10-05 15:38:17','C108 日本倉商品移至 COMIKET 展場','2026-10-05 15:38:17','2026-10-05 15:38:17'),(12,'SHP-C108-COMIKET-JP-001',4,2,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'JPY','2026-10-05 15:39:48',NULL,'2026-10-05 15:39:48','C108 COMIKET 展後剩貨返回日本倉','2026-10-05 15:39:48','2026-10-05 15:39:48'),(13,'SHP-C108-JP-TW-001',2,3,NULL,NULL,'DELIVERED',0.00,0.00,0.00,'JPY','2026-10-05 15:40:48',NULL,'2026-10-05 15:40:48','C108 COMIKET 展後日本剩貨運往台灣','2026-10-05 15:40:48','2026-10-05 15:40:48');
/*!40000 ALTER TABLE `shipments` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-05 16:53:18
UPDATE admins SET password_hash='$2y$10$wvSAtEPmB/v08nGtoYXxDuJXS2VGOVDzbsBwgqULuLs7NDasD5LsW' WHERE username='owner';
UPDATE admins SET password_hash='$2y$10$wvSAtEPmB/v08nGtoYXxDuJXS2VGOVDzbsBwgqULuLs7NDasD5LsW' WHERE username='event_staff';
UPDATE sales_channels SET platform_fee_rate = 5.00 WHERE channel_id = 5;