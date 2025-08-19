-- --------------------------------------------------------
-- Хост:                         127.0.0.1
-- Версия сервера:               10.7.5-MariaDB - mariadb.org binary distribution
-- Операционная система:         Win64
-- HeidiSQL Версия:              12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Дамп структуры базы данных phpVacancy
CREATE DATABASE IF NOT EXISTS `phpVacancy` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `phpVacancy`;

-- Дамп структуры для таблица phpVacancy.subthemes
CREATE TABLE IF NOT EXISTS `subthemes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `theme` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `theme` (`theme`),
  CONSTRAINT `subthemes_ibfk_1` FOREIGN KEY (`theme`) REFERENCES `themes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Дамп данных таблицы phpVacancy.subthemes: ~5 rows (приблизительно)
INSERT INTO `subthemes` (`id`, `title`, `content`, `theme`) VALUES
	(1, 'Тема 1.1', 'Содержание для темы 1 подтемы 1', 1),
	(2, 'Тема 1.2', 'Содержание для темы 1 подтемы 2', 1),
	(3, 'Тема 2.1', 'Содержание для темы 2 подтемы 1', 2),
	(4, 'Тема 2.2', 'Содержание для темы 2 подтемы 2', 2),
	(5, 'Тема 2.3', 'Содержание для темы 2 подтемы 3', 2);

-- Дамп структуры для таблица phpVacancy.themes
CREATE TABLE IF NOT EXISTS `themes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Дамп данных таблицы phpVacancy.themes: ~2 rows (приблизительно)
INSERT INTO `themes` (`id`, `title`) VALUES
	(1, 'Тема 1'),
	(2, 'Тема 2');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
