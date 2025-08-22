CREATE DATABASE  IF NOT EXISTS `ecommerce` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ecommerce`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce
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
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `added_on` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`User_id`),
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (1,1,5,2,'2025-08-16 13:30:13'),(2,2,10,1,'2025-08-16 13:30:13'),(3,3,15,3,'2025-08-16 13:30:13'),(4,4,20,1,'2025-08-16 13:30:13'),(5,5,25,4,'2025-08-16 13:30:13'),(6,6,30,2,'2025-08-16 13:30:13'),(7,7,35,1,'2025-08-16 13:30:13'),(8,8,40,3,'2025-08-16 13:30:13'),(9,9,45,5,'2025-08-16 13:30:13'),(10,10,50,2,'2025-08-16 13:30:13'),(11,11,4,1,'2025-08-16 13:30:13'),(12,12,8,2,'2025-08-16 13:30:13'),(13,13,12,4,'2025-08-16 13:30:13'),(14,14,16,3,'2025-08-16 13:30:13'),(15,15,20,1,'2025-08-16 13:30:13'),(16,16,24,5,'2025-08-16 13:30:13'),(17,17,28,2,'2025-08-16 13:30:13'),(18,18,32,4,'2025-08-16 13:30:13'),(19,19,36,1,'2025-08-16 13:30:13'),(20,20,40,3,'2025-08-16 13:30:13'),(21,21,2,2,'2025-08-16 13:30:13'),(22,22,6,1,'2025-08-16 13:30:13'),(23,23,10,5,'2025-08-16 13:30:13'),(24,24,14,3,'2025-08-16 13:30:13'),(25,25,18,2,'2025-08-16 13:30:13'),(26,26,22,1,'2025-08-16 13:30:13'),(27,27,26,4,'2025-08-16 13:30:13'),(28,28,30,3,'2025-08-16 13:30:13'),(29,29,34,2,'2025-08-16 13:30:13'),(30,30,38,1,'2025-08-16 13:30:13'),(31,31,42,5,'2025-08-16 13:30:13'),(32,32,46,3,'2025-08-16 13:30:13'),(33,33,50,4,'2025-08-16 13:30:13'),(34,34,1,2,'2025-08-16 13:30:13'),(35,35,5,1,'2025-08-16 13:30:13'),(36,36,9,2,'2025-08-16 13:30:13'),(37,37,13,5,'2025-08-16 13:30:13'),(38,38,17,3,'2025-08-16 13:30:13'),(39,39,21,4,'2025-08-16 13:30:13'),(40,40,25,1,'2025-08-16 13:30:13'),(41,41,29,2,'2025-08-16 13:30:13'),(42,42,33,3,'2025-08-16 13:30:13'),(43,43,37,1,'2025-08-16 13:30:13'),(44,44,41,2,'2025-08-16 13:30:13'),(45,45,45,5,'2025-08-16 13:30:13'),(46,46,49,4,'2025-08-16 13:30:13'),(47,47,3,1,'2025-08-16 13:30:13'),(48,48,7,2,'2025-08-16 13:30:13'),(49,49,11,3,'2025-08-16 13:30:13'),(50,50,15,5,'2025-08-16 13:30:13');
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `Category_id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`Category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Electronics','Smartphones, laptops, headphones, and other electronic gadgets'),(2,'Clothing','Men, women, and kids fashion including ethnic and western wear'),(3,'Groceries','Daily essentials, packaged food, fruits, and vegetables'),(4,'Home Appliances','Kitchen appliances, washing machines, refrigerators, and more'),(5,'Books','Fiction, non-fiction, academic, and children books'),(6,'Sports & Fitness','Gym equipment, sportswear, outdoor games, and accessories'),(7,'Beauty & Personal Care','Skincare, haircare, cosmetics, and grooming products'),(8,'Toys & Games','Educational toys, board games, and outdoor play items'),(9,'Furniture','Sofas, beds, dining tables, and home décor'),(10,'Automotive','Car and bike accessories, tools, and spare parts');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discounts`
--

