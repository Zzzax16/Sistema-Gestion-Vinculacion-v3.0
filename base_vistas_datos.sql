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
INSERT INTO `carreras` VALUES (1,'Desarrollo de Software','dakdasld','Activa','2025-11-17 04:50:15'),(2,'Ingeniería de Software','Carrera enfocada en el desarrollo de sistemas y soluciones tecnológicas.','Activa','2025-11-26 13:59:24'),(3,'Administración de Empresas','Formación en gestión, finanzas y talento humano.','Activa','2025-11-26 13:59:24'),(4,'Ingeniería Civil','Diseño y construcción de infraestructura.','Activa','2025-11-26 13:59:24');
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
INSERT INTO `configuracion_dashboard` VALUES (3,43,2,'2025-11-26 05:00:00','COORDINACIÓN DE VINCULACIÓN');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `docentes`
--

LOCK TABLES `docentes` WRITE;
/*!40000 ALTER TABLE `docentes` DISABLE KEYS */;
INSERT INTO `docentes` VALUES (1,1,'1708996541','Jorge Luis','Benalcázar','jbenalcazar@universidad.edu.ec','PhD en Ciencias de la Computación','Facultad de Ingeniería','Activo','2025-11-26 13:59:24'),(2,1,'1712345678','Ana Karina','Salgado','asalgado@universidad.edu.ec','Magíster en Inteligencia Artificial','Facultad de Ingeniería','Activo','2025-11-26 13:59:24'),(3,2,'0915487236','Roberto Carlos','Yépez','ryepez@universidad.edu.ec','Magíster en Finanzas','Facultad de Administrativas','Activo','2025-11-26 13:59:24'),(4,1,'8888555566','Jose Fulano','Escobar Agripino','jose.escobar@intsuperior.edu.ec','PhD Vagologia','','Activo','2025-11-26 20:21:52');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `docentes_fases`
--

LOCK TABLES `docentes_fases` WRITE;
/*!40000 ALTER TABLE `docentes_fases` DISABLE KEYS */;
INSERT INTO `docentes_fases` VALUES (1,1,1,'Responsable','2024-10-10 14:00:00'),(2,2,2,'Colaborador','2024-10-28 15:00:00'),(3,3,4,'Responsable','2025-11-26 18:12:42'),(4,4,1,'Colaborador','2025-11-26 20:23:04');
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documentos_fases`
--

LOCK TABLES `documentos_fases` WRITE;
/*!40000 ALTER TABLE `documentos_fases` DISABLE KEYS */;
INSERT INTO `documentos_fases` VALUES (1,1,'Informe de Diagnóstico Inicial.pdf','Acta','https://drive.google.com/file/d/1YU0mNEBHmiMSK_EiET2Cm2w1GuCC78u5/view?usp=drive_link',NULL,'2024-10-31 21:00:00'),(2,2,'Registro de Asistencia Noviembre.pdf','Evidencia','https://drive.google.com/file/d/1YU0mNEBHmiMSK_EiET2Cm2w1GuCC78u5/view?usp=drive_link',NULL,'2024-11-30 22:00:00'),(3,4,'dasdasdasdasdad','Informe','https://drive.google.com/file/d/1YU0mNEBHmiMSK_EiET2Cm2w1GuCC78u5/view?usp=drive_link',NULL,'2025-11-26 18:16:38');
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estudiantes`
--

LOCK TABLES `estudiantes` WRITE;
/*!40000 ALTER TABLE `estudiantes` DISABLE KEYS */;
INSERT INTO `estudiantes` VALUES (1,'1725698741','Edison Javier','Zambrano Pilataxi','ejzambrano@est.universidad.edu.ec',1,'Activo','2025-11-26 13:59:24'),(2,'1721002548','Katherine Lizbeth','Guamán Toca','klguaman@est.universidad.edu.ec',1,'Activo','2025-11-26 13:59:24'),(3,'1004587963','Pedro Pablo','Jaramillo','ppjaramillo@est.universidad.edu.ec',2,'Activo','2025-11-26 13:59:24'),(4,'0604589321','Doménica','Cevallos','dcevallos@est.universidad.edu.ec',1,'Activo','2025-11-26 13:59:24'),(5,'1761434503','Jose Gregorio','Escobar Aranda','jose.escobar@intsuperior.edu.ec',1,'Activo','2025-11-26 15:19:59');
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
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_modificacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `cantidad_beneficiados` int(11) DEFAULT 0,
  PRIMARY KEY (`id_fase`),
  KEY `fk_fase_proyecto` (`id_proyecto`),
  KEY `fk_fase_periodo` (`id_periodo`),
  CONSTRAINT `fk_fase_periodo` FOREIGN KEY (`id_periodo`) REFERENCES `periodos_academicos` (`id_periodo`) ON UPDATE CASCADE,
  CONSTRAINT `fk_fase_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fases`
--

