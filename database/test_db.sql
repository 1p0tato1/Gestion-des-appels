/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: ma_base
-- ------------------------------------------------------
-- Server version	11.8.4-MariaDB-ubu2404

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
(10,1),
(16,1),
(9,2),
(14,2),
(5,3),
(8,3),
(11,3),
(13,3),
(15,3),
(1,4),
(2,4),
(3,4),
(4,4),
(6,4),
(7,4),
(12,4);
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
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES
(1,1,'DevOps','2024-11-27 08:00:00','2024-11-27 09:30:00'),
(2,3,'Algo avancée','2024-11-27 10:00:00','2024-11-27 11:30:00'),
(3,4,'Sécurité informatique','2024-11-27 13:00:00','2024-11-27 14:30:00'),
(4,4,'Sécurité informatique','2024-11-27 15:00:00','2024-11-27 16:30:00'),
(5,1,'DevOps','2024-11-28 08:00:00','2024-11-28 09:30:00'),
(6,3,'DevOps','2024-11-28 10:00:00','2024-11-28 11:30:00'),
(7,4,'Architecture logicielle','2024-11-28 13:00:00','2024-11-28 14:30:00'),
(8,3,'Bases de données','2024-11-28 15:00:00','2024-11-28 16:30:00'),
(9,4,'Architecture logicielle','2024-11-29 08:00:00','2024-11-29 09:30:00'),
(10,1,'Systèmes embarqués','2024-11-29 10:00:00','2024-11-29 11:30:00'),
(11,4,'Systèmes embarqués','2024-11-29 13:00:00','2024-11-29 14:30:00'),
(12,1,'Compilation','2024-11-29 15:00:00','2024-11-29 16:30:00'),
(13,1,'Machine Learning','2024-11-30 08:00:00','2024-11-30 09:30:00'),
(14,2,'Ingénierie logicielle','2024-11-30 10:00:00','2024-11-30 11:30:00'),
(15,3,'Compilation','2024-11-30 13:00:00','2024-11-30 14:30:00'),
(16,2,'Bases de données','2024-11-30 15:00:00','2024-11-30 16:30:00');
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
(1,'ING1-A'),
(2,'ING1-B'),
(3,'ING2-A'),
(4,'ING2-B');
/*!40000 ALTER TABLE `groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES
(1,'admin'),
(2,'teacher'),
(3,'student');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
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
(11,1),
(12,1),
(21,1),
(23,1),
(25,1),
(26,1),
(27,1),
(30,1),
(32,1),
(36,1),
(41,1),
(43,1),
(44,1),
(46,1),
(52,1),
(60,1),
(66,1),
(68,1),
(79,1),
(81,1),
(84,1),
(85,1),
(89,1),
(3,2),
(8,2),
(13,2),
(16,2),
(17,2),
(19,2),
(22,2),
(28,2),
(33,2),
(39,2),
(40,2),
(42,2),
(47,2),
(51,2),
(54,2),
(55,2),
(57,2),
(61,2),
(62,2),
(64,2),
(69,2),
(72,2),
(73,2),
(4,3),
(7,3),
(9,3),
(14,3),
(24,3),
(38,3),
(45,3),
(48,3),
(50,3),
(56,3),
(58,3),
(59,3),
(63,3),
(70,3),
(75,3),
(76,3),
(80,3),
(82,3),
(83,3),
(86,3),
(87,3),
(88,3),
(1,4),
(2,4),
(5,4),
(6,4),
(10,4),
(15,4),
(18,4),
(20,4),
(29,4),
(31,4),
(34,4),
(35,4),
(37,4),
(49,4),
(53,4),
(65,4),
(67,4),
(71,4),
(74,4),
(77,4),
(78,4),
(90,4);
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
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES
(1,'Moreau','Nina',7),
(2,'Dupont','Laura',8),
(3,'Martin','Lina',9),
(4,'Fournier','Theo',10),
(5,'Martin','Axel',11),
(6,'Petit','Sarah',12),
(7,'Lefebvre','Chloe',13),
(8,'Morel','Paul',14),
(9,'Bertrand','Paul',15),
(10,'Robert','Aaron',16),
(11,'Simon','Hugo',17),
(12,'Leroy','Lea',18),
(13,'Thomas','Chloe',19),
(14,'Bonnet','Noah',20),
(15,'Simon','Ethan',21),
(16,'Fontaine','Ethan',22),
(17,'Bernard','Jade',23),
(18,'Lambert','Maxime',24),
(19,'Richard','Nora',25),
(20,'Lambert','Aaron',26),
(21,'Lambert','Ethan',27),
(22,'Dubois','Elsa',28),
(23,'Petit','Eva',29),
(24,'Lambert','Victor',30),
(25,'Bernard','Rayan',31),
(26,'Moreau','Laura',32),
(27,'Martin','Lea',33),
(28,'Simon','Louis',34),
(29,'Moreau','Victor',35),
(30,'Morel','Rayan',36),
(31,'Lambert','Lina',37),
(32,'Bonnet','Hugo',38),
(33,'Leroy','Lucas',39),
(34,'Richard','Laura',40),
(35,'Dupont','Victor',41),
(36,'Fournier','Adam',42),
(37,'Bonnet','Lina',43),
(38,'Richard','Sarah',44),
(39,'Fournier','Mila',45),
(40,'Moreau','Gabriel',46),
(41,'Robert','Lucas',47),
(42,'Martin','Chloe',48),
(43,'Morel','Gabriel',49),
(44,'Bernard','Lea',50),
(45,'Richard','Eva',51),
(46,'Morel','Hugo',52),
(47,'Lambert','Maxime',53),
(48,'Fontaine','Maxime',54),
(49,'Bonnet','Chloe',55),
(50,'Fournier','Chloe',56),
(51,'Lefebvre','Nora',57),
(52,'Morel','Eva',58),
(53,'Roux','Julie',59),
(54,'Leroy','Aaron',60),
(55,'Lefebvre','Noah',61),
(56,'Durand','Elsa',62),
(57,'Dupont','Rayan',63),
(58,'Durand','Jade',64),
(59,'Dubois','Adam',65),
(60,'Laurent','Nora',66),
(61,'Girard','Jade',67),
(62,'Fournier','Lea',68),
(63,'Moreau','Eva',69),
(64,'Roux','Alice',70),
(65,'Dubois','Julie',71),
(66,'Girard','Lea',72),
(67,'Leroy','Nora',73),
(68,'Leroy','Nina',74),
(69,'Bertrand','Lucas',75),
(70,'Laurent','Louis',76),
(71,'Martin','Aaron',77),
(72,'Moreau','Chloe',78),
(73,'Michel','Ethan',79),
(74,'David','Leo',80),
(75,'Durand','Paul',81),
(76,'Fontaine','Laura',82),
(77,'Dubois','Nora',83),
(78,'Martin','Nina',84),
(79,'Petit','Lucas',85),
(80,'Richard','Eva',86),
(81,'Fontaine','Alice',87),
(82,'Petit','Alice',88),
(83,'Fournier','Lucas',89),
(84,'Leroy','Louis',90),
(85,'Simon','Paul',91),
(86,'Michel','Alice',92),
(87,'Fontaine','Gabriel',93),
(88,'Roux','Lina',94),
(89,'Robert','Alice',95),
(90,'Durand','Lucas',96);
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
(1,3,'Laurent','Sarah'),
(2,4,'Martin','Sofia'),
(3,5,'Martin','Elsa'),
(4,6,'Girard','Paul');
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  KEY `user_roles_users_FK` (`user_id`),
  KEY `user_roles_role_FK` (`role_id`),
  CONSTRAINT `user_roles_role_FK` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`),
  CONSTRAINT `user_roles_users_FK` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES
(1,1),
(2,1),
(3,2),
(4,2),
(5,2),
(6,2),
(7,3),
(8,3),
(9,3),
(10,3),
(11,3),
(12,3),
(13,3),
(14,3),
(15,3),
(16,3),
(17,3),
(18,3),
(19,3),
(20,3),
(21,3),
(22,3),
(23,3),
(24,3),
(25,3),
(26,3),
(27,3),
(28,3),
(29,3),
(30,3),
(31,3),
(32,3),
(33,3),
(34,3),
(35,3),
(36,3),
(37,3),
(38,3),
(39,3),
(40,3),
(41,3),
(42,3),
(43,3),
(44,3),
(45,3),
(46,3),
(47,3),
(48,3),
(49,3),
(50,3),
(51,3),
(52,3),
(53,3),
(54,3),
(55,3),
(56,3),
(57,3),
(58,3),
(59,3),
(60,3),
(61,3),
(62,3),
(63,3),
(64,3),
(65,3),
(66,3),
(67,3),
(68,3),
(69,3),
(70,3),
(71,3),
(72,3),
(73,3),
(74,3),
(75,3),
(76,3),
(77,3),
(78,3),
(79,3),
(80,3),
(81,3),
(82,3),
(83,3),
(84,3),
(85,3),
(86,3),
(87,3),
(88,3),
(89,3),
(90,3),
(91,3),
(92,3),
(93,3),
(94,3),
(95,3),
(96,3);
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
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
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'admin1@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(2,'admin2@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(3,'teacher1@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(4,'teacher2@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(5,'teacher3@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(6,'teacher4@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(7,'student1@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(8,'student2@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(9,'student3@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(10,'student4@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(11,'student5@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(12,'student6@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(13,'student7@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(14,'student8@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(15,'student9@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(16,'student10@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(17,'student11@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(18,'student12@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(19,'student13@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(20,'student14@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(21,'student15@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(22,'student16@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(23,'student17@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(24,'student18@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(25,'student19@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(26,'student20@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(27,'student21@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(28,'student22@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(29,'student23@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(30,'student24@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(31,'student25@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(32,'student26@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(33,'student27@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(34,'student28@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(35,'student29@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(36,'student30@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(37,'student31@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(38,'student32@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(39,'student33@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(40,'student34@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(41,'student35@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(42,'student36@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(43,'student37@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(44,'student38@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(45,'student39@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(46,'student40@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(47,'student41@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(48,'student42@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(49,'student43@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(50,'student44@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(51,'student45@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(52,'student46@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(53,'student47@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(54,'student48@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(55,'student49@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(56,'student50@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(57,'student51@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(58,'student52@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(59,'student53@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(60,'student54@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(61,'student55@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(62,'student56@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(63,'student57@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(64,'student58@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(65,'student59@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(66,'student60@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(67,'student61@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(68,'student62@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(69,'student63@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(70,'student64@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(71,'student65@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(72,'student66@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(73,'student67@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(74,'student68@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(75,'student69@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(76,'student70@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(77,'student71@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(78,'student72@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(79,'student73@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(80,'student74@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(81,'student75@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(82,'student76@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(83,'student77@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(84,'student78@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(85,'student79@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(86,'student80@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(87,'student81@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(88,'student82@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(89,'student83@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(90,'student84@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(91,'student85@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(92,'student86@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(93,'student87@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(94,'student88@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(95,'student89@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239'),
(96,'student90@school.edu','scrypt:32768:8:1$zEbAHs4lzE2mePpn$625fc3be51b41f59b7628ee47dd8bd0e86f30d08e6c16aae099e0d8cede390f3ef62df9158b115b7bc3f4cc4399ffd60788b5c77ac01b8edd19582583ffb3239');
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

-- Dump completed on 2025-11-27 12:12:42
