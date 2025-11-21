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

CREATE PROCEDURE GenerateFakeData()
BEGIN
    DECLARE i INT DEFAULT 0;
    DECLARE last_user_id INT;
    DECLARE last_course_id INT;
    DECLARE random_group_id INT;
    DECLARE random_teacher_id INT;
    
    -- 1. Créer les Groupes
    INSERT INTO `groups` (`name`) VALUES ('Groupe A (Dev)'), ('Groupe B (Reseau)'), ('Groupe C (Data)');
    
    -- 2. Créer 10 Professeurs
    SET i = 1;
    WHILE i <= 10 DO
        -- Créer User
        INSERT INTO `users` (email, password_hash, role) 
        VALUES (CONCAT('prof', i, '@ecole.fr'), SHA2(CONCAT('pass', i), 256), 'TEACHER');
        SET last_user_id = LAST_INSERT_ID();
        
        -- Créer Teacher
        INSERT INTO `teachers` (user_id, last_name, first_name)
        VALUES (last_user_id, ELT(FLOOR(1 + (RAND() * 5)), 'Dupont', 'Martin', 'Durand', 'Petit', 'Moreau'), 
                              ELT(FLOOR(1 + (RAND() * 5)), 'Jean', 'Pierre', 'Paul', 'Jacques', 'Marie'));
        SET i = i + 1;
    END WHILE;

    -- 3. Créer 50 Étudiants
    SET i = 1;
    WHILE i <= 50 DO
        -- Créer User
        INSERT INTO `users` (email, password_hash, role) 
        VALUES (CONCAT('etu', i, '@student.fr'), SHA2(CONCAT('pass', i), 256), 'STUDENT');
        SET last_user_id = LAST_INSERT_ID();
        
        -- Créer Student (Noms aléatoires basiques)
        INSERT INTO `students` (user_id, last_name, first_name)
        VALUES (last_user_id, 
                ELT(FLOOR(1 + (RAND() * 8)), 'Bernard', 'Dubois', 'Thomas', 'Robert', 'Richard', 'Petit', 'Simon', 'Michel'), 
                ELT(FLOOR(1 + (RAND() * 8)), 'Lucas', 'Léa', 'Léo', 'Chloé', 'Enzo', 'Manon', 'Louis', 'Camille'));
        
        -- Assigner l'étudiant à un groupe au hasard (1, 2 ou 3)
        SET random_group_id = FLOOR(1 + (RAND() * 3));
        INSERT INTO `student_groups` (student_id, group_id) VALUES (LAST_INSERT_ID(), random_group_id);
        
        SET i = i + 1;
    END WHILE;

    -- 4. Créer 100 Cours
    SET i = 1;
    WHILE i <= 100 DO
        -- Choisir un prof au hasard (entre 1 et 10)
        SET random_teacher_id = FLOOR(1 + (RAND() * 10));
        
        INSERT INTO `courses` (teacher_id, module_name, start_time, end_time)
        VALUES (
            random_teacher_id,
            ELT(FLOOR(1 + (RAND() * 5)), 'Mathematiques', 'Java Avancé', 'Base de données', 'Anglais', 'Gestion de projet'),
            DATE_ADD(NOW(), INTERVAL FLOOR(RAND() * 30) - 15 DAY), -- Date aléatoire +/- 15 jours
            DATE_ADD(NOW(), INTERVAL FLOOR(RAND() * 30) - 15 DAY)
        );
        SET last_course_id = LAST_INSERT_ID();
        
        -- Assigner le cours à un groupe au hasard
        SET random_group_id = FLOOR(1 + (RAND() * 3));
        INSERT INTO `course_groups` (course_id, group_id) VALUES (last_course_id, random_group_id);
        
        SET i = i + 1;
    END WHILE;

    -- 5. Générer l'Assiduité (Attendance)
    -- Pour chaque cours, on récupère le groupe, puis les étudiants de ce groupe, et on crée une ligne
    INSERT INTO `attendance` (course_id, student_id, status, is_validated)
    SELECT 
        c.id, 
        sg.student_id, 
        ELT(FLOOR(1 + (RAND() * 3)), 'PRESENT', 'ABSENT', 'RETARD'), -- Status aléatoire
        FLOOR(RAND() * 2) -- 0 ou 1
    FROM courses c
    JOIN course_groups cg ON c.id = cg.course_id
    JOIN student_groups sg ON cg.group_id = sg.group_id;

END$$

DELIMITER ;

-- Exécuter la procédure
CALL GenerateFakeData();

-- Nettoyer la procédure (optionnel)
DROP PROCEDURE GenerateFakeData;

/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;