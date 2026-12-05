-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         8.4.3 - MySQL Community Server - GPL
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para edutrack
CREATE DATABASE IF NOT EXISTS `edutrack` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `edutrack`;

-- Volcando estructura para tabla edutrack.asistencias
CREATE TABLE IF NOT EXISTS `asistencias` (
  `id_asistencia` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int DEFAULT NULL,
  `id_materia` int DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `estado` enum('presente','ausente','justificado') DEFAULT NULL,
  PRIMARY KEY (`id_asistencia`),
  KEY `id_estudiante` (`id_estudiante`),
  KEY `id_materia` (`id_materia`),
  CONSTRAINT `asistencias_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `asistencias_ibfk_2` FOREIGN KEY (`id_materia`) REFERENCES `materias` (`id_materia`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla edutrack.asistencias: ~8 rows (aproximadamente)
INSERT INTO `asistencias` (`id_asistencia`, `id_estudiante`, `id_materia`, `fecha`, `estado`) VALUES
	(5, 3, 5, '2026-04-04', 'presente'),
	(6, 4, 5, '2026-04-04', 'presente'),
	(7, 3, 5, '2026-04-05', 'ausente'),
	(8, 4, 5, '2026-04-05', 'presente'),
	(9, 6, 18, '2026-04-04', 'ausente'),
	(10, 8, 18, '2026-04-04', 'presente'),
	(11, 6, 18, '2026-05-04', 'presente'),
	(12, 8, 18, '2026-05-04', 'ausente'),
	(13, 6, 19, '2026-04-12', 'presente'),
	(14, 8, 19, '2026-04-12', 'presente');

-- Volcando estructura para tabla edutrack.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.cache: ~0 rows (aproximadamente)

-- Volcando estructura para tabla edutrack.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.cache_locks: ~0 rows (aproximadamente)

-- Volcando estructura para tabla edutrack.calificaciones
CREATE TABLE IF NOT EXISTS `calificaciones` (
  `id_calificacion` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int DEFAULT NULL,
  `id_materia` int DEFAULT NULL,
  `parcial` int DEFAULT NULL,
  `nota` decimal(5,2) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  PRIMARY KEY (`id_calificacion`),
  KEY `id_estudiante` (`id_estudiante`),
  KEY `id_materia` (`id_materia`),
  CONSTRAINT `calificaciones_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `calificaciones_ibfk_2` FOREIGN KEY (`id_materia`) REFERENCES `materias` (`id_materia`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla edutrack.calificaciones: ~4 rows (aproximadamente)
INSERT INTO `calificaciones` (`id_calificacion`, `id_estudiante`, `id_materia`, `parcial`, `nota`, `fecha`) VALUES
	(8, 3, 4, 1, 100.00, '2026-04-05'),
	(9, 6, 21, 1, 87.00, '2026-02-05'),
	(11, 8, 18, 2, 89.00, '2026-06-22'),
	(12, 8, 18, 2, 89.00, '2026-06-22');

-- Volcando estructura para tabla edutrack.entregas
CREATE TABLE IF NOT EXISTS `entregas` (
  `id_entrega` int NOT NULL AUTO_INCREMENT,
  `id_tarea` int DEFAULT NULL,
  `id_estudiante` int DEFAULT NULL,
  `fecha_entrega` date DEFAULT NULL,
  `estado` enum('entregado','pendiente','tarde') DEFAULT NULL,
  `archivo` varchar(255) DEFAULT NULL,
  `nombre_archivo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_entrega`),
  KEY `id_tarea` (`id_tarea`),
  KEY `id_estudiante` (`id_estudiante`),
  CONSTRAINT `entregas_ibfk_1` FOREIGN KEY (`id_tarea`) REFERENCES `tareas` (`id_tarea`),
  CONSTRAINT `entregas_ibfk_2` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla edutrack.entregas: ~2 rows (aproximadamente)
INSERT INTO `entregas` (`id_entrega`, `id_tarea`, `id_estudiante`, `fecha_entrega`, `estado`, `archivo`, `nombre_archivo`) VALUES
	(5, 5, 6, '2026-06-20', 'tarde', 'entregas/7ywwhQM0uIxO742brrJCxIrkFeOxCHlmvT9dHx3H.pptx', 'EduTrack Avance Backend.pptx'),
	(6, 6, 6, '2026-06-20', 'entregado', 'entregas/p0yZKgDIfE6BFnk5rtmircPVp2Rsz4NPyvnUHoBt.png', 'screencapture-aldogabrielflores017-svg-github-io-EduTrack-2026-06-15-09_36_50.png');

-- Volcando estructura para tabla edutrack.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.failed_jobs: ~0 rows (aproximadamente)

-- Volcando estructura para tabla edutrack.inscripciones
CREATE TABLE IF NOT EXISTS `inscripciones` (
  `id_inscripcion` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int DEFAULT NULL,
  `id_materia` int DEFAULT NULL,
  `fecha_inscripcion` date DEFAULT NULL,
  PRIMARY KEY (`id_inscripcion`),
  KEY `id_estudiante` (`id_estudiante`),
  KEY `id_materia` (`id_materia`),
  CONSTRAINT `inscripciones_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `inscripciones_ibfk_2` FOREIGN KEY (`id_materia`) REFERENCES `materias` (`id_materia`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla edutrack.inscripciones: ~0 rows (aproximadamente)

-- Volcando estructura para tabla edutrack.instituciones
CREATE TABLE IF NOT EXISTS `instituciones` (
  `id_institucion` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `departamento` varchar(255) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_institucion`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla edutrack.instituciones: ~64 rows (aproximadamente)
INSERT INTO `instituciones` (`id_institucion`, `nombre`, `departamento`, `direccion`, `telefono`, `email`) VALUES
	(1, 'Colegio San Andrés', 'La Paz', 'Av. Arce 123, La Paz', '22345678', 'info@sanandres.edu.bo'),
	(2, 'Universidad Privada Bolivia', 'La Paz', 'Calle Loayza 456, La Paz', '22987654', 'contacto@upb.edu.bo'),
	(3, 'Universidad Privada del Valle - Univalle', 'Cochabamba', 'Cochabamba, Bolivia', '4458888', 'info@univalle.edu'),
	(4, 'Universidad Mayor de San Andrés - UMSA', 'La Paz', 'La Paz, Bolivia', '2441000', 'info@umsa.bo'),
	(5, 'Universidad Católica Boliviana - UCB', 'La Paz', 'La Paz, Bolivia', '2782222', 'info@ucb.edu.bo'),
	(6, 'Colegio Don Bosco', 'Cochabamba', 'La Paz, Bolivia', '2491234', 'info@donbosco.edu.bo'),
	(7, 'Colegio La Salle', 'La Paz', 'Cochabamba, Bolivia', '4225566', 'info@lasalle.edu.bo'),
	(8, 'Colegio Alemán Mariscal Braun', 'Cochabamba', 'La Paz, Bolivia', '2792500', 'info@cmb.edu.bo'),
	(9, 'Universidad Privada Boliviana - UPB', 'Cochabamba', 'Cochabamba, Bolivia', '4243838', 'info@upb.edu'),
	(10, 'Universidad Autónoma Gabriel René Moreno - UAGRM', 'Santa Cruz', 'Santa Cruz, Bolivia', '3336000', 'info@uagrm.edu.bo'),
	(11, 'Universidad Privada de Santa Cruz - UPSA', 'Santa Cruz', 'Santa Cruz, Bolivia', '3464000', 'info@upsa.edu.bo'),
	(12, 'Colegio San Ignacio', 'Santa Cruz', 'Santa Cruz, Bolivia', '3321234', 'info@sanignacio.edu.bo'),
	(13, 'Universidad Técnica de Oruro - UTO', 'Oruro', 'Oruro, Bolivia', '5250000', 'info@uto.edu.bo'),
	(14, 'Colegio Nacional Bolívar', 'Oruro', 'Oruro, Bolivia', '5221234', 'info@bolivar.edu.bo'),
	(15, 'Universidad Autónoma Tomás Frías - UATF', 'Potosí', 'Potosí, Bolivia', '6222000', 'info@uatf.edu.bo'),
	(16, 'Colegio Sagrado Corazón', 'Potosí', 'Potosí, Bolivia', '6221234', 'info@sagradocorazon.edu.bo'),
	(17, 'Universidad Mayor Real y Pontificia de San Francisco Xavier - USFX', 'Sucre', 'Sucre, Bolivia', '6460000', 'info@usfx.edu.bo'),
	(18, 'Colegio Nacional Junín', 'Sucre', 'Sucre, Bolivia', '6441234', 'info@junin.edu.bo'),
	(19, 'Universidad Autónoma Juan Misael Saracho - UAJMS', 'Tarija', 'Tarija, Bolivia', '6664000', 'info@uajms.edu.bo'),
	(20, 'Colegio Don Bosco Tarija', 'Tarija', 'Tarija, Bolivia', '6661234', 'info@donboscotarija.edu.bo'),
	(21, 'Universidad Autónoma del Beni - UAB', 'Beni', 'Trinidad, Bolivia', '4620000', 'info@uab.edu.bo'),
	(22, 'Colegio Nacional 24 de Septiembre', 'Beni', 'Trinidad, Bolivia', '4621234', 'info@24septiembre.edu.bo'),
	(23, 'Universidad Amazónica de Pando - UAP', 'Pando', 'Cobija, Bolivia', '8420000', 'info@uap.edu.bo'),
	(24, 'Colegio Nacional Germán Busch', 'Pando', 'Cobija, Bolivia', '8421234', 'info@germanbusch.edu.bo'),
	(25, 'Colegio San Calixto', 'La Paz', 'La Paz, Bolivia', '2441234', 'info@sancalixto.edu.bo'),
	(26, 'Colegio San Ignacio de Loyola', 'La Paz', 'La Paz, Bolivia', '2451234', 'info@sanignaciolp.edu.bo'),
	(27, 'Colegio Sagrados Corazones', 'La Paz', 'La Paz, Bolivia', '2461234', 'info@sagradoslp.edu.bo'),
	(28, 'Colegio Santa María', 'La Paz', 'La Paz, Bolivia', '2471234', 'info@santamarialp.edu.bo'),
	(29, 'Colegio Montaña', 'La Paz', 'La Paz, Bolivia', '2481234', 'info@montana.edu.bo'),
	(30, 'Colegio Santa Ana', 'La Paz', 'La Paz, Bolivia', '2491235', 'info@santaana.edu.bo'),
	(31, 'Colegio Franco Boliviano', 'La Paz', 'La Paz, Bolivia', '2491236', 'info@francoboliviano.edu.bo'),
	(32, 'Colegio Calvert', 'La Paz', 'La Paz, Bolivia', '2491237', 'info@calvert.edu.bo'),
	(33, 'Universidad de Aquino Bolivia - UDABOL', 'La Paz', 'La Paz, Bolivia', '2441111', 'info@udabol.edu.bo'),
	(34, 'Universidad NUR', 'La Paz', 'La Paz, Bolivia', '2442222', 'info@nur.edu.bo'),
	(35, 'Universidad Franz Tamayo - UNIFRANZ', 'La Paz', 'La Paz, Bolivia', '2443333', 'info@unifranz.edu.bo'),
	(36, 'Colegio San Ignacio', 'Cochabamba', 'Cochabamba, Bolivia', '4441234', 'info@sanignaciocbba.edu.bo'),
	(37, 'Colegio San Agustín', 'Cochabamba', 'Cochabamba, Bolivia', '4451234', 'info@sanagustin.edu.bo'),
	(38, 'Colegio Sagrado Corazón Cochabamba', 'Cochabamba', 'Cochabamba, Bolivia', '4461234', 'info@sagradocbba.edu.bo'),
	(39, 'Colegio Santa Rosa', 'Cochabamba', 'Cochabamba, Bolivia', '4471234', 'info@santarosacbba.edu.bo'),
	(40, 'Colegio Don Bosco Cochabamba', 'Cochabamba', 'Cochabamba, Bolivia', '4481234', 'info@donboscocbba.edu.bo'),
	(41, 'Colegio Santa María Cochabamba', 'Cochabamba', 'Cochabamba, Bolivia', '4491234', 'info@santamariacbba.edu.bo'),
	(42, 'Colegio San Simón', 'Cochabamba', 'Cochabamba, Bolivia', '4431234', 'info@sansimoncbba.edu.bo'),
	(43, 'Universidad Mayor de San Simón - UMSS', 'Cochabamba', 'Cochabamba, Bolivia', '4230000', 'info@umss.edu.bo'),
	(44, 'Universidad UNIFRANZ Cochabamba', 'Cochabamba', 'Cochabamba, Bolivia', '4231111', 'info@unifranzcbba.edu.bo'),
	(45, 'Colegio Andrés de Santa Cruz', 'Santa Cruz', 'Santa Cruz, Bolivia', '3331234', 'info@andressantacruz.edu.bo'),
	(46, 'Colegio San Francisco de Asís', 'Santa Cruz', 'Santa Cruz, Bolivia', '3341234', 'info@sanfranciscoscz.edu.bo'),
	(47, 'Colegio Sagrado Corazón Santa Cruz', 'Santa Cruz', 'Santa Cruz, Bolivia', '3351234', 'info@sagradoscz.edu.bo'),
	(48, 'Colegio Santa Cruz', 'Santa Cruz', 'Santa Cruz, Bolivia', '3361234', 'info@colegiosantacruz.edu.bo'),
	(49, 'Colegio Los Pinos', 'Santa Cruz', 'Santa Cruz, Bolivia', '3371234', 'info@lospinos.edu.bo'),
	(50, 'Colegio Alemán Santa Cruz', 'Santa Cruz', 'Santa Cruz, Bolivia', '3381234', 'info@alemanscz.edu.bo'),
	(51, 'Colegio Anglo Americano', 'Santa Cruz', 'Santa Cruz, Bolivia', '3391234', 'info@angloamericano.edu.bo'),
	(52, 'Universidad Privada del Valle - Univalle Santa Cruz', 'Santa Cruz', 'Santa Cruz, Bolivia', '3461234', 'info@univalleScz.edu.bo'),
	(53, 'Universidad NUR Santa Cruz', 'Santa Cruz', 'Santa Cruz, Bolivia', '3462222', 'info@nurscz.edu.bo'),
	(54, 'Colegio Sagrado Corazón Oruro', 'Oruro', 'Oruro, Bolivia', '5231234', 'info@sagradooruro.edu.bo'),
	(55, 'Colegio San Felipe Neri Oruro', 'Oruro', 'Oruro, Bolivia', '5241234', 'info@sanfelipe.edu.bo'),
	(56, 'Colegio Don Bosco Oruro', 'Oruro', 'Oruro, Bolivia', '5251234', 'info@donboscooruro.edu.bo'),
	(57, 'Colegio San Agustín Potosí', 'Potosí', 'Potosí, Bolivia', '6231234', 'info@sanagustinpotosi.edu.bo'),
	(58, 'Colegio Don Bosco Potosí', 'Potosí', 'Potosí, Bolivia', '6241234', 'info@donboscopsi.edu.bo'),
	(59, 'Colegio San Francisco Sucre', 'Sucre', 'Sucre, Bolivia', '6451234', 'info@sanfranciscosucre.edu.bo'),
	(60, 'Colegio Santa Ana Sucre', 'Sucre', 'Sucre, Bolivia', '6461234', 'info@santaanasucre.edu.bo'),
	(61, 'Colegio San Luis Tarija', 'Tarija', 'Tarija, Bolivia', '6671234', 'info@sanluistarija.edu.bo'),
	(62, 'Colegio San Francisco Tarija', 'Tarija', 'Tarija, Bolivia', '6681234', 'info@sanfranciscotarija.edu.bo'),
	(63, 'Colegio San José Beni', 'Beni', 'Trinidad, Bolivia', '4631234', 'info@sanjosebeni.edu.bo'),
	(64, 'Colegio Santa Cruz Pando', 'Pando', 'Cobija, Bolivia', '8431234', 'info@santacruzpando.edu.bo');

-- Volcando estructura para tabla edutrack.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.jobs: ~0 rows (aproximadamente)

-- Volcando estructura para tabla edutrack.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.job_batches: ~0 rows (aproximadamente)

-- Volcando estructura para tabla edutrack.materias
CREATE TABLE IF NOT EXISTS `materias` (
  `id_materia` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text,
  `id_docente` int DEFAULT NULL,
  `id_institucion` int DEFAULT NULL,
  `dia` varchar(255) DEFAULT NULL,
  `hora_inicio` time DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `aula` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_materia`),
  KEY `id_docente` (`id_docente`),
  KEY `id_institucion` (`id_institucion`),
  CONSTRAINT `materias_ibfk_1` FOREIGN KEY (`id_docente`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `materias_ibfk_2` FOREIGN KEY (`id_institucion`) REFERENCES `instituciones` (`id_institucion`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla edutrack.materias: ~22 rows (aproximadamente)
INSERT INTO `materias` (`id_materia`, `nombre`, `descripcion`, `id_docente`, `id_institucion`, `dia`, `hora_inicio`, `hora_fin`, `aula`) VALUES
	(4, 'Matemáticas', 'Álgebra y cálculo', 2, 1, 'Lunes', '08:00:00', '09:30:00', 'Aula 12'),
	(5, 'Inglés', 'Idioma extranjero', 2, 1, 'Martes', '08:00:00', '09:30:00', 'Aula 12'),
	(7, 'Lenguaje', 'Comunicación y literatura', 2, 1, 'Lunes', '09:30:00', '11:00:00', 'Aula 12'),
	(8, 'Historia', 'Historia universal y de Bolivia', 2, 1, 'Miércoles', '08:00:00', '09:30:00', 'Aula 12'),
	(9, 'Ciencias Naturales', 'Biología y medio ambiente', 2, 1, 'Martes', '09:30:00', '11:00:00', 'Lab. Ciencias'),
	(10, 'Educación Física', 'Actividad física y deportes', 2, 1, 'Viernes', '08:00:00', '09:30:00', 'Cancha'),
	(12, 'Física', 'Física básica', 2, 1, 'Miércoles', '09:30:00', '11:00:00', 'Lab. Ciencias'),
	(13, 'Química', 'Química básica', 2, 1, 'Jueves', '08:00:00', '09:30:00', 'Lab. Ciencias'),
	(14, 'Geografía', 'Geografía de Bolivia y el mundo', 2, 1, 'Jueves', '09:30:00', '11:00:00', 'Aula 12'),
	(15, 'Arte', 'Expresión artística', 2, 1, 'Viernes', '09:30:00', '11:00:00', 'Aula de Arte'),
	(16, 'Religión', 'Valores y ética', 2, 1, 'Miércoles', '11:00:00', '12:00:00', 'Aula 12'),
	(17, 'Programación I', 'Fundamentos de programación', 5, 2, 'Lunes', '07:00:00', '09:00:00', 'Lab. Sistemas 1'),
	(18, 'Programación Web I', 'Desarrollo web frontend', 5, 2, 'Martes', '07:00:00', '09:00:00', 'Lab. Sistemas 2'),
	(19, 'Base de Datos I', 'Diseño y gestión de BD', 5, 2, 'Miércoles', '07:00:00', '09:00:00', 'Lab. Sistemas 1'),
	(20, 'Inglés Técnico I', 'Inglés aplicado a sistemas', 5, 2, 'Lunes', '09:00:00', '11:00:00', 'Aula 304'),
	(21, 'Fundamentos de Desarrollo de Software', 'Introducción al desarrollo', 5, 2, 'Jueves', '07:00:00', '09:00:00', 'Aula 304'),
	(22, 'Matemática Computacional', 'Matemáticas para sistemas', 5, 2, 'Viernes', '07:00:00', '09:00:00', 'Aula 304'),
	(23, 'Recreo', 'Descanso estudiantil', NULL, 1, 'Lunes', '11:00:00', '11:30:00', 'Patio'),
	(24, 'Recreo', 'Descanso estudiantil', NULL, 1, 'Martes', '11:00:00', '11:30:00', 'Patio'),
	(25, 'Recreo', 'Descanso estudiantil', NULL, 1, 'Miércoles', '11:00:00', '11:30:00', 'Patio'),
	(26, 'Recreo', 'Descanso estudiantil', NULL, 1, 'Jueves', '11:00:00', '11:30:00', 'Patio'),
	(27, 'Recreo', 'Descanso estudiantil', NULL, 1, 'Viernes', '11:00:00', '11:30:00', 'Patio');

-- Volcando estructura para tabla edutrack.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.migrations: ~6 rows (aproximadamente)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(4, '0001_01_01_000000_create_users_table', 1),
	(5, '0001_01_01_000001_create_cache_table', 1),
	(6, '0001_01_01_000002_create_jobs_table', 1),
	(7, '2026_06_17_121933_create_sessions_table', 1),
	(8, '2026_06_20_223211_add_archivo_to_entregas_table', 2),
	(9, '2026_06_20_224135_add_horario_to_materias_table', 3),
	(10, '2026_06_21_002713_add_departamento_to_instituciones_table', 4);

-- Volcando estructura para tabla edutrack.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.password_reset_tokens: ~0 rows (aproximadamente)

-- Volcando estructura para tabla edutrack.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.sessions: ~5 rows (aproximadamente)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('9o6bDLwXAx68I3xyk6c6ZPjj3JAAAjCyqlFxkcxa', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJDRDJhUmxJcWNseUZnOE1kU2tuSVNtS0JEaG9SWVhHTVdQbUFjaUF2IiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1781998611),
	('b53uv21u5T4emObQW2xd0ahgAWxkJRif595vo33I', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJINDdWQjFxV1ZRUkRURFRiRkpiUkV3ZW5NWUhIQVhUbE9SRFl6V2JJIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2Rhc2hib2FyZCIsInJvdXRlIjoiZGFzaGJvYXJkIn0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxfQ==', 1782002683),
	('CgXmZbgYjPHgZ3fOFoIHIDTBNk4WNdMd05aj7AmQ', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJMMmQwVjJTMUVCQzlUcm5IRGlqZ3ZmWFRXeGZ2OVRGbHNoa0tiN09iIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2Rhc2hib2FyZCJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL3JlcG9ydGVzIiwicm91dGUiOiJyZXBvcnRlcy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxfQ==', 1782166428),
	('nztlnItmQZZUdRRyCD0avOgMvHRNKlBBqLjB9iSU', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJKNUdFdXFJeXhTYXdVWUcyZDRaZjc5dW0yT0hub2gwRTJ2SDNMZGFzIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAiLCJyb3V0ZSI6ImhvbWUifX0=', 1781998745),
	('ZGzgG6cFrxnTLSjXf7aTbg0wIWsAlh9lXlmkhoCR', 11, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI5OHhOemdyWU1rbFdYWXh2QWZVQjBOMWp3ajZVWEE3NGh6ZUxoMVVCIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2Rhc2hib2FyZCJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL3JlcG9ydGVzIiwicm91dGUiOiJyZXBvcnRlcy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxMX0=', 1782164264);

-- Volcando estructura para tabla edutrack.tareas
CREATE TABLE IF NOT EXISTS `tareas` (
  `id_tarea` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text,
  `fecha_limite` date DEFAULT NULL,
  `id_materia` int DEFAULT NULL,
  PRIMARY KEY (`id_tarea`),
  KEY `id_materia` (`id_materia`),
  CONSTRAINT `tareas_ibfk_1` FOREIGN KEY (`id_materia`) REFERENCES `materias` (`id_materia`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla edutrack.tareas: ~2 rows (aproximadamente)
INSERT INTO `tareas` (`id_tarea`, `titulo`, `descripcion`, `fecha_limite`, `id_materia`) VALUES
	(4, 'Practica #3', 'Hacer ejercicios del libro del baldor de la pagina 98-103', '2026-04-04', 4),
	(5, 'Momento Evaluativo', 'Enviar Foto De Su Examen', '2026-03-05', 21),
	(6, 'tarea', 'enviar una foto', '2026-06-22', 20);

-- Volcando estructura para tabla edutrack.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla edutrack.users: ~0 rows (aproximadamente)

-- Volcando estructura para tabla edutrack.usuarios
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `rol` enum('estudiante','docente','administrador') NOT NULL,
  `id_institucion` int DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `email` (`email`),
  KEY `id_institucion` (`id_institucion`),
  CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_institucion`) REFERENCES `instituciones` (`id_institucion`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla edutrack.usuarios: ~8 rows (aproximadamente)
INSERT INTO `usuarios` (`id_usuario`, `nombre`, `apellido`, `email`, `contrasena`, `rol`, `id_institucion`) VALUES
	(1, 'Carlos', 'Mamani', 'carlos@edutrack.edu.bo', '1234', 'administrador', 1),
	(2, 'Luis', 'Quispe', 'luis@edutrack.edu.bo', '1234', 'docente', 1),
	(3, 'Ana', 'Flores', 'ana@edutrack.edu.bo', '1234', 'estudiante', 1),
	(4, 'Pedro', 'Huanca', 'pedro@edutrack.edu.bo', '1234', 'estudiante', 1),
	(5, 'Maria', 'Lopez', 'maria@edutrack.edu.bo', '1234', 'docente', 2),
	(6, 'Sofia', 'Condori', 'sofia@edutrack.edu.bo', '1234', 'estudiante', 2),
	(8, 'Aldo', 'Flores Maquera', 'aldogabrielflores@gmail.com', 'todosunidos202', 'estudiante', 2),
	(9, 'Edwin', 'Aguilar', 'randomsquad334@gmail.com', '123456', 'docente', 2),
	(10, 'Teresa Jimena', 'Maquera Choque', 'teresajimena.maquerachoque@edutrack.edu.bo', '1234', 'estudiante', 2),
	(11, 'Roberto', 'Vargas', 'roberto@edutrack.edu.bo', '1234', 'administrador', 2);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
