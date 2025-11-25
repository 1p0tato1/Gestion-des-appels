/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump & DATA GENERATION SCRIPT
-- Server version 11.8.4-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

-- ------------------------------------------------------
-- 1. NETTOYAGE ET CRÉATION DE LA STRUCTURE
-- ------------------------------------------------------

DROP TABLE IF EXISTS `attendance`;
DROP TABLE IF EXISTS `course_groups`;
DROP TABLE IF EXISTS `courses`;
DROP TABLE IF EXISTS `student_groups`;
DROP TABLE IF EXISTS `students`;
DROP TABLE IF EXISTS `teachers`;
DROP TABLE IF EXISTS `groups`;
DROP TABLE IF EXISTS `users`;

-- Création des tables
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
-- 2. GÉNÉRATION DES DONNÉES (PROCÉDURE STOCKÉE)
-- ------------------------------------------------------

DELIMITER $$

DROP PROCEDURE IF EXISTS GenerateData$$
CREATE PROCEDURE GenerateData()
BEGIN
    -- Configuration
    DECLARE v_users_count INT DEFAULT 100;
    DECLARE v_groups_count INT DEFAULT 5;
    DECLARE v_courses_count INT DEFAULT 50;
    
    DECLARE v_i INT DEFAULT 1;
    DECLARE v_j INT;
    DECLARE v_role VARCHAR(50);
    DECLARE v_first_name VARCHAR(100);
    DECLARE v_last_name VARCHAR(100);
    DECLARE v_email VARCHAR(150);
    DECLARE v_module VARCHAR(100);
    
    -- Variables pour IDs
    DECLARE v_min_teacher INT;
    DECLARE v_max_teacher INT;
    DECLARE v_rand_teacher INT;
    DECLARE v_min_group INT;
    DECLARE v_max_group INT;
    DECLARE v_rand_group INT;
    DECLARE v_min_course INT;
    DECLARE v_max_course INT;
    DECLARE v_min_student INT;
    DECLARE v_max_student INT;

    -- Listes (TEXTE LONG)
    -- Prénoms (First Names)
    DECLARE lst_first TEXT DEFAULT 'Alice,Bob,Charlie,Diana,Ethan,Fiona,Georges,Heloise,Ivan,Julie,Kevin,Laura,Maxime,Nina,Oscar,Perrine,Quentin,Rose,Simon,Tess,Ugo,Victoria,William,Xavier,Yara,Zoe,Arthur,Lea,Lucas,Manon,Thomas,Camille,Nicolas,Marie,Julien,Sarah,Alexandre,Chloe';
    
    -- Noms de famille (Last Names) - BIEN DISTINCTS
    DECLARE lst_last TEXT DEFAULT 'DUBOIS,LEFEVRE,MARTIN,BERNARD,THOMAS,PETIT,ROBERT,RICHARD,DURAND,LEROY,MOREAU,SIMONET,LAURENT,MICHEL,GARCIA,DAVID,BERTRAND,ROUX,VINCENT,FOURNIER,LEMOINE,CHEVALIER,RIVIERE,DUPUIS,HUBERT,BLANC,GARNIER,FAURE,ROUSSEAU,GUERIN,BOYER,MATHIEU';

    -- Modules
    DECLARE lst_modules TEXT DEFAULT 'Base de Donnees,Developpement Web,Algorithmique,Reseaux,Anglais Technique,Gestion de Projet,UML,Systemes d Exploitation,Securite,Mathematiques';
    
    -- Statuts
    DECLARE lst_status TEXT DEFAULT 'Present,Absent Justifie,Absent,Retard';

    -- =============================================
    -- A. USERS, TEACHERS, STUDENTS
    -- =============================================
    SET v_i = 1;
    WHILE v_i <= v_users_count DO
        -- Choix du rôle (20% profs, 80% étudiants)
        IF (RAND() < 0.2) THEN 
            SET v_role = 'teacher';
        ELSE 
            SET v_role = 'student';
        END IF;

        -- Extraction aléatoire Prénom
        SET v_first_name = SUBSTRING_INDEX(SUBSTRING_INDEX(lst_first, ',', FLOOR(1 + RAND() * (LENGTH(lst_first) - LENGTH(REPLACE(lst_first, ',', '')) + 1))), ',', -1);
        
        -- Extraction aléatoire Nom
        SET v_last_name = SUBSTRING_INDEX(SUBSTRING_INDEX(lst_last, ',', FLOOR(1 + RAND() * (LENGTH(lst_last) - LENGTH(REPLACE(lst_last, ',', '')) + 1))), ',', -1);

        -- Email
        SET v_email = CONCAT(LOWER(v_first_name), '.', LOWER(v_last_name), v_i, '@school.com');

        -- Insertion User
        INSERT INTO users (email, password_hash, role) VALUES (v_email, 'hash123', v_role);
        SET @last_user_id = LAST_INSERT_ID();

        -- Dispatch dans table spécifique
        IF v_role = 'teacher' THEN
            INSERT INTO teachers (user_id, last_name, first_name) VALUES (@last_user_id, v_last_name, v_first_name);
        ELSE
            INSERT INTO students (user_id, last_name, first_name) VALUES (@last_user_id, v_last_name, v_first_name);
        END IF;

        SET v_i = v_i + 1;
    END WHILE;

    -- =============================================
    -- B. GROUPES
    -- =============================================
    SET v_i = 1;
    WHILE v_i <= v_groups_count DO
        INSERT INTO `groups` (`name`) VALUES (CONCAT('Groupe ', CHAR(64 + v_i))); -- Groupe A, B, C...
        SET v_i = v_i + 1;
    END WHILE;

    -- Récupérer les bornes d'ID
    SELECT MIN(id), MAX(id) INTO v_min_teacher, v_max_teacher FROM teachers;
    SELECT MIN(id), MAX(id) INTO v_min_group, v_max_group FROM `groups`;
    SELECT MIN(id), MAX(id) INTO v_min_student, v_max_student FROM students;

    -- =============================================
    -- C. COURS
    -- =============================================
    SET v_i = 1;
    WHILE v_i <= v_courses_count DO
        -- Random Teacher
        SET v_rand_teacher = FLOOR(v_min_teacher + RAND() * (v_max_teacher - v_min_teacher + 1));
        -- Random Module
        SET v_module = SUBSTRING_INDEX(SUBSTRING_INDEX(lst_modules, ',', FLOOR(1 + RAND() * (LENGTH(lst_modules) - LENGTH(REPLACE(lst_modules, ',', '')) + 1))), ',', -1);
        
        -- Dates
        SET @start_dt = DATE_ADD(NOW(), INTERVAL FLOOR(RAND() * 30) - 15 DAY); -- Entre -15 et +15 jours
        SET @end_dt = DATE_ADD(@start_dt, INTERVAL 2 HOUR);

        INSERT INTO courses (teacher_id, module_name, start_time, end_time) 
        VALUES (v_rand_teacher, v_module, @start_dt, @end_dt);
        
        SET v_i = v_i + 1;
    END WHILE;

    -- =============================================
    -- D. LIENS (Course_Groups, Student_Groups)
    -- =============================================
    
    -- 1. Lier chaque étudiant à 1 groupe au hasard
    SET v_i = v_min_student;
    WHILE v_i <= v_max_student DO
        SET v_rand_group = FLOOR(v_min_group + RAND() * (v_max_group - v_min_group + 1));
        INSERT IGNORE INTO student_groups (student_id, group_id) VALUES (v_i, v_rand_group);
        SET v_i = v_i + 1;
    END WHILE;

    -- 2. Lier chaque cours à 1 ou 2 groupes au hasard
    SELECT MIN(id), MAX(id) INTO v_min_course, v_max_course FROM courses;
    SET v_i = v_min_course;
    
    WHILE v_i <= v_max_course DO
        SET v_rand_group = FLOOR(v_min_group + RAND() * (v_max_group - v_min_group + 1));
        INSERT IGNORE INTO course_groups (course_id, group_id) VALUES (v_i, v_rand_group);
        
        -- Parfois ajouter un 2ème groupe
        IF (RAND() > 0.5) THEN
             SET v_rand_group = FLOOR(v_min_group + RAND() * (v_max_group - v_min_group + 1));
             INSERT IGNORE INTO course_groups (course_id, group_id) VALUES (v_i, v_rand_group);
        END IF;
        
        SET v_i = v_i + 1;
    END WHILE;

    -- =============================================
    -- E. ATTENDANCE (Génération massive)
    -- =============================================
    -- Pour chaque cours, récupérer les étudiants des groupes associés et générer une présence
    
    INSERT INTO attendance (course_id, student_id, status, is_validated)
    SELECT 
        c.id,
        sg.student_id,
        -- Choix statut aléatoire via ELT hack (ici plus simple avec CASE ou ELT car statuts fixes)
        ELT(FLOOR(1 + RAND() * 4), 'Present', 'Absent Justifie', 'Absent', 'Retard'),
        IF(c.end_time < NOW() AND RAND() > 0.1, 1, 0) -- Validé seulement si passé (90% chance)
    FROM courses c
    JOIN course_groups cg ON c.id = cg.course_id
    JOIN student_groups sg ON cg.group_id = sg.group_id;

END$$

DELIMITER ;

-- Exécution de la génération
CALL GenerateData();

-- Nettoyage de la procédure (optionnel)
DROP PROCEDURE IF EXISTS GenerateData;

/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;