LOCK TABLES `fases` WRITE;
/*!40000 ALTER TABLE `fases` DISABLE KEYS */;
INSERT INTO `fases` VALUES (1,1,2,'Fase 1: Diagnóstico y Preparación','En el contexto de un proyecto de vinculación con la comunidad, el levantamiento de línea base es un proceso esencial que va más allá de la mera recolección de cifras. Implica establecer un diagnóstico social, económico y cultural profundo de la comunidad anfitriona antes de iniciar cualquier intervención. Esta fase requiere la identificación de las necesidades reales, los recursos existentes y las capacidades locales para que el proyecto sea pertinente y sostenible.','En ejecución',1,'2024-10-15','2024-10-30','69280b772baef_1764232055.png','2025-11-26 13:59:24','2025-11-27 08:56:46',100),(2,1,2,'Fase 2: Capacitación','Ejecución de talleres presenciales.','En ejecución',1,'2024-11-01','2024-12-31','69280b8c327b7_1764232076.jpg','2025-11-26 13:59:24','2025-11-27 08:27:56',100),(3,2,1,'Fase de prueba','','En ejecución',1,'2025-11-30','2025-12-31','692736a383a7c_1764177571.png','2025-11-26 15:07:27','2025-11-26 21:24:17',0),(4,2,2,'Marquito','dfasdasdasdasdasdas','En ejecución',1,'2025-11-01','2025-11-30','69276bf655cdc_1764191222.jpg','2025-11-26 17:20:08','2025-11-26 21:24:31',150),(5,3,1,'bbbbbbbbbbbb','asdm,asdma,sd','Pendiente',1,'2025-11-01','2025-11-30','692770e71b6e6_1764192487.png','2025-11-26 21:28:07','2025-11-26 21:28:07',10000);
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
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_cambios`
--

LOCK TABLES `historial_cambios` WRITE;
/*!40000 ALTER TABLE `historial_cambios` DISABLE KEYS */;
INSERT INTO `historial_cambios` VALUES (1,1,'fases',3,'creación',NULL,'{\"nombre\":\"Fase de prueba\"}','2025-11-26 15:07:27','::1'),(2,1,'estudiantes',5,'creación',NULL,'{\"cedula\":\"1761434503\",\"nombres\":\"Jose Gregorio\",\"apellidos\":\"Escobar Aranda\"}','2025-11-26 15:19:59','::1'),(3,1,'participaciones_estudiantes',3,'creación',NULL,'{\"id_estudiante\":5,\"id_fase\":3}','2025-11-26 15:32:07','::1'),(4,1,'periodos_academicos',1,'modificación','{\"id_periodo\":1,\"nombre\":\"2024-A\",\"descripcion\":\"Periodo Acad\\u00e9mico Abril - Agosto 2024\",\"fecha_inicio\":\"2024-04-01\",\"fecha_fin\":\"2024-08-31\",\"estado\":\"Cerrado\",\"fecha_creacion\":\"2025-11-26 08:58:22\",\"fecha_modificacion\":\"2025-11-26 08:58:22\"}','{\"nombre\":\"2024-A\",\"estado\":\"Activo\"}','2025-11-26 15:39:23','::1'),(5,1,'fases',3,'modificación','{\"id_fase\":3,\"id_proyecto\":2,\"id_periodo\":2,\"nombre\":\"Fase de prueba\",\"descripcion\":\"\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-30\",\"fecha_fin\":\"2025-12-31\",\"banner\":null,\"fecha_creacion\":\"2025-11-26 10:07:27\",\"fecha_modificacion\":\"2025-11-26 10:07:27\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase de prueba\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 15:39:34','::1'),(6,1,'proyectos',1,'modificación','{\"id_proyecto\":1,\"id_programa\":1,\"id_entidad\":2,\"nombre\":\"Capacitaci\\u00f3n en Ofim\\u00e1tica B\\u00e1sica Cayambe 2024\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"descripcion_extendida\":null,\"objetivos\":\"Capacitar a 50 j\\u00f3venes en herramientas de oficina.\",\"resultados_esperados\":null,\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"publicado\":1,\"estado\":\"En ejecuci\\u00f3n\",\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2025-01-15\",\"banner\":null,\"pdf_url\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 08:59:24\"}','{\"id_programa\":\"1\",\"id_entidad\":\"2\",\"nombre\":\"Capacitaci\\u00f3n en Ofim\\u00e1tica B\\u00e1sica Cayambe 2024\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"descripcion_extendida\":\"\",\"objetivos\":\"Capacitar a 50 j\\u00f3venes en herramientas de oficina.\",\"resultados_esperados\":\"\",\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2025-01-15\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":\"1\"}','2025-11-26 16:05:06','::1'),(7,1,'proyectos',1,'modificación','{\"id_proyecto\":1,\"id_programa\":1,\"id_entidad\":2,\"nombre\":\"Capacitaci\\u00f3n en Ofim\\u00e1tica B\\u00e1sica Cayambe 2024\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"descripcion_extendida\":\"\",\"objetivos\":\"Capacitar a 50 j\\u00f3venes en herramientas de oficina.\",\"resultados_esperados\":\"\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"publicado\":1,\"estado\":\"En ejecuci\\u00f3n\",\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2025-01-15\",\"banner\":null,\"pdf_url\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 11:05:06\"}','{\"id_programa\":\"1\",\"id_entidad\":\"2\",\"nombre\":\"Capacitaci\\u00f3n en Ofim\\u00e1tica B\\u00e1sica Cayambe 2024\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"descripcion_extendida\":\"\",\"objetivos\":\"Capacitar a 50 j\\u00f3venes en herramientas de oficina.\",\"resultados_esperados\":\"\",\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2025-01-15\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":\"1\"}','2025-11-26 16:06:30','::1'),(8,1,'documentos_fases',2,'modificación','{\"id_documento\":2,\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\",\"archivo_url\":\"\\/uploads\\/proyectos\\/1\\/fase2\\/asistencia_nov.pdf\",\"metadata\":null,\"fecha_subida\":\"2024-11-30 17:00:00\"}','{\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\"}','2025-11-26 16:23:12','::1'),(9,1,'documentos_fases',2,'modificación','{\"id_documento\":2,\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\",\"archivo_url\":\"69272970461db_1764174192.pdf\",\"metadata\":null,\"fecha_subida\":\"2024-11-30 17:00:00\"}','{\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\"}','2025-11-26 16:23:39','::1'),(10,1,'documentos_fases',2,'modificación','{\"id_documento\":2,\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\",\"archivo_url\":\"6927298b198dc_1764174219.pdf\",\"metadata\":null,\"fecha_subida\":\"2024-11-30 17:00:00\"}','{\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\"}','2025-11-26 16:24:44','::1'),(11,1,'documentos_fases',2,'modificación','{\"id_documento\":2,\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\",\"archivo_url\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1YU0mNEBHmiMSK_EiET2Cm2w1GuCC78u5\\/view?usp=drive_link\",\"metadata\":null,\"fecha_subida\":\"2024-11-30 17:00:00\"}','{\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\"}','2025-11-26 16:25:27','::1'),(12,1,'documentos_fases',2,'modificación','{\"id_documento\":2,\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\",\"archivo_url\":\"692729f715d26_1764174327.pdf\",\"metadata\":null,\"fecha_subida\":\"2024-11-30 17:00:00\"}','{\"id_fase\":2,\"nombre\":\"Registro de Asistencia Noviembre.pdf\",\"tipo\":\"Evidencia\"}','2025-11-26 16:59:44','::1'),(13,1,'documentos_fases',1,'modificación','{\"id_documento\":1,\"id_fase\":1,\"nombre\":\"Informe de Diagn\\u00f3stico Inicial.pdf\",\"tipo\":\"Informe\",\"archivo_url\":\"\\/uploads\\/proyectos\\/1\\/fase1\\/informe_diag.pdf\",\"metadata\":null,\"fecha_subida\":\"2024-10-31 16:00:00\"}','{\"id_fase\":1,\"nombre\":\"Informe de Diagn\\u00f3stico Inicial.pdf\",\"tipo\":\"Informe\"}','2025-11-26 16:59:55','::1'),(14,1,'proyectos',1,'modificación','{\"id_proyecto\":1,\"id_programa\":1,\"id_entidad\":2,\"nombre\":\"Capacitaci\\u00f3n en Ofim\\u00e1tica B\\u00e1sica Cayambe 2024\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"descripcion_extendida\":\"\",\"objetivos\":\"Capacitar a 50 j\\u00f3venes en herramientas de oficina.\",\"resultados_esperados\":\"\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"publicado\":1,\"estado\":\"En ejecuci\\u00f3n\",\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2025-01-15\",\"banner\":null,\"pdf_url\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 11:05:06\"}','{\"id_programa\":\"1\",\"id_entidad\":\"2\",\"nombre\":\"Capacitaci\\u00f3n en Ofim\\u00e1tica B\\u00e1sica Cayambe 2024\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"descripcion_extendida\":\"\",\"objetivos\":\"Capacitar a 50 j\\u00f3venes en herramientas de oficina.\",\"resultados_esperados\":\"\",\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2025-01-15\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":\"1\"}','2025-11-26 17:00:39','::1'),(15,1,'fases',3,'modificación','{\"id_fase\":3,\"id_proyecto\":2,\"id_periodo\":1,\"nombre\":\"Fase de prueba\",\"descripcion\":\"\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-30\",\"fecha_fin\":\"2025-12-31\",\"banner\":null,\"fecha_creacion\":\"2025-11-26 10:07:27\",\"fecha_modificacion\":\"2025-11-26 10:39:34\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase de prueba\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 17:08:26','::1'),(16,1,'fases',3,'modificación','{\"id_fase\":3,\"id_proyecto\":2,\"id_periodo\":1,\"nombre\":\"Fase de prueba\",\"descripcion\":\"\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-30\",\"fecha_fin\":\"2025-12-31\",\"banner\":\"6927340a70e02_1764176906.jpg\",\"fecha_creacion\":\"2025-11-26 10:07:27\",\"fecha_modificacion\":\"2025-11-26 12:08:26\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase de prueba\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 17:14:19','::1'),(17,1,'fases',3,'modificación','{\"id_fase\":3,\"id_proyecto\":2,\"id_periodo\":1,\"nombre\":\"Fase de prueba\",\"descripcion\":\"\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-30\",\"fecha_fin\":\"2025-12-31\",\"banner\":\"6927356be1cc4_1764177259.jpg\",\"fecha_creacion\":\"2025-11-26 10:07:27\",\"fecha_modificacion\":\"2025-11-26 12:14:19\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase de prueba\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 17:15:06','::1'),(18,1,'fases',3,'modificación','{\"id_fase\":3,\"id_proyecto\":2,\"id_periodo\":1,\"nombre\":\"Fase de prueba\",\"descripcion\":\"\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-30\",\"fecha_fin\":\"2025-12-31\",\"banner\":\"6927359a19316_1764177306.png\",\"fecha_creacion\":\"2025-11-26 10:07:27\",\"fecha_modificacion\":\"2025-11-26 12:15:06\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase de prueba\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 17:19:31','::1'),(19,1,'fases',4,'creación',NULL,'{\"nombre\":\"Marquito\"}','2025-11-26 17:20:08','::1'),(20,1,'proyectos',1,'modificación','{\"id_proyecto\":1,\"id_programa\":1,\"id_entidad\":2,\"nombre\":\"Capacitaci\\u00f3n en Ofim\\u00e1tica B\\u00e1sica Cayambe 2024\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"descripcion_extendida\":\"\",\"objetivos\":\"Capacitar a 50 j\\u00f3venes en herramientas de oficina.\",\"resultados_esperados\":\"\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"publicado\":1,\"estado\":\"En ejecuci\\u00f3n\",\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2025-01-15\",\"banner\":null,\"pdf_url\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 11:05:06\"}','{\"id_programa\":\"1\",\"id_entidad\":\"2\",\"nombre\":\"Capacitaci\\u00f3n en Ofim\\u00e1tica B\\u00e1sica Cayambe 2024\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"descripcion_extendida\":\"\",\"objetivos\":\"Capacitar a 50 j\\u00f3venes en herramientas de oficina.\",\"resultados_esperados\":\"\",\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2025-01-15\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":\"1\"}','2025-11-26 17:20:34','::1'),(21,1,'proyectos',3,'creación',NULL,'{\"nombre\":\"Josedasdasda\"}','2025-11-26 17:21:16','::1'),(22,1,'fases',4,'modificación','{\"id_fase\":4,\"id_proyecto\":2,\"id_periodo\":2,\"nombre\":\"Marquito\",\"descripcion\":\"dfasdasdasdasdasdas\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-01\",\"fecha_fin\":\"2025-11-30\",\"banner\":\"692736c880c81_1764177608.jpg\",\"fecha_creacion\":\"2025-11-26 12:20:08\",\"fecha_modificacion\":\"2025-11-26 12:20:08\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Marquito\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 17:51:58','::1'),(23,1,'docentes_fases',3,'creación',NULL,'{\"rol\":\"Responsable\"}','2025-11-26 18:12:42','::1'),(24,1,'participaciones_estudiantes',4,'creación',NULL,'{\"id_estudiante\":1,\"id_fase\":4}','2025-11-26 18:13:29','::1'),(25,1,'participaciones_estudiantes',4,'modificación','{\"id_participacion\":4,\"id_estudiante\":1,\"id_fase\":4,\"calificacion\":null,\"horas_asignadas\":160,\"horas_cumplidas\":0,\"estado\":\"Activo\",\"observaciones\":null,\"fecha_registro\":\"2025-11-26 13:13:29\"}','{\"estado\":\"Finalizado\",\"calificacion\":8}','2025-11-26 18:13:53','::1'),(26,1,'participaciones_estudiantes',5,'creación',NULL,'{\"id_estudiante\":5,\"id_fase\":4}','2025-11-26 18:14:18','::1'),(27,1,'participaciones_estudiantes',5,'modificación','{\"id_participacion\":5,\"id_estudiante\":5,\"id_fase\":4,\"calificacion\":null,\"horas_asignadas\":200,\"horas_cumplidas\":0,\"estado\":\"Activo\",\"observaciones\":null,\"fecha_registro\":\"2025-11-26 13:14:18\"}','{\"estado\":\"Activo\",\"calificacion\":null}','2025-11-26 18:14:32','::1'),(28,1,'participaciones_estudiantes',5,'modificación','{\"id_participacion\":5,\"id_estudiante\":5,\"id_fase\":4,\"calificacion\":null,\"horas_asignadas\":200,\"horas_cumplidas\":150,\"estado\":\"Activo\",\"observaciones\":\"\",\"fecha_registro\":\"2025-11-26 13:14:18\"}','{\"estado\":\"Activo\",\"calificacion\":8}','2025-11-26 18:14:58','::1'),(29,1,'documentos_fases',3,'creación',NULL,'{\"nombre\":\"dasdasdasdasdad\",\"tipo\":\"Informe\"}','2025-11-26 18:16:38','::1'),(30,1,'participaciones_estudiantes',6,'creación',NULL,'{\"id_estudiante\":5,\"id_fase\":1}','2025-11-26 20:01:18','::1'),(31,1,'participaciones_estudiantes',6,'eliminación','{\"id_participacion\":6,\"id_estudiante\":5,\"id_fase\":1,\"calificacion\":null,\"horas_asignadas\":300,\"horas_cumplidas\":0,\"estado\":\"Activo\",\"observaciones\":null,\"fecha_registro\":\"2025-11-26 15:01:18\"}',NULL,'2025-11-26 20:03:53','::1'),(32,1,'participaciones_estudiantes',7,'creación',NULL,'{\"id_estudiante\":5,\"id_fase\":1}','2025-11-26 20:07:54','::1'),(33,1,'participaciones_estudiantes',7,'eliminación','{\"id_participacion\":7,\"id_estudiante\":5,\"id_fase\":1,\"calificacion\":null,\"horas_asignadas\":111,\"horas_cumplidas\":0,\"estado\":\"Activo\",\"observaciones\":null,\"fecha_registro\":\"2025-11-26 15:07:54\"}',NULL,'2025-11-26 20:10:05','::1'),(34,1,'participaciones_estudiantes',8,'creación',NULL,'{\"id_estudiante\":5,\"id_fase\":1}','2025-11-26 20:10:18','::1'),(35,1,'participaciones_estudiantes',8,'eliminación','{\"id_participacion\":8,\"id_estudiante\":5,\"id_fase\":1,\"calificacion\":null,\"horas_asignadas\":100,\"horas_cumplidas\":0,\"estado\":\"Activo\",\"observaciones\":null,\"fecha_registro\":\"2025-11-26 15:10:18\"}',NULL,'2025-11-26 20:11:59','::1'),(36,1,'participaciones_estudiantes',9,'creación',NULL,'{\"id_estudiante\":5,\"id_fase\":1}','2025-11-26 20:12:13','::1'),(37,1,'participaciones_estudiantes',9,'eliminación','{\"id_participacion\":9,\"id_estudiante\":5,\"id_fase\":1,\"calificacion\":null,\"horas_asignadas\":100,\"horas_cumplidas\":0,\"estado\":\"Activo\",\"observaciones\":null,\"fecha_registro\":\"2025-11-26 15:12:13\"}',NULL,'2025-11-26 20:16:17','::1'),(38,1,'participaciones_estudiantes',10,'creación',NULL,'{\"id_estudiante\":5,\"id_fase\":1}','2025-11-26 20:16:30','::1'),(39,1,'docentes',4,'creación',NULL,'{\"cedula\":\"8888555566\",\"nombres\":\"Jose Fulano\",\"apellidos\":\"Escobar Agripino\"}','2025-11-26 20:21:52','::1'),(40,1,'fases',1,'modificación','{\"id_fase\":1,\"id_proyecto\":1,\"id_periodo\":2,\"nombre\":\"Fase 1: Diagn\\u00f3stico y Preparaci\\u00f3n\",\"descripcion\":\"Levantamiento de l\\u00ednea base y preparaci\\u00f3n de manuales.\",\"estado\":\"Finalizada\",\"publicado\":1,\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2024-10-30\",\"banner\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 08:59:24\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase 1: Diagn\\u00f3stico y Preparaci\\u00f3n\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 20:22:45','::1'),(41,1,'docentes_fases',4,'creación',NULL,'{\"rol\":\"Colaborador\"}','2025-11-26 20:23:04','::1'),(42,1,'fases',4,'modificación','{\"id_fase\":4,\"id_proyecto\":2,\"id_periodo\":2,\"nombre\":\"Marquito\",\"descripcion\":\"dfasdasdasdasdasdas\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-01\",\"fecha_fin\":\"2025-11-30\",\"banner\":\"692736c880c81_1764177608.jpg\",\"fecha_creacion\":\"2025-11-26 12:20:08\",\"fecha_modificacion\":\"2025-11-26 12:51:58\",\"cantidad_beneficiados\":150}','{\"nombre\":\"Marquito\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 21:07:02','::1'),(43,1,'proyectos',3,'modificación','{\"id_proyecto\":3,\"id_programa\":2,\"id_entidad\":2,\"nombre\":\"Josedasdasda\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"descripcion_extendida\":\"asdasdasdas\",\"objetivos\":\"dsasdasda\",\"resultados_esperados\":\"vsdasdasdasdas\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"publicado\":0,\"estado\":\"En ejecuci\\u00f3n\",\"fecha_inicio\":\"2025-11-01\",\"fecha_fin\":\"2025-11-30\",\"banner\":\"6927370c76f81_1764177676.png\",\"pdf_url\":null,\"fecha_creacion\":\"2025-11-26 12:21:16\",\"fecha_modificacion\":\"2025-11-26 12:21:16\"}','{\"id_programa\":\"2\",\"id_entidad\":\"2\",\"nombre\":\"Josedasdasda\",\"descripcion_corta\":\"Curso de Word y Excel para j\\u00f3venes.\",\"comunidad_beneficiaria\":\"Barrio Sur de Cayambe\",\"descripcion_extendida\":\"asdasdasdas\",\"objetivos\":\"dsasdasda\",\"resultados_esperados\":\"vsdasdasdasdas\",\"fecha_inicio\":\"2025-11-01\",\"fecha_fin\":\"2025-11-30\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":\"1\"}','2025-11-26 21:11:31','::1'),(44,1,'fases',3,'modificación','{\"id_fase\":3,\"id_proyecto\":2,\"id_periodo\":1,\"nombre\":\"Fase de prueba\",\"descripcion\":\"\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-30\",\"fecha_fin\":\"2025-12-31\",\"banner\":\"692736a383a7c_1764177571.png\",\"fecha_creacion\":\"2025-11-26 10:07:27\",\"fecha_modificacion\":\"2025-11-26 12:19:31\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase de prueba\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 21:24:17','::1'),(45,1,'fases',4,'modificación','{\"id_fase\":4,\"id_proyecto\":2,\"id_periodo\":2,\"nombre\":\"Marquito\",\"descripcion\":\"dfasdasdasdasdasdas\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":0,\"fecha_inicio\":\"2025-11-01\",\"fecha_fin\":\"2025-11-30\",\"banner\":\"69276bf655cdc_1764191222.jpg\",\"fecha_creacion\":\"2025-11-26 12:20:08\",\"fecha_modificacion\":\"2025-11-26 16:07:02\",\"cantidad_beneficiados\":150}','{\"nombre\":\"Marquito\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-26 21:24:31','::1'),(46,1,'fases',5,'creación',NULL,'{\"nombre\":\"bbbbbbbbbbbb\"}','2025-11-26 21:28:07','::1'),(47,1,'programas',1,'modificación','{\"id_programa\":1,\"id_plan\":1,\"nombre\":\"Alfabetizaci\\u00f3n Digital en Zonas Rurales\",\"descripcion\":\"Programa para reducir la brecha digital en parroquias rurales de Pichincha.\",\"publicado\":1,\"estado\":\"Activo\",\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 08:59:24\",\"fecha_inicio\":null,\"fecha_fin\":null}','{\"id_plan\":\"1\",\"nombre\":\"Alfabetizaci\\u00f3n Digital en Zonas Rurales\",\"descripcion\":\"Programa para reducir la brecha digital en parroquias rurales de Pichincha.\",\"fecha_inicio\":\"2025-10-10\",\"fecha_fin\":\"2026-01-01\",\"estado\":\"Activo\"}','2025-11-26 21:31:04','::1'),(48,1,'fases',1,'modificación','{\"id_fase\":1,\"id_proyecto\":1,\"id_periodo\":2,\"nombre\":\"Fase 1: Diagn\\u00f3stico y Preparaci\\u00f3n\",\"descripcion\":\"Levantamiento de l\\u00ednea base y preparaci\\u00f3n de manuales.\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":1,\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2024-10-30\",\"banner\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 15:22:45\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase 1: Diagn\\u00f3stico y Preparaci\\u00f3n\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-27 00:26:31','::1'),(49,1,'fases',2,'modificación','{\"id_fase\":2,\"id_proyecto\":1,\"id_periodo\":2,\"nombre\":\"Fase 2: Capacitaci\\u00f3n\",\"descripcion\":\"Ejecuci\\u00f3n de talleres presenciales.\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":1,\"fecha_inicio\":\"2024-11-01\",\"fecha_fin\":\"2024-12-31\",\"banner\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 08:59:24\",\"cantidad_beneficiados\":0}','{\"nombre\":\"Fase 2: Capacitaci\\u00f3n\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-27 00:26:47','::1'),(50,1,'documentos_fases',1,'modificación','{\"id_documento\":1,\"id_fase\":1,\"nombre\":\"Informe de Diagn\\u00f3stico Inicial.pdf\",\"tipo\":\"Acta\",\"archivo_url\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1YU0mNEBHmiMSK_EiET2Cm2w1GuCC78u5\\/view?usp=drive_link\",\"metadata\":null,\"fecha_subida\":\"2024-10-31 16:00:00\"}','{\"id_fase\":1,\"nombre\":\"Informe de Diagn\\u00f3stico Inicial.pdf\",\"tipo\":\"Acta-Entrega\"}','2025-11-27 08:14:10','::1'),(51,1,'documentos_fases',1,'modificación','{\"id_documento\":1,\"id_fase\":1,\"nombre\":\"Informe de Diagn\\u00f3stico Inicial.pdf\",\"tipo\":\"\",\"archivo_url\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1YU0mNEBHmiMSK_EiET2Cm2w1GuCC78u5\\/view?usp=drive_link\",\"metadata\":null,\"fecha_subida\":\"2024-10-31 16:00:00\"}','{\"id_fase\":1,\"nombre\":\"Informe de Diagn\\u00f3stico Inicial.pdf\",\"tipo\":\"Acta\"}','2025-11-27 08:18:16','::1'),(52,1,'fases',1,'modificación','{\"id_fase\":1,\"id_proyecto\":1,\"id_periodo\":2,\"nombre\":\"Fase 1: Diagn\\u00f3stico y Preparaci\\u00f3n\",\"descripcion\":\"Levantamiento de l\\u00ednea base y preparaci\\u00f3n de manuales.\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":1,\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2024-10-30\",\"banner\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 19:26:31\",\"cantidad_beneficiados\":100}','{\"nombre\":\"Fase 1: Diagn\\u00f3stico y Preparaci\\u00f3n\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-27 08:27:35','::1'),(53,1,'fases',2,'modificación','{\"id_fase\":2,\"id_proyecto\":1,\"id_periodo\":2,\"nombre\":\"Fase 2: Capacitaci\\u00f3n\",\"descripcion\":\"Ejecuci\\u00f3n de talleres presenciales.\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":1,\"fecha_inicio\":\"2024-11-01\",\"fecha_fin\":\"2024-12-31\",\"banner\":null,\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-26 19:26:47\",\"cantidad_beneficiados\":100}','{\"nombre\":\"Fase 2: Capacitaci\\u00f3n\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-27 08:27:56','::1'),(54,1,'fases',1,'modificación','{\"id_fase\":1,\"id_proyecto\":1,\"id_periodo\":2,\"nombre\":\"Fase 1: Diagn\\u00f3stico y Preparaci\\u00f3n\",\"descripcion\":\"Levantamiento de l\\u00ednea base y preparaci\\u00f3n de manuales.\",\"estado\":\"En ejecuci\\u00f3n\",\"publicado\":1,\"fecha_inicio\":\"2024-10-15\",\"fecha_fin\":\"2024-10-30\",\"banner\":\"69280b772baef_1764232055.png\",\"fecha_creacion\":\"2025-11-26 08:59:24\",\"fecha_modificacion\":\"2025-11-27 03:27:35\",\"cantidad_beneficiados\":100}','{\"nombre\":\"Fase 1: Diagn\\u00f3stico y Preparaci\\u00f3n\",\"estado\":\"En ejecuci\\u00f3n\"}','2025-11-27 08:56:46','::1');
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participaciones_estudiantes`
--