DROP TABLE IF EXISTS `discounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discounts` (
  `discount_id` int NOT NULL,
  `code` varchar(20) DEFAULT NULL,
  `discount_percent` decimal(5,2) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  PRIMARY KEY (`discount_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discounts`
--

LOCK TABLES `discounts` WRITE;
/*!40000 ALTER TABLE `discounts` DISABLE KEYS */;
INSERT INTO `discounts` VALUES (1,'SAVE10',10.00,'2025-01-15'),(2,'OFF15',15.00,'2025-02-20'),(3,'WELCOME20',20.00,'2025-03-10'),(4,'FEST25',25.00,'2025-04-05'),(5,'DIWALI30',30.00,'2025-11-01'),(6,'NEWYEAR35',35.00,'2025-12-31'),(7,'SUMMER40',40.00,'2025-05-15'),(8,'WINTER45',45.00,'2025-07-20'),(9,'SPRING50',50.00,'2025-08-10'),(10,'SHOP5',5.00,'2025-02-28'),(11,'EXTRA12',12.00,'2025-03-12'),(12,'OFFER18',18.00,'2025-06-22'),(13,'SALE22',22.00,'2025-07-25'),(14,'MEGA28',28.00,'2025-08-30'),(15,'SUPER32',32.00,'2025-09-10'),(16,'HAPPY38',38.00,'2025-10-15'),(17,'DEAL42',42.00,'2025-11-20'),(18,'BEST48',48.00,'2025-12-25'),(19,'BONUS8',8.00,'2025-01-05'),(20,'EXTRA14',14.00,'2025-02-18'),(21,'OFFER19',19.00,'2025-03-20'),(22,'SAVE23',23.00,'2025-04-12'),(23,'DISCOUNT27',27.00,'2025-05-28'),(24,'PROMO31',31.00,'2025-06-30'),(25,'FESTIVAL36',36.00,'2025-07-14'),(26,'BIG40',40.00,'2025-08-18'),(27,'WOW44',44.00,'2025-09-25'),(28,'SUPER49',49.00,'2025-10-30'),(29,'NEW5',5.00,'2025-01-22'),(30,'TRY11',11.00,'2025-02-14'),(31,'JOIN16',16.00,'2025-03-29'),(32,'FIRST21',21.00,'2025-04-25'),(33,'HIT26',26.00,'2025-05-10'),(34,'FLASH30',30.00,'2025-06-15'),(35,'HOT35',35.00,'2025-07-05'),(36,'DEAL39',39.00,'2025-08-11'),(37,'MEGA43',43.00,'2025-09-09'),(38,'FEST47',47.00,'2025-10-01'),(39,'SUPER50',50.00,'2025-11-11'),(40,'SHOP7',7.00,'2025-12-19'),(41,'SAVE13',13.00,'2025-01-27'),(42,'OFFER17',17.00,'2025-02-24'),(43,'SALE24',24.00,'2025-03-15'),(44,'MEGA29',29.00,'2025-04-28'),(45,'SUPER34',34.00,'2025-05-17'),(46,'HAPPY37',37.00,'2025-06-07'),(47,'BEST41',41.00,'2025-07-19'),(48,'OFFER46',46.00,'2025-08-22'),(49,'BONUS9',9.00,'2025-09-13'),(50,'DISCOUNT20',20.00,'2025-10-27');
/*!40000 ALTER TABLE `discounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `order_item_id` int NOT NULL,
  `order_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_item_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `order_item_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES (1,1,3,2,499.00),(2,1,7,1,1299.00),(3,2,10,1,1599.00),(4,2,12,2,299.00),(5,3,15,1,1200.00),(6,3,18,3,199.00),(7,4,20,2,750.00),(8,5,22,1,999.00),(9,5,25,4,150.00),(10,6,28,2,349.00),(11,7,30,1,499.00),(12,7,32,2,699.00),(13,8,34,1,1299.00),(14,8,36,3,249.00),(15,9,38,2,399.00),(16,10,40,1,1750.00),(17,10,42,5,99.00),(18,11,44,2,499.00),(19,12,46,1,899.00),(20,12,48,3,250.00),(21,13,50,2,650.00),(22,14,2,1,1200.00),(23,15,4,4,150.00),(24,15,6,2,699.00),(25,16,8,1,999.00),(26,17,11,3,249.00),(27,18,13,2,350.00),(28,19,16,1,1199.00),(29,20,19,2,499.00),(30,21,21,1,1299.00),(31,22,23,2,250.00),(32,23,26,3,199.00),(33,24,29,1,899.00),(34,25,31,2,499.00),(35,26,33,1,1599.00),(36,27,35,3,199.00),(37,28,37,1,1299.00),(38,29,39,2,350.00),(39,30,41,1,1200.00),(40,31,43,2,499.00),(41,32,45,1,999.00),(42,33,47,2,699.00),(43,34,49,3,249.00),(44,35,1,2,399.00),(45,36,5,1,1750.00),(46,37,9,5,99.00),(47,38,14,2,650.00),(48,39,17,1,899.00),(49,40,24,3,250.00),(50,41,27,2,1200.00);
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `ReduceStockAfterOrder` AFTER INSERT ON `order_item` FOR EACH ROW BEGIN
    UPDATE Products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`User_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'2025-08-16 13:17:58','Pending'),(2,5,'2025-08-16 13:17:58','Shipped'),(3,8,'2025-08-16 13:17:58','Delivered'),(4,12,'2025-08-16 13:17:58','Cancelled'),(5,15,'2025-08-16 13:17:58','Delivered'),(6,18,'2025-08-16 13:17:58','Pending'),(7,20,'2025-08-16 13:17:58','Shipped'),(8,22,'2025-08-16 13:17:58','Delivered'),(9,25,'2025-08-16 13:17:58','Pending'),(10,28,'2025-08-16 13:17:58','Delivered'),(11,30,'2025-08-16 13:17:58','Shipped'),(12,32,'2025-08-16 13:17:58','Delivered'),(13,35,'2025-08-16 13:17:58','Pending'),(14,38,'2025-08-16 13:17:58','Cancelled'),(15,40,'2025-08-16 13:17:58','Delivered'),(16,42,'2025-08-16 13:17:58','Shipped'),(17,45,'2025-08-16 13:17:58','Delivered'),(18,47,'2025-08-16 13:17:58','Pending'),(19,49,'2025-08-16 13:17:58','Shipped'),(20,50,'2025-08-16 13:17:58','Delivered'),(21,2,'2025-08-16 13:17:58','Pending'),(22,3,'2025-08-16 13:17:58','Delivered'),(23,4,'2025-08-16 13:17:58','Shipped'),(24,6,'2025-08-16 13:17:58','Cancelled'),(25,7,'2025-08-16 13:17:58','Delivered'),(26,9,'2025-08-16 13:17:58','Shipped'),(27,10,'2025-08-16 13:17:58','Pending'),(28,11,'2025-08-16 13:17:58','Delivered'),(29,13,'2025-08-16 13:17:58','Shipped'),(30,14,'2025-08-16 13:17:58','Delivered'),(31,16,'2025-08-16 13:17:58','Cancelled'),(32,17,'2025-08-16 13:17:58','Delivered'),(33,19,'2025-08-16 13:17:58','Pending'),(34,21,'2025-08-16 13:17:58','Delivered'),(35,23,'2025-08-16 13:17:58','Shipped'),(36,24,'2025-08-16 13:17:58','Delivered'),(37,26,'2025-08-16 13:17:58','Pending'),(38,27,'2025-08-16 13:17:58','Shipped'),(39,29,'2025-08-16 13:17:58','Delivered'),(40,31,'2025-08-16 13:17:58','Cancelled'),(41,33,'2025-08-16 13:17:58','Delivered'),(42,34,'2025-08-16 13:17:58','Shipped'),(43,36,'2025-08-16 13:17:58','Delivered'),(44,37,'2025-08-16 13:17:58','Pending'),(45,39,'2025-08-16 13:17:58','Delivered'),(46,41,'2025-08-16 13:17:58','Shipped'),(47,43,'2025-08-16 13:17:58','Cancelled'),(48,44,'2025-08-16 13:17:58','Delivered'),(49,46,'2025-08-16 13:17:58','Pending'),(50,48,'2025-08-16 13:17:58','Shipped');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `RestoreStockOnCancel` AFTER UPDATE ON `orders` FOR EACH ROW BEGIN
    IF NEW.status = 'Cancelled' AND OLD.status <> 'Cancelled' THEN
        UPDATE Products p
        JOIN Order_Items oi ON p.product_id = oi.product_id
        SET p.stock = p.stock + oi.quantity
        WHERE oi.order_id = NEW.order_id;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL,
  `order_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `method` varchar(20) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `payment_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,1798.00,'UPI','Success','2025-08-16 13:20:03'),(2,2,2198.00,'Card','Success','2025-08-16 13:20:03'),(3,3,1797.00,'UPI','Pending','2025-08-16 13:20:03'),(4,4,1500.00,'COD','Failed','2025-08-16 13:20:03'),(5,5,1599.00,'UPI','Success','2025-08-16 13:20:03'),(6,6,698.00,'Card','Success','2025-08-16 13:20:03'),(7,7,1198.00,'UPI','Pending','2025-08-16 13:20:03'),(8,8,2046.00,'Card','Success','2025-08-16 13:20:03'),(9,9,798.00,'COD','Success','2025-08-16 13:20:03'),(10,10,2245.00,'UPI','Success','2025-08-16 13:20:03'),(11,11,998.00,'Card','Pending','2025-08-16 13:20:03'),(12,12,1649.00,'UPI','Success','2025-08-16 13:20:03'),(13,13,699.00,'UPI','Failed','2025-08-16 13:20:03'),(14,14,1200.00,'COD','Success','2025-08-16 13:20:03'),(15,15,2196.00,'Card','Success','2025-08-16 13:20:03'),(16,16,999.00,'UPI','Pending','2025-08-16 13:20:03'),(17,17,747.00,'Card','Success','2025-08-16 13:20:03'),(18,18,1199.00,'UPI','Success','2025-08-16 13:20:03'),(19,19,998.00,'COD','Success','2025-08-16 13:20:03'),(20,20,1299.00,'Card','Success','2025-08-16 13:20:03'),(21,21,650.00,'UPI','Success','2025-08-16 13:20:03'),(22,22,1200.00,'COD','Success','2025-08-16 13:20:03'),(23,23,600.00,'UPI','Pending','2025-08-16 13:20:03'),(24,24,999.00,'Card','Success','2025-08-16 13:20:03'),(25,25,747.00,'UPI','Success','2025-08-16 13:20:03'),(26,26,1199.00,'COD','Failed','2025-08-16 13:20:03'),(27,27,998.00,'UPI','Success','2025-08-16 13:20:03'),(28,28,1299.00,'Card','Success','2025-08-16 13:20:03'),(29,29,700.00,'UPI','Pending','2025-08-16 13:20:03'),(30,30,1200.00,'UPI','Success','2025-08-16 13:20:03'),(31,31,998.00,'COD','Success','2025-08-16 13:20:03'),(32,32,1699.00,'Card','Success','2025-08-16 13:20:03'),(33,33,1197.00,'UPI','Success','2025-08-16 13:20:03'),(34,34,998.00,'Card','Failed','2025-08-16 13:20:03'),(35,35,1799.00,'COD','Success','2025-08-16 13:20:03'),(36,36,495.00,'UPI','Success','2025-08-16 13:20:03'),(37,37,650.00,'Card','Pending','2025-08-16 13:20:03'),(38,38,899.00,'UPI','Success','2025-08-16 13:20:03'),(39,39,250.00,'COD','Success','2025-08-16 13:20:03'),(40,40,1200.00,'Card','Success','2025-08-16 13:20:03'),(41,41,998.00,'UPI','Pending','2025-08-16 13:20:03'),(42,42,1398.00,'UPI','Success','2025-08-16 13:20:03'),(43,43,747.00,'Card','Success','2025-08-16 13:20:03'),(44,44,1500.00,'COD','Failed','2025-08-16 13:20:03'),(45,45,999.00,'UPI','Success','2025-08-16 13:20:03'),(46,46,747.00,'Card','Success','2025-08-16 13:20:03'),(47,47,1299.00,'UPI','Success','2025-08-16 13:20:03'),(48,48,899.00,'COD','Pending','2025-08-16 13:20:03'),(49,49,750.00,'UPI','Success','2025-08-16 13:20:03'),(50,50,1200.00,'Card','Success','2025-08-16 13:20:03');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `UpdateOrderStatusOnPayment` AFTER INSERT ON `payments` FOR EACH ROW BEGIN
    UPDATE Orders
    SET status = 'Paid'
    WHERE order_id = NEW.order_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`Category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Samsung Galaxy S23',1,69999.00,25,'2025-08-16 12:57:07'),(2,'Apple iPhone 14',1,79999.00,15,'2025-08-16 12:57:07'),(3,'Sony WH-1000XM5 Headphones',1,29999.00,30,'2025-08-16 12:57:07'),(4,'Dell Inspiron Laptop',1,55999.00,10,'2025-08-16 12:57:07'),(5,'Logitech Wireless Mouse',1,1299.00,50,'2025-08-16 12:57:07'),(6,'Men T-Shirt',2,599.00,100,'2025-08-16 12:57:07'),(7,'Women Kurti',2,1299.00,80,'2025-08-16 12:57:07'),(8,'Kids Jeans',2,899.00,60,'2025-08-16 12:57:07'),(9,'Leather Jacket',2,3999.00,20,'2025-08-16 12:57:07'),(10,'Formal Shirt',2,1299.00,40,'2025-08-16 12:57:07'),(11,'Basmati Rice 5kg',3,499.00,200,'2025-08-16 12:57:07'),(12,'Amul Milk 1L',3,60.00,500,'2025-08-16 12:57:07'),(13,'Tata Salt 1kg',3,25.00,400,'2025-08-16 12:57:07'),(14,'Fortune Sunflower Oil 1L',3,160.00,300,'2025-08-16 12:57:07'),(15,'Maggi Noodles Pack of 12',3,150.00,250,'2025-08-16 12:57:07'),(16,'LG Refrigerator 260L',4,22999.00,10,'2025-08-16 12:57:07'),(17,'Samsung Washing Machine',4,18999.00,8,'2025-08-16 12:57:07'),(18,'Prestige Mixer Grinder',4,4999.00,25,'2025-08-16 12:57:07'),(19,'Philips Induction Stove',4,2999.00,40,'2025-08-16 12:57:07'),(20,'Bajaj Electric Kettle',4,1499.00,30,'2025-08-16 12:57:07'),(21,'Harry Potter Box Set',5,3999.00,15,'2025-08-16 12:57:07'),(22,'Wings of Fire',5,499.00,30,'2025-08-16 12:57:07'),(23,'Think Like a Monk',5,349.00,25,'2025-08-16 12:57:07'),(24,'Atomic Habits',5,499.00,35,'2025-08-16 12:57:07'),(25,'NCERT Class 10 Math Book',5,200.00,50,'2025-08-16 12:57:07'),(26,'Cricket Bat',6,1499.00,60,'2025-08-16 12:57:07'),(27,'Football',6,899.00,40,'2025-08-16 12:57:07'),(28,'Yoga Mat',6,699.00,80,'2025-08-16 12:57:07'),(29,'Dumbbell Set 10kg',6,2499.00,25,'2025-08-16 12:57:07'),(30,'Skipping Rope',6,299.00,100,'2025-08-16 12:57:07'),(31,'Lakme Face Cream',7,299.00,120,'2025-08-16 12:57:07'),(32,'Dove Shampoo 650ml',7,499.00,60,'2025-08-16 12:57:07'),(33,'Nivea Men Deodorant',7,199.00,90,'2025-08-16 12:57:07'),(34,'Maybelline Lipstick',7,599.00,70,'2025-08-16 12:57:07'),(35,'Beardo Beard Oil',7,349.00,40,'2025-08-16 12:57:07'),(36,'Lego Classic Bricks',8,2999.00,30,'2025-08-16 12:57:07'),(37,'Barbie Doll',8,1499.00,25,'2025-08-16 12:57:07'),(38,'Uno Card Game',8,299.00,100,'2025-08-16 12:57:07'),(39,'Hot Wheels Car Set',8,799.00,50,'2025-08-16 12:57:07'),(40,'Remote Control Car',8,1999.00,20,'2025-08-16 12:57:07'),(41,'Wooden Dining Table',9,15999.00,10,'2025-08-16 12:57:07'),(42,'Queen Size Bed',9,20999.00,8,'2025-08-16 12:57:07'),(43,'Office Chair',9,4999.00,15,'2025-08-16 12:57:07'),(44,'Sofa Set',9,25999.00,5,'2025-08-16 12:57:07'),(45,'Bookshelf',9,2999.00,20,'2025-08-16 12:57:07'),(46,'Car Vacuum Cleaner',10,1999.00,25,'2025-08-16 12:57:07'),(47,'Bike Helmet',10,1499.00,40,'2025-08-16 12:57:07'),(48,'Car Cover',10,1299.00,30,'2025-08-16 12:57:07'),(49,'Motor Engine Oil 1L',10,499.00,50,'2025-08-16 12:57:07'),(50,'Car Phone Holder',10,799.00,60,'2025-08-16 12:57:07');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `comment` text,
  `review_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`User_id`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `reviews_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,1,5,5,'Excellent quality, totally worth it!','2025-08-16 13:21:29'),(2,2,10,4,'Good product but delivery was late.','2025-08-16 13:21:29'),(3,3,15,3,'Average quality, expected better.','2025-08-16 13:21:29'),(4,4,20,5,'Fantastic! Highly recommend.','2025-08-16 13:21:29'),(5,5,25,2,'Not satisfied, poor packaging.','2025-08-16 13:21:29'),(6,6,30,4,'Good value for money.','2025-08-16 13:21:29'),(7,7,35,5,'Awesome product, will buy again.','2025-08-16 13:21:29'),(8,8,40,3,'Okayish, but not bad.','2025-08-16 13:21:29'),(9,9,45,4,'Nice product, works as expected.','2025-08-16 13:21:29'),(10,10,50,5,'Superb quality, fast delivery.','2025-08-16 13:21:29'),(11,11,4,4,'Looks good, slightly overpriced.','2025-08-16 13:21:29'),(12,12,8,5,'Fantastic! Loved it.','2025-08-16 13:21:29'),(13,13,12,2,'Disappointed, not like description.','2025-08-16 13:21:29'),(14,14,16,3,'Decent, but could be better.','2025-08-16 13:21:29'),(15,15,20,5,'Excellent, exceeded my expectations.','2025-08-16 13:21:29'),(16,16,24,4,'Pretty good overall.','2025-08-16 13:21:29'),(17,17,28,5,'Loved it! Worth every penny.','2025-08-16 13:21:29'),(18,18,32,3,'It’s okay, not great.','2025-08-16 13:21:29'),(19,19,36,4,'Good build and design.','2025-08-16 13:21:29'),(20,20,40,5,'Awesome deal, very happy.','2025-08-16 13:21:29'),(21,21,2,3,'Not as durable as I hoped.','2025-08-16 13:21:29'),(22,22,6,5,'Perfect! Highly recommend.','2025-08-16 13:21:29'),(23,23,10,4,'Good product overall.','2025-08-16 13:21:29'),(24,24,14,3,'Satisfactory but can improve.','2025-08-16 13:21:29'),(25,25,18,5,'Superb item, love it!','2025-08-16 13:21:29'),(26,26,22,4,'Good deal for the price.','2025-08-16 13:21:29'),(27,27,26,2,'Not happy, quality issue.','2025-08-16 13:21:29'),(28,28,30,5,'Fantastic product, works great!','2025-08-16 13:21:29'),(29,29,34,4,'Pretty nice purchase.','2025-08-16 13:21:29'),(30,30,38,3,'Average quality.','2025-08-16 13:21:29'),(31,31,42,5,'Totally worth it!','2025-08-16 13:21:29'),(32,32,46,4,'Nice product with good finish.','2025-08-16 13:21:29'),(33,33,50,3,'Not bad, but not great.','2025-08-16 13:21:29'),(34,34,1,4,'Good, but packaging was poor.','2025-08-16 13:21:29'),(35,35,5,5,'Awesome, exceeded my expectations.','2025-08-16 13:21:29'),(36,36,9,3,'Okay, decent for the price.','2025-08-16 13:21:29'),(37,37,13,4,'Good quality, no issues.','2025-08-16 13:21:29'),(38,38,17,5,'Superb, love it!','2025-08-16 13:21:29'),(39,39,21,2,'Not good, very poor quality.','2025-08-16 13:21:29'),(40,40,25,4,'Pretty good product.','2025-08-16 13:21:29'),(41,41,29,3,'It’s fine, nothing special.','2025-08-16 13:21:29'),(42,42,33,5,'Excellent!','2025-08-16 13:21:29'),(43,43,37,4,'Good, as expected.','2025-08-16 13:21:29'),(44,44,41,5,'Amazing product, very happy.','2025-08-16 13:21:29'),(45,45,45,3,'Decent quality.','2025-08-16 13:21:29'),(46,46,49,4,'Satisfied with the purchase.','2025-08-16 13:21:29'),(47,47,3,5,'Perfect, highly recommended.','2025-08-16 13:21:29'),(48,48,7,4,'Good quality overall.','2025-08-16 13:21:29'),(49,49,11,2,'Not great, quite disappointing.','2025-08-16 13:21:29'),(50,50,15,5,'Excellent, 5 stars!','2025-08-16 13:21:29');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipping`
--

DROP TABLE IF EXISTS `shipping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipping` (
  `shipping_id` int NOT NULL,
  `order_id` int DEFAULT NULL,
  `address` text,
  `status` varchar(50) DEFAULT NULL,
  `expected_date` date DEFAULT NULL,
  PRIMARY KEY (`shipping_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `shipping_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipping`
--

LOCK TABLES `shipping` WRITE;
/*!40000 ALTER TABLE `shipping` DISABLE KEYS */;
INSERT INTO `shipping` VALUES (1,1,'Chennai, Tamil Nadu','Shipped','2024-08-20'),(2,2,'Bangalore, Karnataka','In Transit','2024-08-21'),(3,3,'Hyderabad, Telangana','Delivered','2024-08-18'),(4,4,'Mumbai, Maharashtra','Cancelled','2024-08-19'),(5,5,'Pune, Maharashtra','Delivered','2024-08-20'),(6,6,'Delhi, NCR','Shipped','2024-08-22'),(7,7,'Kochi, Kerala','In Transit','2024-08-23'),(8,8,'Coimbatore, Tamil Nadu','Delivered','2024-08-20'),(9,9,'Madurai, Tamil Nadu','Shipped','2024-08-21'),(10,10,'Jaipur, Rajasthan','Delivered','2024-08-19'),(11,11,'Indore, Madhya Pradesh','Shipped','2024-08-22'),(12,12,'Lucknow, Uttar Pradesh','In Transit','2024-08-24'),(13,13,'Bhopal, Madhya Pradesh','Delivered','2024-08-21'),(14,14,'Nagpur, Maharashtra','Cancelled','2024-08-20'),(15,15,'Patna, Bihar','Delivered','2024-08-23'),(16,16,'Chandigarh','Shipped','2024-08-21'),(17,17,'Surat, Gujarat','Delivered','2024-08-22'),(18,18,'Vadodara, Gujarat','Shipped','2024-08-23'),(19,19,'Rajkot, Gujarat','In Transit','2024-08-24'),(20,20,'Trichy, Tamil Nadu','Delivered','2024-08-20'),(21,21,'Vellore, Tamil Nadu','Shipped','2024-08-21'),(22,22,'Salem, Tamil Nadu','Delivered','2024-08-19'),(23,23,'Tirunelveli, Tamil Nadu','In Transit','2024-08-23'),(24,24,'Mysore, Karnataka','Shipped','2024-08-22'),(25,25,'Hubli, Karnataka','Delivered','2024-08-20'),(26,26,'Mangalore, Karnataka','Shipped','2024-08-24'),(27,27,'Warangal, Telangana','Delivered','2024-08-22'),(28,28,'Nellore, Andhra Pradesh','Shipped','2024-08-23'),(29,29,'Vijayawada, Andhra Pradesh','Delivered','2024-08-21'),(30,30,'Vizag, Andhra Pradesh','Shipped','2024-08-20'),(31,31,'Guntur, Andhra Pradesh','Delivered','2024-08-23'),(32,32,'Tirupati, Andhra Pradesh','Shipped','2024-08-22'),(33,33,'Ooty, Tamil Nadu','In Transit','2024-08-24'),(34,34,'Kodaikanal, Tamil Nadu','Delivered','2024-08-20'),(35,35,'Shimla, Himachal Pradesh','Shipped','2024-08-23'),(36,36,'Manali, Himachal Pradesh','Delivered','2024-08-21'),(37,37,'Darjeeling, West Bengal','Shipped','2024-08-24'),(38,38,'Kolkata, West Bengal','In Transit','2024-08-22'),(39,39,'Howrah, West Bengal','Delivered','2024-08-23'),(40,40,'Siliguri, West Bengal','Shipped','2024-08-20'),(41,41,'Guwahati, Assam','Delivered','2024-08-21'),(42,42,'Agartala, Tripura','Shipped','2024-08-22'),(43,43,'Shillong, Meghalaya','Delivered','2024-08-23'),(44,44,'Aizawl, Mizoram','Shipped','2024-08-24'),(45,45,'Kohima, Nagaland','Delivered','2024-08-22'),(46,46,'Imphal, Manipur','Shipped','2024-08-20'),(47,47,'Itanagar, Arunachal Pradesh','Delivered','2024-08-23'),(48,48,'Port Blair, Andaman','In Transit','2024-08-24'),(49,49,'Puducherry','Shipped','2024-08-21'),(50,50,'Goa','Delivered','2024-08-22');
/*!40000 ALTER TABLE `shipping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `User_id` int NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `Address` text,
  `Created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`User_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Arjun Kumar','arjun.kumar1@mail.com','9876500001','Chennai','2025-08-16 12:50:38'),(2,'Priya Sharma','priya.sharma2@mail.com','9876500002','Bangalore','2025-08-16 12:50:38'),(3,'Rahul Das','rahul.das3@mail.com','9876500003','Hyderabad','2025-08-16 12:50:38'),(4,'Sneha Iyer','sneha.iyer4@mail.com','9876500004','Pune','2025-08-16 12:50:38'),(5,'Vikram Reddy','vikram.reddy5@mail.com','9876500005','Delhi','2025-08-16 12:50:38'),(6,'Neha Gupta','neha.gupta6@mail.com','9876500006','Mumbai','2025-08-16 12:50:38'),(7,'Karthik Nair','karthik.nair7@mail.com','9876500007','Chennai','2025-08-16 12:50:38'),(8,'Divya Patel','divya.patel8@mail.com','9876500008','Ahmedabad','2025-08-16 12:50:38'),(9,'Rohit Singh','rohit.singh9@mail.com','9876500009','Lucknow','2025-08-16 12:50:38'),(10,'Ananya Rao','ananya.rao10@mail.com','9876500010','Kolkata','2025-08-16 12:50:38'),(11,'Manoj Yadav','manoj.yadav11@mail.com','9876500011','Chennai','2025-08-16 12:50:38'),(12,'Meera Pillai','meera.pillai12@mail.com','9876500012','Bangalore','2025-08-16 12:50:38'),(13,'Suresh Babu','suresh.babu13@mail.com','9876500013','Hyderabad','2025-08-16 12:50:38'),(14,'Aditi Verma','aditi.verma14@mail.com','9876500014','Pune','2025-08-16 12:50:38'),(15,'Ramesh Kumar','ramesh.kumar15@mail.com','9876500015','Delhi','2025-08-16 12:50:38'),(16,'Swathi Reddy','swathi.reddy16@mail.com','9876500016','Mumbai','2025-08-16 12:50:38'),(17,'Deepak Sharma','deepak.sharma17@mail.com','9876500017','Chennai','2025-08-16 12:50:38'),(18,'Kavya Nair','kavya.nair18@mail.com','9876500018','Ahmedabad','2025-08-16 12:50:38'),(19,'Harish Mehta','harish.mehta19@mail.com','9876500019','Lucknow','2025-08-16 12:50:38'),(20,'Pooja Joshi','pooja.joshi20@mail.com','9876500020','Kolkata','2025-08-16 12:50:38'),(21,'Ajay Singh','ajay.singh21@mail.com','9876500021','Chennai','2025-08-16 12:50:38'),(22,'Lakshmi Menon','lakshmi.menon22@mail.com','9876500022','Bangalore','2025-08-16 12:50:38'),(23,'Santosh Reddy','santosh.reddy23@mail.com','9876500023','Hyderabad','2025-08-16 12:50:38'),(24,'Nisha Agarwal','nisha.agarwal24@mail.com','9876500024','Pune','2025-08-16 12:50:38'),(25,'Ravi Verma','ravi.verma25@mail.com','9876500025','Delhi','2025-08-16 12:50:38'),(26,'Shreya Gupta','shreya.gupta26@mail.com','9876500026','Mumbai','2025-08-16 12:50:38'),(27,'Abhishek Das','abhishek.das27@mail.com','9876500027','Chennai','2025-08-16 12:50:38'),(28,'Isha Patel','isha.patel28@mail.com','9876500028','Ahmedabad','2025-08-16 12:50:38'),(29,'Vivek Yadav','vivek.yadav29@mail.com','9876500029','Lucknow','2025-08-16 12:50:38'),(30,'Ritu Sharma','ritu.sharma30@mail.com','9876500030','Kolkata','2025-08-16 12:50:38'),(31,'Arvind Kumar','arvind.kumar31@mail.com','9876500031','Chennai','2025-08-16 12:50:38'),(32,'Pallavi Iyer','pallavi.iyer32@mail.com','9876500032','Bangalore','2025-08-16 12:50:38'),(33,'Mohit Reddy','mohit.reddy33@mail.com','9876500033','Hyderabad','2025-08-16 12:50:38'),(34,'Sonal Jain','sonal.jain34@mail.com','9876500034','Pune','2025-08-16 12:50:38'),(35,'Gaurav Singh','gaurav.singh35@mail.com','9876500035','Delhi','2025-08-16 12:50:38'),(36,'Anjali Nair','anjali.nair36@mail.com','9876500036','Mumbai','2025-08-16 12:50:38'),(37,'Rakesh Babu','rakesh.babu37@mail.com','9876500037','Chennai','2025-08-16 12:50:38'),(38,'Kiran Patel','kiran.patel38@mail.com','9876500038','Ahmedabad','2025-08-16 12:50:38'),(39,'Aman Yadav','aman.yadav39@mail.com','9876500039','Lucknow','2025-08-16 12:50:38'),(40,'Sanya Rao','sanya.rao40@mail.com','9876500040','Kolkata','2025-08-16 12:50:38'),(41,'Krishna Reddy','krishna.reddy41@mail.com','9876500041','Chennai','2025-08-16 12:50:38'),(42,'Preeti Sharma','preeti.sharma42@mail.com','9876500042','Bangalore','2025-08-16 12:50:38'),(43,'Nitin Verma','nitin.verma43@mail.com','9876500043','Hyderabad','2025-08-16 12:50:38'),(44,'Gayatri Iyer','gayatri.iyer44@mail.com','9876500044','Pune','2025-08-16 12:50:38'),(45,'Ashok Kumar','ashok.kumar45@mail.com','9876500045','Delhi','2025-08-16 12:50:38'),(46,'Kajal Gupta','kajal.gupta46@mail.com','9876500046','Mumbai','2025-08-16 12:50:38'),(47,'Sunil Das','sunil.das47@mail.com','9876500047','Chennai','2025-08-16 12:50:38'),(48,'Maya Menon','maya.menon48@mail.com','9876500048','Ahmedabad','2025-08-16 12:50:38'),(49,'Tarun Singh','tarun.singh49@mail.com','9876500049','Lucknow','2025-08-16 12:50:38'),(50,'Komal Gupta','komal.gupta50@mail.com','9876500050','Agra','2025-08-16 12:50:38');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'ecommerce'
--
/*!50003 DROP FUNCTION IF EXISTS `GetOrderTotal` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `GetOrderTotal`(p_order_id INT) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT SUM(quantity * price)
    INTO total
    FROM Order_Items
    WHERE order_id = p_order_id;

    RETURN IFNULL(total, 0);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `GetUserDetails` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `GetUserDetails`(p_user_id INT) RETURNS varchar(255) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
    DECLARE details VARCHAR(255);

    SELECT CONCAT(name, ' - ', email, ' - ', phone)
    INTO details
    FROM Users
    WHERE user_id = p_user_id;

    RETURN details;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `ProductAvailability` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `ProductAvailability`(p_product_id INT) RETURNS varchar(20) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
    DECLARE status VARCHAR(20);

    SELECT CASE 
             WHEN stock > 0 THEN 'In Stock'
             ELSE 'Out of Stock'
           END
    INTO status
    FROM Products
    WHERE product_id = p_product_id;

    RETURN status;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `PlaceNewOrder` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `PlaceNewOrder`(
    IN p_user_id INT,
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE new_order_id INT;

    -- Insert into Orders
    INSERT INTO Orders(user_id, status, order_date)
    VALUES(p_user_id, 'Pending', CURRENT_TIMESTAMP);

    SET new_order_id = LAST_INSERT_ID();

    -- Insert into Order_Items
    INSERT INTO Order_Items(order_id, product_id, quantity, price)
    VALUES(new_order_id, p_product_id, p_quantity, 
           (SELECT price FROM Products WHERE product_id = p_product_id));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `TotalSalesByCategory` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `TotalSalesByCategory`(
    IN p_category_id INT,
    OUT total_sales DECIMAL(10,2)
)
BEGIN
    SELECT SUM(oi.quantity * oi.price) 
    INTO total_sales
    FROM Order_Items oi
    JOIN Products p ON oi.product_id = p.product_id
    WHERE p.category_id = p_category_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `UpdateStock` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `UpdateStock`(
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN
    UPDATE Products
    SET stock = stock - p_quantity
    WHERE product_id = p_product_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-22 17:20:24
