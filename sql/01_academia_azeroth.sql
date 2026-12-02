-- LA FORJA DEL JOIN | ACADEMIA DE AZEROTH
-- Base didáctica basada en World of Warcraft: Midnight (Retail, 2026).
-- MySQL 8.0.16+
-- Este archivo contiene exclusivamente la creación de la base de datos y sus tablas.
-- Ejecutarlo nuevamente elimina y recrea las tablas. Respaldar datos antes de hacerlo.

CREATE DATABASE IF NOT EXISTS academia_azeroth
 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE academia_azeroth;

DROP TABLE IF EXISTS personaje_faccion;
DROP TABLE IF EXISTS faccion_reputacion;
DROP TABLE IF EXISTS receta_alquimia;
DROP TABLE IF EXISTS personaje_profesion;
DROP TABLE IF EXISTS personaje;
DROP TABLE IF EXISTS profesion;
DROP TABLE IF EXISTS clase;
DROP TABLE IF EXISTS raza;
DROP TABLE IF EXISTS faccion;

-- =========================================================
-- 1. FACCIONES
-- =========================================================
CREATE TABLE faccion (
 id_faccion TINYINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(30) NOT NULL UNIQUE,
 capital VARCHAR(80) NOT NULL,
 descripcion VARCHAR(180) NOT NULL
) ENGINE=InnoDB;

-- =========================================================
-- 2. RAZAS JUGABLES (26 en Retail: Midnight)
-- La facción_base indica afiliación habitual o posibilidad de elegir.
-- =========================================================
CREATE TABLE raza (
 id_raza TINYINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(60) NOT NULL UNIQUE,
 tipo_raza ENUM('Principal','Aliada') NOT NULL,
 faccion_base ENUM('Alianza','Horda','Ambas') NOT NULL,
 zona_origen VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

-- =========================================================
-- 3. CLASES JUGABLES
-- Devourer se considera especialización de Cazador de demonios,
-- no una clase independiente.
-- =========================================================
CREATE TABLE clase (
 id_clase TINYINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(50) NOT NULL UNIQUE,
 rol_principal VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- =========================================================
-- 4. PERSONAJES
-- Raza, clase y facción son obligatorias: ningún personaje
-- puede quedar sin esos datos.
-- =========================================================
CREATE TABLE personaje (
 id_personaje INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(70) NOT NULL,
 nivel TINYINT NOT NULL,
 servidor VARCHAR(60) NOT NULL,
 estado ENUM('Activo','Borrador','Suspendido') NOT NULL DEFAULT 'Activo',
 fecha_creacion DATE NOT NULL,
 oro_acumulado DECIMAL(12,2) NOT NULL DEFAULT 0.00,
 id_raza TINYINT NOT NULL,
 id_clase TINYINT NOT NULL,
 id_faccion TINYINT NOT NULL,
 KEY idx_personaje_raza (id_raza),
 KEY idx_personaje_clase (id_clase),
 KEY idx_personaje_faccion (id_faccion),
 CONSTRAINT fk_personaje_raza FOREIGN KEY (id_raza)
  REFERENCES raza(id_raza) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT fk_personaje_clase FOREIGN KEY (id_clase)
  REFERENCES clase(id_clase) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT fk_personaje_faccion FOREIGN KEY (id_faccion)
  REFERENCES faccion(id_faccion) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================================================
-- 5. PROFESIONES
-- Se incluyen las 11 profesiones principales actuales y las
-- secundarias actuales. Primeros auxilios se conserva como
-- profesión histórica: fue retirada como profesión independiente.
-- =========================================================
CREATE TABLE profesion (
 id_profesion TINYINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(60) NOT NULL UNIQUE,
 tipo ENUM('Principal','Secundaria','Historica') NOT NULL,
 categoria ENUM('Recoleccion','Fabricacion','Servicio','Exploracion') NOT NULL,
 estado ENUM('Actual','Retirada') NOT NULL DEFAULT 'Actual',
 descripcion VARCHAR(180) NOT NULL
) ENGINE=InnoDB;

-- =========================================================
-- 6. PERSONAJE_PROFESION
-- Un personaje puede no tener filas aquí o aprender varias
-- profesiones. El nivel se registra por personaje y profesión.
-- =========================================================
CREATE TABLE personaje_profesion (
 id_personaje INT NOT NULL,
 id_profesion TINYINT NOT NULL,
 nivel_habilidad SMALLINT NOT NULL DEFAULT 1,
 fecha_aprendizaje DATE NOT NULL,
 especializacion VARCHAR(100) NULL,
 PRIMARY KEY (id_personaje,id_profesion),
 KEY idx_pp_profesion (id_profesion),
 CONSTRAINT fk_pp_personaje FOREIGN KEY (id_personaje)
  REFERENCES personaje(id_personaje) ON UPDATE CASCADE ON DELETE CASCADE,
 CONSTRAINT fk_pp_profesion FOREIGN KEY (id_profesion)
  REFERENCES profesion(id_profesion) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================================================
-- 7. RECETAS DE ALQUIMIA - MIDNIGHT
-- El desbloqueo no siempre depende de un nivel numérico:
-- puede depender de descubrimientos, logros de fabricación,
-- especializaciones, conocimiento o reputación.
-- nivel_habilidad_minimo queda NULL cuando no existe un
-- umbral fijo publicado para esa receta.
-- =========================================================
CREATE TABLE receta_alquimia (
 id_receta SMALLINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(120) NOT NULL UNIQUE,
 nivel_habilidad_minimo TINYINT NULL,
 tipo_desbloqueo ENUM('Habilidad','Descubrimiento','Conocimiento','Reputacion','Vendedor','Botin') NOT NULL,
 requisito_desbloqueo VARCHAR(220) NOT NULL,
 categoria ENUM('Pocion','Tonico','Frasco','Vial','Caldero','Transmutacion','Piedra','Decoracion') NOT NULL,
 expansion VARCHAR(40) NOT NULL DEFAULT 'Midnight',
 id_profesion TINYINT NOT NULL,
 CONSTRAINT fk_receta_profesion FOREIGN KEY (id_profesion)
  REFERENCES profesion(id_profesion) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================================================
-- 8. FACCIONES DE REPUTACIÓN
-- Son organizaciones independientes de Alianza y Horda.
-- =========================================================
CREATE TABLE IF NOT EXISTS faccion_reputacion (
 id_faccion_reputacion SMALLINT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(80) NOT NULL UNIQUE,
 sede VARCHAR(100) NOT NULL,
 descripcion VARCHAR(220) NOT NULL
) ENGINE=InnoDB;

-- =========================================================
-- 9. PERSONAJE_FACCION
-- Un personaje puede acumular reputación con varias organizaciones.
-- =========================================================
CREATE TABLE IF NOT EXISTS personaje_faccion (
 id_personaje INT NOT NULL,
 id_faccion_reputacion SMALLINT NOT NULL,
 puntos_reputacion INT NOT NULL DEFAULT 0,
 nivel_reputacion ENUM('Neutral','Amistoso','Honorable','Venerado','Exaltado') NOT NULL DEFAULT 'Neutral',
 PRIMARY KEY (id_personaje,id_faccion_reputacion),
 KEY idx_pf_faccion (id_faccion_reputacion),
 CONSTRAINT fk_pf_personaje FOREIGN KEY (id_personaje)
  REFERENCES personaje(id_personaje) ON UPDATE CASCADE ON DELETE CASCADE,
 CONSTRAINT fk_pf_faccion FOREIGN KEY (id_faccion_reputacion)
  REFERENCES faccion_reputacion(id_faccion_reputacion) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
