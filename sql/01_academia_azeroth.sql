-- LA FORJA DEL JOIN | Base didáctica de práctica
-- Compatible con MySQL 8.0.16+.
CREATE DATABASE IF NOT EXISTS academia_azeroth CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE academia_azeroth;

SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS personaje_profesion;
DROP TABLE IF EXISTS personaje;
DROP TABLE IF EXISTS profesion;
DROP TABLE IF EXISTS raza;
DROP TABLE IF EXISTS faccion;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE faccion (
  id_faccion INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(40) NOT NULL UNIQUE,
  capital VARCHAR(60) NOT NULL,
  lider VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE raza (
  id_raza INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL UNIQUE,
  continente VARCHAR(60) NOT NULL,
  rasgo VARCHAR(60) NOT NULL,
  id_faccion INT NOT NULL,
  CONSTRAINT fk_raza_faccion FOREIGN KEY (id_faccion)
    REFERENCES faccion(id_faccion)
) ENGINE=InnoDB;

CREATE TABLE personaje (
  id_personaje INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL,
  clase VARCHAR(40) NOT NULL,
  nivel TINYINT UNSIGNED NOT NULL,
  servidor VARCHAR(50) NOT NULL,
  estado VARCHAR(12) NOT NULL DEFAULT 'Activo',
  id_raza INT NULL,
  CONSTRAINT chk_personaje_nivel CHECK (nivel BETWEEN 1 AND 80),
  CONSTRAINT chk_personaje_estado CHECK (estado IN ('Activo','Borrador')),
  CONSTRAINT fk_personaje_raza FOREIGN KEY (id_raza)
    REFERENCES raza(id_raza) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE profesion (
  id_profesion INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE personaje_profesion (
  id_personaje INT NOT NULL,
  id_profesion INT NOT NULL,
  nivel_habilidad SMALLINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (id_personaje,id_profesion),
  CONSTRAINT chk_nivel_habilidad CHECK (nivel_habilidad BETWEEN 1 AND 500),
  CONSTRAINT fk_pp_personaje FOREIGN KEY (id_personaje)
    REFERENCES personaje(id_personaje) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_pp_profesion FOREIGN KEY (id_profesion)
    REFERENCES profesion(id_profesion) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO faccion (id_faccion,nombre,capital,lider) VALUES
(1,'Alianza','Ventormenta','Consejo de la Alianza'),
(2,'Horda','Orgrimmar','Consejo de la Horda'),
(3,'Neutral','Dalaran','Consejo de Kirin Tor');

INSERT INTO raza (id_raza,nombre,continente,rasgo,id_faccion) VALUES
(1,'Humano','Reinos del Este','Versatilidad',1),
(2,'Orco','Kalimdor','Resistencia',2),
(3,'Elfo nocturno','Kalimdor','Agilidad',1),
(4,'Enano','Khaz Modan','Fortaleza',1),
(5,'No-muerto','Reinos del Este','Tenacidad',2),
(6,'Tauren','Kalimdor','Fuerza',2),
(7,'Goblin','Kezan','Ingenio',2),
(8,'Pandaren','Pandaria','Equilibrio',3);

INSERT INTO personaje (id_personaje,nombre,clase,nivel,servidor,estado,id_raza) VALUES
(101,'Aelric','Paladín',42,'Quel\'Thalas','Activo',1),
(102,'Morgha','Guerrero',38,'Ragnaros','Activo',2),
(103,'Sylwen','Druida',60,'Quel\'Thalas','Activo',3),
(104,'Bruni','Cazador',24,'Drakkari','Activo',4),
(105,'Vark','Chamán',18,'Ragnaros','Activo',2),
(106,'Nyxara','Bruja',51,'Ragnaros','Activo',5),
(107,'Oron','Druida',33,'Ragnaros','Activo',6),
(108,'Rukha','Monje',12,'Exodar','Borrador',NULL);

INSERT INTO profesion (id_profesion,nombre) VALUES
(1,'Minería'),(2,'Herrería'),(3,'Alquimia'),
(4,'Cocina'),(5,'Encantamiento'),(6,'Pesca');

INSERT INTO personaje_profesion (id_personaje,id_profesion,nivel_habilidad) VALUES
(101,1,145),(101,2,92),(102,1,110),(103,3,225),(103,6,170),
(104,2,80),(105,4,65),(106,5,190),(107,6,120);

SELECT 'faccion' AS tabla,COUNT(*) AS registros FROM faccion
UNION ALL SELECT 'raza',COUNT(*) FROM raza
UNION ALL SELECT 'personaje',COUNT(*) FROM personaje
UNION ALL SELECT 'profesion',COUNT(*) FROM profesion
UNION ALL SELECT 'personaje_profesion',COUNT(*) FROM personaje_profesion;