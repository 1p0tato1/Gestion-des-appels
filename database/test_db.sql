/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump & DATA GENERATION SCRIPT
-- Server version	11.8.4-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

-- ------------------------------------------------------
-- 1. NETTOYAGE ET CRÉATION DE LA STRUCTURE
-- ------------------------------------------------------

-- Reset des tables pour repartir propre
DROP TABLE IF EXISTS `attendance`;
DROP TABLE IF EXISTS `course_groups`;
DROP TABLE IF EXISTS `courses`;
DROP TABLE IF EXISTS `student_groups`;
DROP TABLE IF EXISTS `students`;
DROP TABLE IF EXISTS `teachers`;
DROP TABLE IF EXISTS `course_groups`; -- Doublon sécurité
DROP TABLE IF EXISTS `groups`;
DROP TABLE IF EXISTS `users`;

-- Création des tables (Structure originale conservée)
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(100) DEFAULT NULL,
  `role` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `teachers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `teachers_users_FK` (`user_id`),
  CONSTRAINT `teachers_users_FK` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `students` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `students_users_FK` (`user_id`),
  CONSTRAINT `students_users_FK` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `courses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `teacher_id` int(11) NOT NULL,
  `module_name` varchar(100) DEFAULT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `courses_teachers_FK` (`teacher_id`),
  CONSTRAINT `courses_teachers_FK` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `course_groups` (
  `course_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`course_id`,`group_id`),
  KEY `course_groups_groups_FK` (`group_id`),
  CONSTRAINT `course_groups_courses_FK` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  CONSTRAINT `course_groups_groups_FK` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE `student_groups` (
  `student_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`student_id`,`group_id`),
  KEY `student_groups_groups_FK` (`group_id`),
  CONSTRAINT `student_groups_groups_FK` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`),
  CONSTRAINT `student_groups_students_FK` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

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

-- ------------------------------------------------------
-- 2. GÉNÉRATION DE DONNÉES FACTICES (Data Seeding)
-- ------------------------------------------------------

DELIMITER $$

INSERT INTO `users` (`id`, `email`, `password_hash`, `role`) VALUES
(1, 'prof@ecole.com',    'hash_secret', 'teacher'),
(2, 'alice@ecole.com',   'hash_secret', 'student'),
(3, 'bob@ecole.com',     'hash_secret', 'student'),
(4, 'charlie@ecole.com', 'hash_secret', 'student'),
(5, 'david@ecole.com',   'hash_secret', 'student'),
(6, 'eve@ecole.com',     'hash_secret', 'student');

-- 2.2 PROFESSEUR (Lié à User 1)
INSERT INTO `teachers` (`id`, `user_id`, `last_name`, `first_name`) VALUES
(1, 1, 'Dupont', 'Jean');

-- 2.3 ÉTUDIANTS (Liés aux Users 2-6)
INSERT INTO `students` (`id`, `user_id`, `last_name`, `first_name`) VALUES
(1, 2, 'Martin', 'Alice'),
(2, 3, 'Bernard', 'Bob'),
(3, 4, 'Thomas', 'Charlie'),
(4, 5, 'Petit', 'David'),
(5, 6, 'Robert', 'Eve');

-- 2.4 GROUPE
INSERT INTO `groups` (`id`, `name`) VALUES
(1, 'Groupe A - Info');

-- 2.5 LIENS ÉLÈVES -> GROUPE
INSERT INTO `student_groups` (`student_id`, `group_id`) VALUES
(1, 1), (2, 1), (3, 1), (4, 1), (5, 1);


-- 2.6 AGENDA DU PROF (Les 3 fameux cours pour tester les boutons)
-- ATTENTION : Utilisation de NOW() pour que ça marche quel que soit le jour du test

-- Cours 1 : Passé (Gris)
INSERT INTO `courses` (`teacher_id`, `module_name`, `start_time`, `end_time`) 
VALUES (1, 'Mathématiques (Terminé)', NOW() - INTERVAL 4 HOUR, NOW() - INTERVAL 2 HOUR);

-- Cours 2 : Actuel (Vert - Actif maintenant)
INSERT INTO `courses` (`teacher_id`, `module_name`, `start_time`, `end_time`) 
VALUES (1, 'Développement Web (ACTIF)', CONCAT(CURDATE(), ' 15:00:00'), CONCAT(CURDATE(), ' 16:00:00'));

-- Cours 3 : Futur (Bleu)
INSERT INTO `courses` (`teacher_id`, `module_name`, `start_time`, `end_time`) 
VALUES (1, 'Anglais (À venir)', NOW() + INTERVAL 5 HOUR, NOW() + INTERVAL 7 HOUR);


-- 2.7 LIENS COURS -> GROUPE (Sinon pas d'élèves à l'appel)
-- On suppose que les ID générés sont 1, 2 et 3
INSERT INTO `course_groups` (`course_id`, `group_id`) VALUES 
(1, 1),
(2, 1),
(3, 1);

-- === PHASE 4 (OPTIONNEL) : SIMULER UN APPEL DÉJÀ FAIT ===
-- Pour le cours passé (ID 1), on va dire que l'appel a été fait.
-- On suppose que l'étudiant 1 était présent et le 2 absent.


/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;