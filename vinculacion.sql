CREATE DATABASE  IF NOT EXISTS `vinculacionint_proyectos_vinculacion` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `vinculacionint_proyectos_vinculacion`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: vinculacionint_proyectos_vinculacion
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `carreras`
--

DROP TABLE IF EXISTS `carreras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carreras` (
  `id_carrera` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('Activa','Inactiva') DEFAULT 'Activa',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_carrera`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carreras`
--

LOCK TABLES `carreras` WRITE;
/*!40000 ALTER TABLE `carreras` DISABLE KEYS */;
INSERT INTO `carreras` VALUES (1,'Desarrollo de Software','dakdasld','','2025-11-17 04:50:15'),(2,'Ingeniería de Software','Carrera enfocada en el desarrollo de sistemas y soluciones tecnológicas.','Activa','2025-11-26 13:59:24'),(3,'Administración de Empresas','Formación en gestión, finanzas y talento humano.','Activa','2025-11-26 13:59:24'),(4,'Ingeniería Civil','Diseño y construcción de infraestructura.','Activa','2025-11-26 13:59:24');
/*!40000 ALTER TABLE `carreras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configuracion_dashboard`
--

DROP TABLE IF EXISTS `configuracion_dashboard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuracion_dashboard` (
  `id_configuracion` int(11) NOT NULL AUTO_INCREMENT,
  `id_tema` int(11) NOT NULL,
  `id_periodo_academico` int(11) NOT NULL,
  `fecha_seleccion` timestamp NOT NULL DEFAULT current_timestamp(),
  `titulo` varchar(45) NOT NULL,
  PRIMARY KEY (`id_configuracion`),
  KEY `id_tema` (`id_tema`),
  KEY `configuracion_dashboard_ibfk_2_idx` (`id_periodo_academico`),
  CONSTRAINT `configuracion_dashboard_ibfk_1` FOREIGN KEY (`id_tema`) REFERENCES `temas` (`id_tema`) ON DELETE CASCADE,
  CONSTRAINT `configuracion_dashboard_ibfk_2` FOREIGN KEY (`id_periodo_academico`) REFERENCES `periodos_academicos` (`id_periodo`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuracion_dashboard`
--

LOCK TABLES `configuracion_dashboard` WRITE;
/*!40000 ALTER TABLE `configuracion_dashboard` DISABLE KEYS */;
INSERT INTO `configuracion_dashboard` VALUES (3,42,1,'2025-11-26 05:00:00','COORDINACIÓN DE VINCULACIÓN');
/*!40000 ALTER TABLE `configuracion_dashboard` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `docentes`
--

DROP TABLE IF EXISTS `docentes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `docentes` (
  `id_docente` int(11) NOT NULL AUTO_INCREMENT,
  `id_carrera` int(11) NOT NULL,
  `cedula` varchar(30) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `titulo_academico` varchar(255) DEFAULT NULL,
  `dependencia` varchar(255) DEFAULT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_docente`),
  UNIQUE KEY `cedula` (`cedula`),
  KEY `fk_docente_carrera` (`id_carrera`),
  CONSTRAINT `fk_docente_carrera` FOREIGN KEY (`id_carrera`) REFERENCES `carreras` (`id_carrera`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `docentes`
--

LOCK TABLES `docentes` WRITE;
/*!40000 ALTER TABLE `docentes` DISABLE KEYS */;
INSERT INTO `docentes` VALUES (1,1,'1708996541','Jorge Luis','Benalcázar','jbenalcazar@universidad.edu.ec','PhD en Ciencias de la Computación','Facultad de Ingeniería','Activo','2025-11-26 13:59:24'),(2,1,'1712345678','Ana Karina','Salgado','asalgado@universidad.edu.ec','Magíster en Inteligencia Artificial','Facultad de Ingeniería','Activo','2025-11-26 13:59:24'),(3,2,'0915487236','Roberto Carlos','Yépez','ryepez@universidad.edu.ec','Magíster en Finanzas','Facultad de Administrativas','Activo','2025-11-26 13:59:24');
/*!40000 ALTER TABLE `docentes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `docentes_fases`
--

DROP TABLE IF EXISTS `docentes_fases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `docentes_fases` (
  `id_docente_fase` int(11) NOT NULL AUTO_INCREMENT,
  `id_docente` int(11) NOT NULL,
  `id_fase` int(11) NOT NULL,
  `rol` enum('Responsable','Colaborador') DEFAULT 'Colaborador',
  `fecha_asignacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_docente_fase`),
  UNIQUE KEY `ux_docente_fase` (`id_docente`,`id_fase`),
  KEY `fk_df_fase` (`id_fase`),
  CONSTRAINT `fk_df_docente` FOREIGN KEY (`id_docente`) REFERENCES `docentes` (`id_docente`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_df_fase` FOREIGN KEY (`id_fase`) REFERENCES `fases` (`id_fase`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `docentes_fases`
--

LOCK TABLES `docentes_fases` WRITE;
/*!40000 ALTER TABLE `docentes_fases` DISABLE KEYS */;
INSERT INTO `docentes_fases` VALUES (1,1,1,'Responsable','2024-10-10 14:00:00'),(2,2,2,'Colaborador','2024-10-28 15:00:00');
/*!40000 ALTER TABLE `docentes_fases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documentos_fases`
--

DROP TABLE IF EXISTS `documentos_fases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documentos_fases` (
  `id_documento` int(11) NOT NULL AUTO_INCREMENT,
  `id_fase` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `tipo` enum('Informe','Acta','Evidencia','Otro') DEFAULT 'Otro',
  `archivo_url` varchar(500) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `fecha_subida` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_documento`),
  KEY `fk_df_doc_fase` (`id_fase`),
  CONSTRAINT `fk_df_doc_fase` FOREIGN KEY (`id_fase`) REFERENCES `fases` (`id_fase`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documentos_fases`
--

LOCK TABLES `documentos_fases` WRITE;
/*!40000 ALTER TABLE `documentos_fases` DISABLE KEYS */;
INSERT INTO `documentos_fases` VALUES (1,1,'Informe de Diagnóstico Inicial.pdf','Informe','/uploads/proyectos/1/fase1/informe_diag.pdf',NULL,'2024-10-31 21:00:00'),(2,2,'Registro de Asistencia Noviembre.pdf','Evidencia','/uploads/proyectos/1/fase2/asistencia_nov.pdf',NULL,'2024-11-30 22:00:00');
/*!40000 ALTER TABLE `documentos_fases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entidades_receptoras`
--

DROP TABLE IF EXISTS `entidades_receptoras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entidades_receptoras` (
  `id_entidad` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `representante_legal` varchar(255) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `canton` varchar(100) DEFAULT NULL,
  `provincia` varchar(100) DEFAULT NULL,
  `latitud` decimal(10,8) DEFAULT NULL,
  `longitud` decimal(11,8) DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_modificacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_entidad`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entidades_receptoras`
--

LOCK TABLES `entidades_receptoras` WRITE;
/*!40000 ALTER TABLE `entidades_receptoras` DISABLE KEYS */;
INSERT INTO `entidades_receptoras` VALUES (1,'GAD Parroquial de Calderón','Juan Carlos Pérez','Av. Carapungo y Giovanni Calles','Quito','Pichincha',-0.09874500,-78.42350000,'2025-11-26 13:59:24','2025-11-26 13:59:24'),(2,'Fundación Fe y Alegría Cayambe','Sor María Gómez','Calle Rocafuerte N45','Cayambe','Pichincha',0.04166700,-78.14520000,'2025-11-26 13:59:24','2025-11-26 13:59:24'),(3,'Asociación de Emprendedores de Ibarra','Luis Andrade','Calle Bolívar 4-56','Ibarra','Imbabura',0.35170000,-78.12230000,'2025-11-26 13:59:24','2025-11-26 13:59:24');
/*!40000 ALTER TABLE `entidades_receptoras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estudiantes`
--

DROP TABLE IF EXISTS `estudiantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estudiantes` (
  `id_estudiante` int(11) NOT NULL AUTO_INCREMENT,
  `cedula` varchar(30) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `id_carrera` int(11) NOT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_estudiante`),
  UNIQUE KEY `cedula` (`cedula`),
  KEY `fk_estudiante_carrera` (`id_carrera`),
  CONSTRAINT `fk_estudiante_carrera` FOREIGN KEY (`id_carrera`) REFERENCES `carreras` (`id_carrera`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estudiantes`
--

LOCK TABLES `estudiantes` WRITE;
/*!40000 ALTER TABLE `estudiantes` DISABLE KEYS */;
INSERT INTO `estudiantes` VALUES (1,'1725698741','Edison Javier','Zambrano Pilataxi','ejzambrano@est.universidad.edu.ec',1,'Activo','2025-11-26 13:59:24'),(2,'1721002548','Katherine Lizbeth','Guamán Toca','klguaman@est.universidad.edu.ec',1,'Activo','2025-11-26 13:59:24'),(3,'1004587963','Pedro Pablo','Jaramillo','ppjaramillo@est.universidad.edu.ec',2,'Activo','2025-11-26 13:59:24'),(4,'0604589321','Doménica','Cevallos','dcevallos@est.universidad.edu.ec',1,'Activo','2025-11-26 13:59:24');
/*!40000 ALTER TABLE `estudiantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fases`
--

DROP TABLE IF EXISTS `fases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fases` (
  `id_fase` int(11) NOT NULL AUTO_INCREMENT,
  `id_proyecto` int(11) DEFAULT NULL,
  `id_periodo` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('Pendiente','En ejecución','Finalizada') DEFAULT 'Pendiente',
  `publicado` tinyint(1) DEFAULT 0,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `banner` varchar(500) DEFAULT NULL,
  `cantidad_beneficiados` int(11) DEFAULT 0,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_modificacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_fase`),
  KEY `fk_fase_proyecto` (`id_proyecto`),
  KEY `fk_fase_periodo` (`id_periodo`),
  CONSTRAINT `fk_fase_periodo` FOREIGN KEY (`id_periodo`) REFERENCES `periodos_academicos` (`id_periodo`) ON UPDATE CASCADE,
  CONSTRAINT `fk_fase_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fases`
--

LOCK TABLES `fases` WRITE;
/*!40000 ALTER TABLE `fases` DISABLE KEYS */;
INSERT INTO `fases` VALUES (1,1,2,'Fase 1: Diagnóstico y Preparación','Levantamiento de línea base y preparación de manuales.','Finalizada',1,'2024-10-15','2024-10-30',NULL,'2025-11-26 13:59:24','2025-11-26 13:59:24'),(2,1,2,'Fase 2: Capacitación','Ejecución de talleres presenciales.','En ejecución',1,'2024-11-01','2024-12-31',NULL,'2025-11-26 13:59:24','2025-11-26 13:59:24');
/*!40000 ALTER TABLE `fases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_cambios`
--

DROP TABLE IF EXISTS `historial_cambios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_cambios` (
  `id_cambio` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `tabla_afectada` varchar(100) NOT NULL,
  `id_registro` int(11) DEFAULT NULL,
  `tipo_cambio` enum('creación','modificación','eliminación') NOT NULL,
  `datos_anteriores` longtext DEFAULT NULL,
  `datos_nuevos` longtext DEFAULT NULL,
  `fecha_cambio` timestamp NOT NULL DEFAULT current_timestamp(),
  `ip_usuario` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_cambio`),
  KEY `fk_historial_usuario` (`id_usuario`),
  CONSTRAINT `fk_historial_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_cambios`
--

LOCK TABLES `historial_cambios` WRITE;
/*!40000 ALTER TABLE `historial_cambios` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial_cambios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `participaciones_estudiantes`
--

DROP TABLE IF EXISTS `participaciones_estudiantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participaciones_estudiantes` (
  `id_participacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) NOT NULL,
  `id_fase` int(11) NOT NULL,
  `calificacion` decimal(5,2) DEFAULT NULL,
  `horas_asignadas` int(11) DEFAULT 0,
  `horas_cumplidas` int(11) DEFAULT 0,
  `estado` enum('Activo','Finalizado') DEFAULT 'Activo',
  `observaciones` text DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_participacion`),
  UNIQUE KEY `ux_participacion_fase_estudiante` (`id_fase`,`id_estudiante`),
  KEY `fk_pe_estudiante` (`id_estudiante`),
  CONSTRAINT `fk_pe_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pe_fase` FOREIGN KEY (`id_fase`) REFERENCES `fases` (`id_fase`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participaciones_estudiantes`
--

LOCK TABLES `participaciones_estudiantes` WRITE;
/*!40000 ALTER TABLE `participaciones_estudiantes` DISABLE KEYS */;
INSERT INTO `participaciones_estudiantes` VALUES (1,1,2,NULL,80,20,'Activo','Asiste regularmente a las capacitaciones en Cayambe.','2025-11-26 13:59:24'),(2,2,2,NULL,80,18,'Activo','Encargada de logística y material didáctico.','2025-11-26 13:59:24');
/*!40000 ALTER TABLE `participaciones_estudiantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `periodos_academicos`
--

DROP TABLE IF EXISTS `periodos_academicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `periodos_academicos` (
  `id_periodo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `estado` enum('Activo','Cerrado','Planificado') DEFAULT 'Planificado',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_modificacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_periodo`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `periodos_academicos`
--

LOCK TABLES `periodos_academicos` WRITE;
/*!40000 ALTER TABLE `periodos_academicos` DISABLE KEYS */;
INSERT INTO `periodos_academicos` VALUES (1,'2024-A','Periodo Académico Abril - Agosto 2024','2024-04-01','2024-08-31','Cerrado','2025-11-26 13:58:22','2025-11-26 13:58:22'),(2,'2024-B','Periodo Académico Octubre 2024 - Febrero 2025','2024-10-01','2025-02-28','Activo','2025-11-26 13:58:22','2025-11-26 13:58:22');
/*!40000 ALTER TABLE `periodos_academicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planes`
--

DROP TABLE IF EXISTS `planes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planes` (
  `id_plan` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `estado` enum('Activo','Finalizado','Suspendido') DEFAULT 'Activo',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_modificacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_plan`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planes`
--

LOCK TABLES `planes` WRITE;
/*!40000 ALTER TABLE `planes` DISABLE KEYS */;
INSERT INTO `planes` VALUES (1,'PLAN Najsdkjaksdka','ajdjkasjdkasdaasdasd','2018-01-16','2027-10-20','Activo','2025-11-17 01:16:41','2025-11-17 01:16:41'),(2,'Plan Estratégico de Vinculación 2023-2027','Plan quinquenal alineado al Plan Nacional del Buen Vivir.','2023-01-01','2027-12-31','Activo','2025-11-26 13:59:24','2025-11-26 13:59:24');
/*!40000 ALTER TABLE `planes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programas`
--

DROP TABLE IF EXISTS `programas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `programas` (
  `id_programa` int(11) NOT NULL AUTO_INCREMENT,
  `id_plan` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `publicado` tinyint(1) DEFAULT 0,
  `estado` enum('Activo','Finalizado','Suspendido') DEFAULT 'Activo',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_modificacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_programa`),
  KEY `fk_programa_plan` (`id_plan`),
  CONSTRAINT `fk_programa_plan` FOREIGN KEY (`id_plan`) REFERENCES `planes` (`id_plan`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programas`
--

LOCK TABLES `programas` WRITE;
/*!40000 ALTER TABLE `programas` DISABLE KEYS */;
INSERT INTO `programas` VALUES (1,1,'Alfabetización Digital en Zonas Rurales','Programa para reducir la brecha digital en parroquias rurales de Pichincha.',1,'Activo','2025-11-26 13:59:24','2025-11-26 13:59:24',NULL,NULL),(2,1,'Asesoría Tributaria y Financiera','Apoyo a microemprendedores en obligaciones con el SRI.',1,'Activo','2025-11-26 13:59:24','2025-11-26 13:59:24',NULL,NULL);
/*!40000 ALTER TABLE `programas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proyectos`
--

DROP TABLE IF EXISTS `proyectos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proyectos` (
  `id_proyecto` int(11) NOT NULL AUTO_INCREMENT,
  `id_programa` int(11) NOT NULL,
  `id_entidad` int(11) DEFAULT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion_corta` varchar(255) DEFAULT NULL,
  `descripcion_extendida` text DEFAULT NULL,
  `objetivos` text DEFAULT NULL,
  `resultados_esperados` text DEFAULT NULL,
  `comunidad_beneficiaria` varchar(255) DEFAULT NULL,
  `publicado` tinyint(1) DEFAULT 0,
  `estado` enum('En ejecución','Finalizado','Suspendido') DEFAULT 'En ejecución',
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `banner` varchar(500) DEFAULT NULL,
  `pdf_url` varchar(500) DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_modificacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_proyecto`),
  KEY `fk_proyecto_programa` (`id_programa`),
  KEY `fk_proyecto_entidad` (`id_entidad`),
  CONSTRAINT `fk_proyecto_entidad` FOREIGN KEY (`id_entidad`) REFERENCES `entidades_receptoras` (`id_entidad`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_proyecto_programa` FOREIGN KEY (`id_programa`) REFERENCES `programas` (`id_programa`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyectos`
--

LOCK TABLES `proyectos` WRITE;
/*!40000 ALTER TABLE `proyectos` DISABLE KEYS */;
INSERT INTO `proyectos` VALUES (1,1,2,'Capacitación en Ofimática Básica Cayambe 2024','Curso de Word y Excel para jóvenes.',NULL,'Capacitar a 50 jóvenes en herramientas de oficina.',NULL,'Barrio Sur de Cayambe',50,1,'En ejecución','2024-10-15','2025-01-15',NULL,NULL,'2025-11-26 13:59:24','2025-11-26 13:59:24'),(2,2,3,'Núcleo de Apoyo Contable y Fiscal (NAF)','Asistencia gratuita para declaraciones del IVA.',NULL,'Brindar soporte tributario a pequeños comerciantes.',NULL,'Comerciantes del Mercado Central de Ibarra',120,1,'En ejecución','2024-11-01','2025-02-01',NULL,NULL,'2025-11-26 13:59:24','2025-11-26 13:59:24');
/*!40000 ALTER TABLE `proyectos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temas`
--

DROP TABLE IF EXISTS `temas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temas` (
  `id_tema` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `background_main` varchar(7) NOT NULL,
  `background_card` varchar(7) NOT NULL,
  `border_separator` varchar(7) NOT NULL,
  `text_main` varchar(7) NOT NULL,
  `text_secondary` varchar(7) NOT NULL,
  `red_main` varchar(7) NOT NULL,
  `red_accent` varchar(7) NOT NULL,
  `neutral_detail` varchar(7) NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_modificacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_tema`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temas`
--

LOCK TABLES `temas` WRITE;
/*!40000 ALTER TABLE `temas` DISABLE KEYS */;
INSERT INTO `temas` VALUES (42,'Tema Institucional','#F5F5F5','#FFFFFF','#E0E0E0','#333333','#666666','#B71C1C','#D32F2F','#9E9E9E','2025-11-26 13:58:22','2025-11-26 13:58:22');
/*!40000 ALTER TABLE `temas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `cedula` varchar(20) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `rol` enum('administrador','coordinador','veedor') NOT NULL DEFAULT 'administrador',
  `estado` tinyint(1) DEFAULT 1,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `ultimo_acceso` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `correo` (`correo`),
  UNIQUE KEY `cedula` (`cedula`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'1761434503','Jose Gregorio','Escobar Aranda','jose.escobar@intsuperior.edu.ec','$2y$10$evPkUAaMqHtmKHFry7N5euTv8WUHh6cq/6ei4MMyZG4GKS1vRPsR6','administrador',1,'2025-11-16 20:33:46','2025-11-26 13:56:02'),(2,'8888555566','Fulano','Sultano','prueba@prueba.com','$2y$10$CKXpIn7KiV8k7XzhAv.gFeSkdxvoZlDilXIHPF0GtA5guoWAlu.kq','administrador',1,'2025-11-17 00:11:02',NULL);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-26  9:16:44