LOCK TABLES `participaciones_estudiantes` WRITE;
/*!40000 ALTER TABLE `participaciones_estudiantes` DISABLE KEYS */;
INSERT INTO `participaciones_estudiantes` VALUES (1,1,2,NULL,80,20,'Activo','Asiste regularmente a las capacitaciones en Cayambe.','2025-11-26 13:59:24'),(2,2,2,NULL,80,18,'Activo','Encargada de logística y material didáctico.','2025-11-26 13:59:24'),(3,5,3,NULL,160,0,'Activo',NULL,'2025-11-26 15:32:07'),(4,1,4,8.00,160,130,'Finalizado','Le falto completar horas','2025-11-26 18:13:29'),(5,5,4,8.00,200,150,'Activo','','2025-11-26 18:14:18'),(10,5,1,NULL,100,0,'Activo',NULL,'2025-11-26 20:16:30');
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
INSERT INTO `periodos_academicos` VALUES (1,'2024-A','Periodo Académico Abril - Agosto 2024','2024-04-01','2024-08-31','Activo','2025-11-26 13:58:22','2025-11-26 15:39:23'),(2,'2024-B','Periodo Académico Octubre 2024 - Febrero 2025','2024-10-01','2025-02-28','Activo','2025-11-26 13:58:22','2025-11-26 13:58:22');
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
INSERT INTO `programas` VALUES (1,1,'Alfabetización Digital en Zonas Rurales','Programa para reducir la brecha digital en parroquias rurales de Pichincha.',1,'Activo','2025-11-26 13:59:24','2025-11-26 21:31:04','2025-10-10','2026-01-01'),(2,1,'Asesoría Tributaria y Financiera','Apoyo a microemprendedores en obligaciones con el SRI.',1,'Activo','2025-11-26 13:59:24','2025-11-26 13:59:24',NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyectos`
--

LOCK TABLES `proyectos` WRITE;
/*!40000 ALTER TABLE `proyectos` DISABLE KEYS */;
INSERT INTO `proyectos` VALUES (1,1,2,'Capacitación en Ofimática Básica Cayambe 2024','Curso de Word y Excel para jóvenes.','','Capacitar a 50 jóvenes en herramientas de oficina.','','Barrio Sur de Cayambe',1,'En ejecución','2024-10-15','2025-01-15','692736e2594c0_1764177634.png',NULL,'2025-11-26 13:59:24','2025-11-26 17:20:34'),(2,2,3,'Núcleo de Apoyo Contable y Fiscal (NAF)','Asistencia gratuita para declaraciones del IVA.',NULL,'Brindar soporte tributario a pequeños comerciantes.',NULL,'Comerciantes del Mercado Central de Ibarra',1,'En ejecución','2024-11-01','2025-02-01',NULL,NULL,'2025-11-26 13:59:24','2025-11-26 13:59:24'),(3,2,2,'Josedasdasda','Curso de Word y Excel para jóvenes.','asdasdasdas','dsasdasda','vsdasdasdasdas','Barrio Sur de Cayambe',1,'En ejecución','2025-11-01','2025-11-30','6927370c76f81_1764177676.png',NULL,'2025-11-26 17:21:16','2025-11-26 21:11:31');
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
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temas`
--

LOCK TABLES `temas` WRITE;
/*!40000 ALTER TABLE `temas` DISABLE KEYS */;
INSERT INTO `temas` VALUES (42,'Tema Institucional','#F5F5F5','#FFFFFF','#E0E0E0','#333333','#666666','#B71C1C','#D32F2F','#9E9E9E','2025-11-26 13:58:22','2025-11-26 13:58:22'),(43,'Predeterminado','#0d1117','#161b22','#30363d','#c9d1d9','#8b949e','#e63946','#ff6b6b','#8b949e','2025-11-27 01:19:00','2025-11-27 01:19:00');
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
INSERT INTO `usuarios` VALUES (1,'1761434503','Jose Gregorio','Escobar Aranda','jose.escobar@intsuperior.edu.ec','$2y$10$vDCp1wSQ0qrP8BdR1L6St.c/AdIcgRJOHZFCLMFwxaHTccMXRvWQm','administrador',1,'2025-11-16 20:33:46','2025-11-27 08:10:44'),(2,'8888555566','Fulano','Sultano','prueba@prueba.com','$2y$10$CKXpIn7KiV8k7XzhAv.gFeSkdxvoZlDilXIHPF0GtA5guoWAlu.kq','administrador',1,'2025-11-17 00:11:02',NULL);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_auditoria_usuarios_sistema`
--

DROP TABLE IF EXISTS `vw_auditoria_usuarios_sistema`;
/*!50001 DROP VIEW IF EXISTS `vw_auditoria_usuarios_sistema`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_auditoria_usuarios_sistema` AS SELECT 
 1 AS `id_usuario`,
 1 AS `nombre_usuario`,
 1 AS `correo`,
 1 AS `rol`,
 1 AS `estado_cuenta`,
 1 AS `ultimo_acceso`,
 1 AS `fecha_creacion`,
 1 AS `acciones_registradas`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_reporte_carga_docente`
--

DROP TABLE IF EXISTS `vw_reporte_carga_docente`;
/*!50001 DROP VIEW IF EXISTS `vw_reporte_carga_docente`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_reporte_carga_docente` AS SELECT 
 1 AS `periodo_academico`,
 1 AS `docente`,
 1 AS `dependencia`,
 1 AS `rol_proyecto`,
 1 AS `proyecto`,
 1 AS `fase_asignada`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_reporte_cumplimiento_estudiantes`
--

DROP TABLE IF EXISTS `vw_reporte_cumplimiento_estudiantes`;
/*!50001 DROP VIEW IF EXISTS `vw_reporte_cumplimiento_estudiantes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_reporte_cumplimiento_estudiantes` AS SELECT 
 1 AS `periodo_academico`,
 1 AS `cedula`,
 1 AS `estudiante`,
 1 AS `carrera`,
 1 AS `proyecto`,
 1 AS `fase`,
 1 AS `horas_asignadas`,
 1 AS `horas_cumplidas`,
 1 AS `horas_restantes`,
 1 AS `estado_participacion`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_reporte_maestro_proyectos`
--

DROP TABLE IF EXISTS `vw_reporte_maestro_proyectos`;
/*!50001 DROP VIEW IF EXISTS `vw_reporte_maestro_proyectos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_reporte_maestro_proyectos` AS SELECT 
 1 AS `plan_estrategico`,
 1 AS `programa`,
 1 AS `proyecto`,
 1 AS `estado_proyecto`,
 1 AS `inicio_proyecto`,
 1 AS `fin_proyecto`,
 1 AS `total_beneficiados`,
 1 AS `total_estudiantes_proyecto`,
 1 AS `total_docentes_proyecto`,
 1 AS `entidad_aliada`,
 1 AS `canton`,
 1 AS `provincia`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_seguimiento_operativo_fases`
--

DROP TABLE IF EXISTS `vw_seguimiento_operativo_fases`;
/*!50001 DROP VIEW IF EXISTS `vw_seguimiento_operativo_fases`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_seguimiento_operativo_fases` AS SELECT 
 1 AS `proyecto_padre`,
 1 AS `nombre_fase`,
 1 AS `descripcion`,
 1 AS `impacto_beneficiarios_fase`,
 1 AS `fecha_inicio`,
 1 AS `fecha_fin`,
 1 AS `alerta_tiempo`,
 1 AS `estado_fase`,
 1 AS `num_estudiantes`,
 1 AS `num_evidencias`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_auditoria_usuarios_sistema`
--

/*!50001 DROP VIEW IF EXISTS `vw_auditoria_usuarios_sistema`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_auditoria_usuarios_sistema` AS select `u`.`id_usuario` AS `id_usuario`,concat(`u`.`apellido`,' ',`u`.`nombre`) AS `nombre_usuario`,`u`.`correo` AS `correo`,`u`.`rol` AS `rol`,case when `u`.`estado` = 1 then 'Activo' else 'Inactivo' end AS `estado_cuenta`,`u`.`ultimo_acceso` AS `ultimo_acceso`,`u`.`fecha_creacion` AS `fecha_creacion`,(select count(0) from `historial_cambios` `h` where `h`.`id_usuario` = `u`.`id_usuario`) AS `acciones_registradas` from `usuarios` `u` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_reporte_carga_docente`
--

/*!50001 DROP VIEW IF EXISTS `vw_reporte_carga_docente`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_reporte_carga_docente` AS select `pa`.`nombre` AS `periodo_academico`,concat(`d`.`apellidos`,' ',`d`.`nombres`) AS `docente`,`d`.`dependencia` AS `dependencia`,`df`.`rol` AS `rol_proyecto`,`p`.`nombre` AS `proyecto`,`f`.`nombre` AS `fase_asignada` from ((((`docentes_fases` `df` left join `docentes` `d` on(`df`.`id_docente` = `d`.`id_docente`)) left join `fases` `f` on(`df`.`id_fase` = `f`.`id_fase`)) left join `proyectos` `p` on(`f`.`id_proyecto` = `p`.`id_proyecto`)) left join `periodos_academicos` `pa` on(`f`.`id_periodo` = `pa`.`id_periodo`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_reporte_cumplimiento_estudiantes`
--

/*!50001 DROP VIEW IF EXISTS `vw_reporte_cumplimiento_estudiantes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_reporte_cumplimiento_estudiantes` AS select `pa`.`nombre` AS `periodo_academico`,`e`.`cedula` AS `cedula`,concat(`e`.`apellidos`,' ',`e`.`nombres`) AS `estudiante`,`c`.`nombre` AS `carrera`,`p`.`nombre` AS `proyecto`,`f`.`nombre` AS `fase`,`pe`.`horas_asignadas` AS `horas_asignadas`,`pe`.`horas_cumplidas` AS `horas_cumplidas`,`pe`.`horas_asignadas` - `pe`.`horas_cumplidas` AS `horas_restantes`,`pe`.`estado` AS `estado_participacion` from (((((`participaciones_estudiantes` `pe` left join `estudiantes` `e` on(`pe`.`id_estudiante` = `e`.`id_estudiante`)) left join `carreras` `c` on(`e`.`id_carrera` = `c`.`id_carrera`)) left join `fases` `f` on(`pe`.`id_fase` = `f`.`id_fase`)) left join `proyectos` `p` on(`f`.`id_proyecto` = `p`.`id_proyecto`)) left join `periodos_academicos` `pa` on(`f`.`id_periodo` = `pa`.`id_periodo`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_reporte_maestro_proyectos`
--

/*!50001 DROP VIEW IF EXISTS `vw_reporte_maestro_proyectos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_reporte_maestro_proyectos` AS select `pl`.`nombre` AS `plan_estrategico`,`pg`.`nombre` AS `programa`,`p`.`nombre` AS `proyecto`,`p`.`estado` AS `estado_proyecto`,`p`.`fecha_inicio` AS `inicio_proyecto`,`p`.`fecha_fin` AS `fin_proyecto`,(select coalesce(sum(`f`.`cantidad_beneficiados`),0) from `fases` `f` where `f`.`id_proyecto` = `p`.`id_proyecto`) AS `total_beneficiados`,(select count(distinct `pe`.`id_estudiante`) from (`participaciones_estudiantes` `pe` join `fases` `f2` on(`pe`.`id_fase` = `f2`.`id_fase`)) where `f2`.`id_proyecto` = `p`.`id_proyecto`) AS `total_estudiantes_proyecto`,(select count(distinct `df`.`id_docente`) from (`docentes_fases` `df` join `fases` `f3` on(`df`.`id_fase` = `f3`.`id_fase`)) where `f3`.`id_proyecto` = `p`.`id_proyecto`) AS `total_docentes_proyecto`,`er`.`nombre` AS `entidad_aliada`,`er`.`canton` AS `canton`,`er`.`provincia` AS `provincia` from (((`proyectos` `p` left join `programas` `pg` on(`p`.`id_programa` = `pg`.`id_programa`)) left join `planes` `pl` on(`pg`.`id_plan` = `pl`.`id_plan`)) left join `entidades_receptoras` `er` on(`p`.`id_entidad` = `er`.`id_entidad`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_seguimiento_operativo_fases`
--

/*!50001 DROP VIEW IF EXISTS `vw_seguimiento_operativo_fases`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_seguimiento_operativo_fases` AS select `p`.`nombre` AS `proyecto_padre`,`f`.`nombre` AS `nombre_fase`,`f`.`descripcion` AS `descripcion`,`f`.`cantidad_beneficiados` AS `impacto_beneficiarios_fase`,`f`.`fecha_inicio` AS `fecha_inicio`,`f`.`fecha_fin` AS `fecha_fin`,case when `f`.`estado` = 'Finalizada' then 'Completado' when `f`.`fecha_fin` < curdate() then 'ATRASADO' when `f`.`fecha_fin` between curdate() and curdate() + interval 7 day then 'Riesgo (Próximo a vencer)' else 'En Tiempo' end AS `alerta_tiempo`,`f`.`estado` AS `estado_fase`,(select count(0) from `participaciones_estudiantes` `pe` where `pe`.`id_fase` = `f`.`id_fase`) AS `num_estudiantes`,(select count(0) from `documentos_fases` `doc` where `doc`.`id_fase` = `f`.`id_fase`) AS `num_evidencias` from (`fases` `f` join `proyectos` `p` on(`f`.`id_proyecto` = `p`.`id_proyecto`)) order by `p`.`nombre`,`f`.`fecha_inicio` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-27  4:13:15
