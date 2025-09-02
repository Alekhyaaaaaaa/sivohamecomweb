-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommy
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminemail` varchar(50) NOT NULL,
  `adminname` varchar(50) NOT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `address` text NOT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  `dp` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`adminemail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES ('pnsalekhyaists@gmail.com','Akhy',_binary '$2b$12$twRED1GSDIjXSnT50sJ0YusHpQu4IX3cNwBqidQh8JGPO02MQQWKO','Ramalayam Street, Ameenapet, Eluru,532002','on','F9iD0d.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `category` enum('Home appliences','Electronics','Fashion','Grocery','Sports') DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int unsigned NOT NULL DEFAULT '1',
  `added_by` varchar(50) DEFAULT NULL,
  `create_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `imagename` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminemail`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary 'B\Èx\“\≠§L\»!6','Shiva Idol','Shiva Statue for Car Dashboard | Mini Lord Shiva Statue in Padmasana Lotus Pose |','Home appliences',5058.00,500,'pnsalekhyaists@gmail.com','2025-08-14 11:16:32','A5oL9g.jpg'),(_binary 'Zø}â\ä6§L\»!6','Head Band','LYroo Pearl Headbands Beaded Headband Metal Head Bands No Slip Hair Accessories for Women Girls,10 Pack','Fashion',1013.00,500,'pnsalekhyaists@gmail.com','2025-08-20 11:17:13','O0rM4g.jpg'),(_binary 'A\Â+}á\ä6§L\»!6','sketch book','100 Sheets 68lb/100gsm Acid-Free Drawing Paper, Art Sketchbook for Drawing Pad for Kids Artists & Beginners Professional Art Supplies for Adults','Home appliences',1043.00,500,'pnsalekhyaists@gmail.com','2025-08-20 11:03:52','Q5oX7t.jpg'),(_binary 'G1\ı}ç\ä6§L\»!6','Drawing set','Charcoal Pencils for Drawing, Set of 22, Professional Drawing Sketch Pencils, Charcoal Art Supplies for Sketching, Shading, Artist Charcoal Supplies for Beginners & Pro Artists.','Home appliences',898.00,123,'pnsalekhyaists@gmail.com','2025-08-20 11:46:58','X5eK0t.jpg'),(_binary 'PFçü}à\ä6§L\»!6','Turmeric Powder','HANDPICK, Organic Turmeric Powder with Curcumin (397g/14oz) Gluten Free | Made from Turmeric Root | Raw Turmeric Powdered from India','Grocery',1436.00,200,'pnsalekhyaists@gmail.com','2025-08-20 11:11:26','Q4zI0b.webp'),(_binary 'QÍûëx\“\≠§L\»!6','Kanaka Durga Idol','Shri Durga MATA Idol | Antique Sherawali MATA Statue | Shri Vaishno Devi Maa | ','Home appliences',6996.00,108,'pnsalekhyaists@gmail.com','2025-08-14 11:18:36','G3vM5g.jpg'),(_binary 'zb\Ï•vs\≠§L\»!6','Ganesh Idol ','MATERIAL: Made with high quality designer resin using cold cast bronze technique','Home appliences',6202.00,200,'pnsalekhyaists@gmail.com','2025-08-11 10:54:39','W3zG2r.jpg'),(_binary 'çö\Ì}Ü\ä6§L\»!6','Lotus in Hand Waterfall Fountain','Lotus in Hand Cermaic Backflow Incense Burner,Waterfall Incense Burner with 50 Sandalwood Backflow Incense Holder Cones + 40 Incense Sticks,Incense Waterfall Fountain for Zen Decor','Home appliences',2175.00,100,'pnsalekhyaists@gmail.com','2025-08-20 10:58:50','G8tH2o.jpg'),(_binary 'óµx\œ\≠§L\»!6','Venkateswara Swamy Idol','Venkateshwar Swamy Statue for Car Dashboard | Car Decor Item | Venkateshwar Balaji Murti for Gift |','Home appliences',7869.00,100,'pnsalekhyaists@gmail.com','2025-08-14 10:59:04','P7aS0j.jpg'),(_binary '†\…!}â\ä6§L\»!6','Samsung Galaxy Tab A9+ Plus 11','Samsung Galaxy Tab A9+ Plus 11‚Äù 64GB Android Tablet, Big Screen, Quad Speakers, Upgraded Chipset, Multi Window Display, Slim, Light, Durable, Kids Friendly Design, US Version, 2024, Silver','Electronics',13839.00,500,'pnsalekhyaists@gmail.com','2025-08-20 11:20:49','M8dS4k.jpg'),(_binary '©b\Íá}à\ä6§L\»!6','Green Tea','FGO Organic Japanese Matcha + Green Tea, 100 Count, Eco-Conscious Tea Bags, Resealable Bag, Packaging May Vary (Pack of 1)','Grocery',2288.00,120,'pnsalekhyaists@gmail.com','2025-08-20 11:13:55','O1oK7h.jpg'),(_binary 'º\Ê&®}Ü\ä6§L\»!6','Ganesha Statues Indoor Water Fountain','Ganesha Statues Indoor Water Fountain, Elephant Buddah Statute Tabletop Fountain with Rolling Ball, Zen Fountain for Home Office Bedroom Desk Decoration','Home appliences',4351.00,120,'pnsalekhyaists@gmail.com','2025-08-20 11:00:09','W0fH5z.jpg'),(_binary '\”\·\»}â\ä6§L\»!6','Samsung Galaxy S24 Ultra Cell Phone','Samsung Galaxy S24 Ultra Cell Phone, 256GB AI Smartphone, Unlocked Android, 200MP, 100x Zoom Cameras, Fast Processor, Long Battery Life, Edge-to-Edge Display, S Pen, US Version, 2024, Titanium Gray','Electronics',113153.00,20,'pnsalekhyaists@gmail.com','2025-08-20 11:22:15','Q7rF8b.jpg'),(_binary 'ÿ∫o-}ä\ä6§L\»!6','Bow and arrow','2 Pack Bow and Arrow for Kids, LED Light Up Archery Set with 24 Suction Cup Arrows, 1 Standing Target, 6 Score Targets & 2 Quiver, Indoor Outdoor Sport Gifts for Boys Girls Ages 4-8','Sports',2922.00,120,'pnsalekhyaists@gmail.com','2025-08-20 11:29:34','X6lW3h.jpg'),(_binary '\„¸ár}à\ä6§L\»!6','Hair Accessories','28 PCS Hingwah Pearls and Acrylic Resin Hair Clips, Handmade Hair Barrettes, Marble Alligator bobby pins, Glitter Crystal Geometric Hairpin, Elegant Gold Hair Accessories, Gifts for Women Girls','Fashion',789.00,300,'pnsalekhyaists@gmail.com','2025-08-20 11:15:34','R4sA9e.webp'),(_binary '\æ\È=}á\ä6§L\»!6','Cricket bat set','Junior Cricket Bat Set Wooden Gift Size 4, 6 Includes Stumps Ball Bat Carrying Bag','Sports',3089.00,111,'pnsalekhyaists@gmail.com','2025-08-20 11:08:46','B1uB4t.jpg');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` varchar(50) NOT NULL,
  `order_name` longtext,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `payment_by` binary(16) DEFAULT NULL,
  `order_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `itemid` (`itemid`),
  KEY `payment_by` (`payment_by`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`payment_by`) REFERENCES `users` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('order_RBRizfzbwvbpNF','Hair Accessories',157800.0000,2,_binary '\„¸ár}à\ä6§L\»!6',_binary 'z[E\÷~R\ä6§L\»!6','2025-08-30 11:56:33'),('order_RBSjgoZtoZpqsw','Ganesh Idol ',620200.0000,1,_binary 'zb\Ï•vs\≠§L\»!6',_binary 'z[E\÷~R\ä6§L\»!6','2025-08-30 12:55:16'),('order_RCcI3ZajLItexX','Hair Accessories',78900.0000,1,_binary '\„¸ár}à\ä6§L\»!6',_binary 'z[E\÷~R\ä6§L\»!6','2025-09-02 10:56:00');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `reviewid` int unsigned NOT NULL AUTO_INCREMENT,
  `title` text,
  `reviewtext` longtext,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `reviewby` binary(16) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reviewid`),
  KEY `itemid` (`itemid`),
  KEY `reviewby` (`reviewby`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`reviewby`) REFERENCES `users` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,'Amazing Shiva Idol','jhgdsjgsudfsn sdfagfusydgf sdjfsaudyfgd','5',_binary 'B\Èx\“\≠§L\»!6',_binary 'z[E\÷~R\ä6§L\»!6','2025-08-28 12:08:08');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `address` text,
  `gender` enum('male','female') DEFAULT NULL,
  `password` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (_binary 'z[E\÷~R\ä6§L\»!6','Akhy','alekhyaperabathulamca@gmail.com','Eluru','female',_binary '$2b$12$ST8ngfor5h0Il4xbJAFyNuHvjY7j87UdYe2C2gjfQh5hSD3WSlkV6');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usersdata`
--

DROP TABLE IF EXISTS `usersdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usersdata` (
  `useremail` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varbinary(255) NOT NULL,
  `address` text NOT NULL,
  `gender` enum('male','female') NOT NULL,
  PRIMARY KEY (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usersdata`
--

LOCK TABLES `usersdata` WRITE;
/*!40000 ALTER TABLE `usersdata` DISABLE KEYS */;
INSERT INTO `usersdata` VALUES ('alekhyaperabathulamca@gmail.com','Alekhya',_binary '$2b$12$XR3Ee0GdxF84gBRYwgfW6u8zULyYF17q/22IHjwgI6OH.K2vukKX6','ELuru','female');
/*!40000 ALTER TABLE `usersdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-02 11:09:42
