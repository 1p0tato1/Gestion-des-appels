/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: ma_base
-- ------------------------------------------------------
-- Server version	11.8.5-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `course_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `status` varchar(100) DEFAULT NULL,
  `is_validated` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `attendance_students_FK` (`student_id`),
  KEY `attendance_courses_FK` (`course_id`),
  CONSTRAINT `attendance_courses_FK` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `attendance_students_FK` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_groups`
--

DROP TABLE IF EXISTS `course_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_groups` (
  `course_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`course_id`,`group_id`),
  KEY `course_groups_groups_FK` (`group_id`),
  CONSTRAINT `course_groups_courses_FK` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `course_groups_groups_FK` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_groups`
--

LOCK TABLES `course_groups` WRITE;
/*!40000 ALTER TABLE `course_groups` DISABLE KEYS */;
INSERT INTO `course_groups` VALUES
(2,1),
(5,2),
(2,4),
(4,5),
(1,6),
(3,6),
(5,8),
(3,9),
(4,9),
(1,10);
/*!40000 ALTER TABLE `course_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `teacher_id` int(11) NOT NULL,
  `module_name` varchar(100) DEFAULT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `courses_teachers_FK` (`teacher_id`),
  CONSTRAINT `courses_teachers_FK` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES
(1,1,'Mathématiques Avancées','2025-11-26 08:00:00','2025-11-25 09:30:00'),
(2,2,'Physique Appliquée','2025-11-26 09:30:00','2025-11-25 11:00:00'),
(3,3,'Informatique','2025-11-26 11:00:00','2025-11-25 12:30:00'),
(4,4,'Chimie Organique','2025-11-26 12:30:00','2025-11-25 14:00:00'),
(5,5,'Génie Civil','2025-11-26 14:00:00','2025-11-25 15:30:00');
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `groups`
--

DROP TABLE IF EXISTS `groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `groups`
--

LOCK TABLES `groups` WRITE;
/*!40000 ALTER TABLE `groups` DISABLE KEYS */;
INSERT INTO `groups` VALUES
(1,'Génie 1A'),
(2,'Génie 1B'),
(3,'Info 2A'),
(4,'Info 2B'),
(5,'Math 3A'),
(6,'Math 3B'),
(7,'Phys 3A'),
(8,'Phys 3B'),
(9,'Chimie 2A'),
(10,'Chimie 2B');
/*!40000 ALTER TABLE `groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_groups`
--

DROP TABLE IF EXISTS `student_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_groups` (
  `student_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`student_id`,`group_id`),
  KEY `student_groups_groups_FK` (`group_id`),
  CONSTRAINT `student_groups_groups_FK` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`),
  CONSTRAINT `student_groups_students_FK` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_groups`
--

LOCK TABLES `student_groups` WRITE;
/*!40000 ALTER TABLE `student_groups` DISABLE KEYS */;
INSERT INTO `student_groups` VALUES
(9,1),
(12,1),
(23,1),
(25,1),
(32,1),
(46,1),
(2,2),
(3,2),
(11,2),
(31,2),
(41,2),
(44,2),
(48,2),
(58,2),
(59,2),
(68,2),
(69,2),
(70,2),
(72,2),
(73,2),
(4,3),
(6,3),
(7,3),
(9,3),
(16,3),
(20,3),
(21,3),
(30,3),
(39,3),
(40,3),
(50,3),
(64,3),
(67,3),
(68,3),
(71,3),
(75,3),
(79,3),
(13,4),
(21,4),
(30,4),
(32,4),
(33,4),
(35,4),
(46,4),
(51,4),
(62,4),
(65,4),
(77,4),
(1,5),
(8,5),
(17,5),
(22,5),
(37,5),
(43,5),
(55,5),
(57,5),
(60,5),
(64,5),
(76,5),
(15,6),
(26,6),
(33,6),
(34,6),
(38,6),
(44,6),
(53,6),
(54,6),
(61,6),
(66,6),
(72,6),
(29,7),
(36,7),
(45,7),
(48,7),
(56,7),
(59,7),
(73,7),
(74,7),
(78,7),
(80,7),
(6,8),
(18,8),
(28,8),
(35,8),
(41,8),
(52,8),
(56,8),
(63,8),
(78,8),
(4,9),
(5,9),
(10,9),
(14,9),
(20,9),
(42,9),
(45,9),
(47,9),
(52,9),
(12,10),
(14,10),
(19,10),
(24,10),
(25,10),
(27,10),
(31,10),
(34,10),
(39,10),
(49,10),
(55,10),
(57,10),
(60,10),
(65,10),
(76,10);
/*!40000 ALTER TABLE `student_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `students_users_FK` (`user_id`),
  CONSTRAINT `students_users_FK` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES
(1,'Lemoine','Alice',21),
(2,'Moreau','Thomas',22),
(3,'Petit','Julie',23),
(4,'Rousseau','Emma',24),
(5,'Fournier','Lucas',25),
(6,'Girard','Manon',26),
(7,'Mercier','Nathan',27),
(8,'Faure','Chloé',28),
(9,'Henry','Lucas',29),
(10,'Leclerc','Léa',30),
(11,'Garnier','Hugo',31),
(12,'Chevalier','Manon',32),
(13,'Perrin','Alexandre',33),
(14,'Vincent','Camille',34),
(15,'Meyer','Mathieu',35),
(16,'Jean','Clara',36),
(17,'Noel','Antoine',37),
(18,'Louis','Julie',38),
(19,'Gautier','Thomas',39),
(20,'Rolland','Emma',40),
(21,'Colin','Lucas',41),
(22,'Fabre','Marie',42),
(23,'Lucas','Nathan',43),
(24,'Lopez','Chloé',44),
(25,'Brun','Hugo',45),
(26,'Blanc','Emma',46),
(27,'Schmitt','Lucas',47),
(28,'Fontaine','Manon',48),
(29,'Robin','Mathieu',49),
(30,'Marie','Clara',50),
(31,'Picard','Alexandre',51),
(32,'Renaud','Léa',52),
(33,'Barbier','Julien',53),
(34,'Legrand','Camille',54),
(35,'Guillaume','Paul',55),
(36,'Dupuis','Emma',56),
(37,'Benoit','Lucas',57),
(38,'Marchand','Julie',58),
(39,'Guillet','Nathan',59),
(40,'Moulin','Chloé',60),
(41,'Roger','Hugo',61),
(42,'Lefevre','Clara',62),
(43,'Dumas','Thomas',63),
(44,'Marie','Emma',64),
(45,'Henry','Lucas',65),
(46,'Roussel','Manon',66),
(47,'Noel','Mathieu',67),
(48,'Fernandez','Léa',68),
(49,'Morin','Alexandre',69),
(50,'Lucas','Julie',70),
(51,'Fabre','Paul',71),
(52,'Fontaine','Emma',72),
(53,'Blanc','Lucas',73),
(54,'Chevalier','Clara',74),
(55,'Robin','Hugo',75),
(56,'Meyer','Manon',76),
(57,'Perrin','Mathieu',77),
(58,'Lopez','Léa',78),
(59,'Brun','Alexandre',79),
(60,'Guillaume','Julie',80),
(61,'Lefevre','Paul',81),
(62,'Dumas','Emma',82),
(63,'Marchand','Lucas',83),
(64,'Roussel','Manon',84),
(65,'Fernandez','Mathieu',85),
(66,'Morin','Clara',86),
(67,'Henry','Alexandre',87),
(68,'Marie','Julie',88),
(69,'Picard','Paul',89),
(70,'Renaud','Emma',90),
(71,'Barbier','Lucas',91),
(72,'Legrand','Manon',92),
(73,'Dupuis','Mathieu',93),
(74,'Benoit','Clara',94),
(75,'Marchal','Thomas',95),
(76,'Guillet','Emma',96),
(77,'Moulin','Lucas',97),
(78,'Roger','Manon',98),
(79,'Colin','Mathieu',99),
(80,'Fabre','Clara',100);
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `teachers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `teachers_users_FK` (`user_id`),
  CONSTRAINT `teachers_users_FK` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers`
--

LOCK TABLES `teachers` WRITE;
/*!40000 ALTER TABLE `teachers` DISABLE KEYS */;
INSERT INTO `teachers` VALUES
(1,3,'Dupont','Pierre'),
(2,4,'Martin','Sophie'),
(3,5,'Durand','Jean'),
(4,6,'Bernard','Claire'),
(5,7,'Robert','Luc'),
(6,8,'Morel','Laura'),
(7,9,'Roux','Paul'),
(8,10,'Blanc','Julie'),
(9,11,'Faure','Antoine'),
(10,12,'Gauthier','Camille'),
(11,13,'Garcia','Nathalie'),
(12,14,'Leroy','Vincent'),
(13,15,'Simon','Emilie'),
(14,16,'Michel','Julien'),
(15,17,'David','Marine'),
(16,18,'Bertrand','Thomas'),
(17,19,'Petit','Claire'),
(18,20,'Rousseau','Marc');
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `role` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'admin1@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','admin'),
(2,'admin2@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','admin'),
(3,'teacher1@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(4,'teacher2@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(5,'teacher3@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(6,'teacher4@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(7,'teacher5@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(8,'teacher6@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(9,'teacher7@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(10,'teacher8@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(11,'teacher9@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(12,'teacher10@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(13,'teacher11@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(14,'teacher12@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(15,'teacher13@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(16,'teacher14@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(17,'teacher15@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(18,'teacher16@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(19,'teacher17@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(20,'teacher18@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','teacher'),
(21,'student1@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(22,'student2@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(23,'student3@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(24,'student4@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(25,'student5@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(26,'student6@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(27,'student7@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(28,'student8@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(29,'student9@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(30,'student10@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(31,'student11@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(32,'student12@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(33,'student13@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(34,'student14@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(35,'student15@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(36,'student16@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(37,'student17@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(38,'student18@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(39,'student19@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(40,'student20@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(41,'student21@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(42,'student22@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(43,'student23@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(44,'student24@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(45,'student25@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(46,'student26@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(47,'student27@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(48,'student28@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(49,'student29@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(50,'student30@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(51,'student31@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(52,'student32@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(53,'student33@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(54,'student34@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(55,'student35@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(56,'student36@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(57,'student37@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(58,'student38@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(59,'student39@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(60,'student40@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(61,'student41@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(62,'student42@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(63,'student43@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(64,'student44@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(65,'student45@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(66,'student46@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(67,'student47@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(68,'student48@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(69,'student49@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(70,'student50@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(71,'student51@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(72,'student52@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(73,'student53@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(74,'student54@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(75,'student55@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(76,'student56@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(77,'student57@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(78,'student58@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(79,'student59@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(80,'student60@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(81,'student61@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(82,'student62@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(83,'student63@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(84,'student64@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(85,'student65@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(86,'student66@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(87,'student67@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(88,'student68@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(89,'student69@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(90,'student70@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(91,'student71@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(92,'student72@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(93,'student73@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(94,'student74@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(95,'student75@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(96,'student76@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(97,'student77@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(98,'student78@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(99,'student79@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student'),
(100,'student80@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239','student');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'ma_base'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-11-25 23:54:02
