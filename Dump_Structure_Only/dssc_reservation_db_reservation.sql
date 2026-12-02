CREATE DATABASE  IF NOT EXISTS `dssc_reservation_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `dssc_reservation_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: dssc_reservation_db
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
-- Table structure for table `reservation`
--

DROP TABLE IF EXISTS `reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation` (
  `reservation_id` int NOT NULL AUTO_INCREMENT,
  `reservation_code` varchar(50) NOT NULL,
  `user_id` int NOT NULL,
  `classroom_id` int DEFAULT NULL,
  `reservation_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `equipment_borrow_date` date DEFAULT NULL,
  `equipment_borrow_time` time DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `return_time` time DEFAULT NULL,
  `purpose` varchar(120) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `admin_remarks` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `reviewed_by` int DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`reservation_id`),
  UNIQUE KEY `reservation_code` (`reservation_code`),
  KEY `idx_reservation_user` (`user_id`),
  KEY `idx_reservation_classroom_date` (`classroom_id`,`reservation_date`),
  KEY `idx_reservation_status` (`status`),
  KEY `fk_reservation_reviewer` (`reviewed_by`),
  CONSTRAINT `fk_reservation_classroom` FOREIGN KEY (`classroom_id`) REFERENCES `classroom` (`classroom_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_reservation_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_reservation_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_reservation_borrow_pair` CHECK ((((`equipment_borrow_date` is null) and (`equipment_borrow_time` is null)) or ((`equipment_borrow_date` is not null) and (`equipment_borrow_time` is not null)))),
  CONSTRAINT `chk_reservation_equipment_schedule_order` CHECK ((((`equipment_borrow_date` is null) and (`equipment_borrow_time` is null) and (`return_date` is null) and (`return_time` is null)) or ((`equipment_borrow_date` is not null) and (`equipment_borrow_time` is not null) and (`return_date` is not null) and (`return_time` is not null) and (timestamp(`equipment_borrow_date`,`equipment_borrow_time`) <= timestamp(`reservation_date`,`start_time`)) and (timestamp(`return_date`,`return_time`) >= timestamp(`reservation_date`,`end_time`)) and (timestamp(`equipment_borrow_date`,`equipment_borrow_time`) < timestamp(`return_date`,`return_time`))))),
  CONSTRAINT `chk_reservation_purpose_not_blank` CHECK ((char_length(trim(`purpose`)) > 0)),
  CONSTRAINT `chk_reservation_return_after_end` CHECK (((`return_date` is null) or (`return_date` > `reservation_date`) or ((`return_date` = `reservation_date`) and (`return_time` >= `end_time`)))),
  CONSTRAINT `chk_reservation_return_pair` CHECK ((((`return_date` is null) and (`return_time` is null)) or ((`return_date` is not null) and (`return_time` is not null)))),
  CONSTRAINT `chk_reservation_status` CHECK ((`status` in (_utf8mb4'Pending',_utf8mb4'Approved',_utf8mb4'Rejected',_utf8mb4'Cancelled'))),
  CONSTRAINT `chk_reservation_time` CHECK ((`end_time` > `start_time`))
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-02  9:35:18
