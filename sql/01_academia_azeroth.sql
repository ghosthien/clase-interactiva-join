-- LA FORJA DEL JOIN | ACADEMIA DE AZEROTH
-- Base didáctica basada en World of Warcraft: Midnight (Retail, 2026).
-- MySQL 8.0.16+
-- ADVERTENCIA: este script ELIMINA y recrea las tablas de academia_azeroth.
-- Respaldar la base de datos antes de ejecutarlo.

CREATE DATABASE IF NOT EXISTS academia_azeroth
 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE academia_azeroth;
SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS receta_alquimia;
DROP TABLE IF EXISTS personaje_profesion;
DROP TABLE IF EXISTS personaje;
DROP TABLE IF EXISTS profesion;
DROP TABLE IF EXISTS clase;
DROP TABLE IF EXISTS raza;
DROP TABLE IF EXISTS faccion;

SET FOREIGN_KEY_CHECKS = 1;

-- =========================================================
-- 1. FACCIONES
-- =========================================================
CREATE TABLE faccion (
 id_faccion TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(30) NOT NULL UNIQUE,
 capital VARCHAR(80) NOT NULL,
 descripcion VARCHAR(180) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO faccion (id_faccion,nombre,capital,descripcion) VALUES
(1,'Alianza','Ventormenta','Coalición de pueblos que defienden los reinos de la Alianza.'),
(2,'Horda','Orgrimmar','Coalición de pueblos unidos bajo los estandartes de la Horda.');

-- =========================================================
-- 2. RAZAS JUGABLES (26 en Retail: Midnight)
-- La facción_base indica afiliación habitual o posibilidad de elegir.
-- =========================================================
CREATE TABLE raza (
 id_raza TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(60) NOT NULL UNIQUE,
 tipo_raza ENUM('Principal','Aliada') NOT NULL,
 faccion_base ENUM('Alianza','Horda','Ambas') NOT NULL,
 zona_origen VARCHAR(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO raza (id_raza,nombre,tipo_raza,faccion_base,zona_origen) VALUES
(1,'Humano','Principal','Alianza','Reinos del Este'),
(2,'Enano','Principal','Alianza','Khaz Modan'),
(3,'Elfo de la noche','Principal','Alianza','Kalimdor'),
(4,'Gnomo','Principal','Alianza','Dun Morogh'),
(5,'Draenei','Principal','Alianza','Terrallende'),
(6,'Huargen','Principal','Alianza','Gilneas'),
(7,'Orco','Principal','Horda','Draenor'),
(8,'No-muerto','Principal','Horda','Claros de Tirisfal'),
(9,'Tauren','Principal','Horda','Mulgore'),
(10,'Trol','Principal','Horda','Islas del Eco'),
(11,'Elfo de sangre','Principal','Horda','Bosque Canción Eterna'),
(12,'Goblin','Principal','Horda','Kezan'),
(13,'Pandaren','Principal','Ambas','Pandaria'),
(14,'Dracthyr','Principal','Ambas','Islas Dragón'),
(15,'Elfo del Vacío','Aliada','Alianza','Telogrus'),
(16,'Draenei forjado por la Luz','Aliada','Alianza','Argus'),
(17,'Enano Hierro Negro','Aliada','Alianza','Profundidades de Roca Negra'),
(18,'Kul Tirano','Aliada','Alianza','Kul Tiras'),
(19,'Mecagnomo','Aliada','Alianza','Mechagon'),
(20,'Nocheterna','Aliada','Horda','Suramar'),
(21,'Tauren Monte Alto','Aliada','Horda','Monte Alto'),
(22,'Orco Mag''har','Aliada','Horda','Draenor'),
(23,'Trol Zandalari','Aliada','Horda','Zandalar'),
(24,'Vulpera','Aliada','Horda','Vol''dun'),
(25,'Terráneo','Aliada','Ambas','Khaz Algar'),
(26,'Haranir','Aliada','Ambas','Harandar');

-- =========================================================
-- 3. CLASES JUGABLES
-- Devourer se considera especialización de Cazador de demonios,
-- no una clase independiente.
-- =========================================================
CREATE TABLE clase (
 id_clase TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(50) NOT NULL UNIQUE,
 rol_principal VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO clase (id_clase,nombre,rol_principal) VALUES
(1,'Druida','Tanque, sanador o daño'),
(2,'Cazador','Daño'),
(3,'Mago','Daño'),
(4,'Paladín','Tanque, sanador o daño'),
(5,'Sacerdote','Sanador o daño'),
(6,'Pícaro','Daño'),
(7,'Chamán','Sanador o daño'),
(8,'Brujo','Daño'),
(9,'Guerrero','Tanque o daño'),
(10,'Caballero de la Muerte','Tanque o daño'),
(11,'Monje','Tanque, sanador o daño'),
(12,'Cazador de demonios','Tanque o daño'),
(13,'Evocador','Sanador o daño');

-- =========================================================
-- 4. PERSONAJES
-- Raza, clase y facción son obligatorias: ningún personaje
-- puede quedar sin esos datos.
-- =========================================================
CREATE TABLE personaje (
 id_personaje INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(70) NOT NULL,
 nivel TINYINT UNSIGNED NOT NULL,
 servidor VARCHAR(60) NOT NULL,
 estado ENUM('Activo','Borrador','Suspendido') NOT NULL DEFAULT 'Activo',
 fecha_creacion DATE NOT NULL,
 oro_acumulado DECIMAL(12,2) NOT NULL DEFAULT 0.00,
 id_raza TINYINT UNSIGNED NOT NULL,
 id_clase TINYINT UNSIGNED NOT NULL,
 id_faccion TINYINT UNSIGNED NOT NULL,
 KEY idx_personaje_raza (id_raza),
 KEY idx_personaje_clase (id_clase),
 KEY idx_personaje_faccion (id_faccion),
 CONSTRAINT chk_personaje_nivel CHECK (nivel BETWEEN 1 AND 90),
 CONSTRAINT chk_personaje_oro CHECK (oro_acumulado >= 0),
 CONSTRAINT fk_personaje_raza FOREIGN KEY (id_raza)
  REFERENCES raza(id_raza) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT fk_personaje_clase FOREIGN KEY (id_clase)
  REFERENCES clase(id_clase) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT fk_personaje_faccion FOREIGN KEY (id_faccion)
  REFERENCES faccion(id_faccion) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Personajes de ejemplo. Todos tienen raza, clase y facción.
INSERT INTO personaje
(id_personaje,nombre,nivel,servidor,estado,fecha_creacion,oro_acumulado,id_raza,id_clase,id_faccion)
VALUES
(1,'Aelric',80,'Ragnaros','Activo','2025-01-12',1250.00,1,4,1),
(2,'Morgha',80,'Ragnaros','Activo','2025-02-03',980.50,7,9,2),
(3,'Sylwen',80,'Quel''Thalas','Activo','2025-02-18',2450.00,3,1,1),
(4,'Bruni',80,'Ragnaros','Activo','2025-03-07',740.00,2,11,1),
(5,'Vark',80,'Azralon','Activo','2025-03-19',1800.00,9,7,2),
(6,'Nyxara',80,'Ragnaros','Activo','2025-04-02',3200.00,15,8,1),
(7,'Oron',80,'Quel''Thalas','Activo','2025-04-21',650.00,13,3,2),
(8,'Rukha',80,'Ragnaros','Activo','2025-05-11',410.00,24,2,2),
(9,'Thalara',75,'Ragnaros','Activo','2025-05-20',875.00,11,5,2),
(10,'Kharzug',72,'Azralon','Activo','2025-06-01',540.00,22,10,2),
(11,'Mirael',68,'Quel''Thalas','Activo','2025-06-13',2100.00,5,13,1),
(12,'Dornak',65,'Ragnaros','Activo','2025-07-04',330.00,17,9,1),
(13,'Lunara',60,'Ragnaros','Activo','2025-07-19',1500.00,20,3,2),
(14,'Korrin',55,'Azralon','Activo','2025-08-02',920.00,25,11,1),
(15,'Eryndor',50,'Quel''Thalas','Activo','2025-08-15',1150.00,26,7,2),
(16,'Pipwick',45,'Ragnaros','Borrador','2025-09-01',120.00,19,6,1);

-- =========================================================
-- 5. PROFESIONES
-- Se incluyen las 11 profesiones principales actuales y las
-- secundarias actuales. Primeros auxilios se conserva como
-- profesión histórica: fue retirada como profesión independiente.
-- =========================================================
CREATE TABLE profesion (
 id_profesion TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(60) NOT NULL UNIQUE,
 tipo ENUM('Principal','Secundaria','Historica') NOT NULL,
 categoria ENUM('Recoleccion','Fabricacion','Servicio','Exploracion') NOT NULL,
 estado ENUM('Actual','Retirada') NOT NULL DEFAULT 'Actual',
 descripcion VARCHAR(180) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO profesion (id_profesion,nombre,tipo,categoria,estado,descripcion) VALUES
(1,'Alquimia','Principal','Fabricacion','Actual','Elabora pociones, frascos, viales y transmutaciones.'),
(2,'Herrería','Principal','Fabricacion','Actual','Forja armas, armaduras y objetos metálicos.'),
(3,'Encantamiento','Principal','Servicio','Actual','Mejora equipo mediante encantamientos.'),
(4,'Ingeniería','Principal','Fabricacion','Actual','Construye dispositivos, mecanismos y artefactos.'),
(5,'Inscripción','Principal','Fabricacion','Actual','Elabora glifos, tintas, tratados y otros objetos.'),
(6,'Joyería','Principal','Fabricacion','Actual','Corta gemas y fabrica joyas.'),
(7,'Peletería','Principal','Fabricacion','Actual','Fabrica armaduras y objetos de cuero y malla.'),
(8,'Sastrería','Principal','Fabricacion','Actual','Confecciona armaduras de tela, bolsas y otros objetos.'),
(9,'Herboristería','Principal','Recoleccion','Actual','Recolecta hierbas y plantas.'),
(10,'Minería','Principal','Recoleccion','Actual','Extrae minerales y menas.'),
(11,'Desuello','Principal','Recoleccion','Actual','Obtiene cuero y escamas de criaturas.'),
(12,'Cocina','Secundaria','Fabricacion','Actual','Prepara alimentos y comidas con beneficios.'),
(13,'Pesca','Secundaria','Recoleccion','Actual','Captura peces y otros recursos acuáticos.'),
(14,'Arqueología','Secundaria','Exploracion','Actual','Investiga y reconstruye artefactos antiguos.'),
(15,'Primeros auxilios','Historica','Servicio','Retirada','Profesión histórica retirada como disciplina independiente; sus vendas pasaron a otros sistemas.');

-- =========================================================
-- 6. PERSONAJE_PROFESION
-- Un personaje puede no tener filas aquí o aprender varias
-- profesiones. El nivel se registra por personaje y profesión.
-- =========================================================
CREATE TABLE personaje_profesion (
 id_personaje INT UNSIGNED NOT NULL,
 id_profesion TINYINT UNSIGNED NOT NULL,
 nivel_habilidad SMALLINT UNSIGNED NOT NULL DEFAULT 1,
 fecha_aprendizaje DATE NOT NULL,
 especializacion VARCHAR(100) NULL,
 PRIMARY KEY (id_personaje,id_profesion),
 KEY idx_pp_profesion (id_profesion),
 CONSTRAINT chk_nivel_habilidad CHECK (nivel_habilidad >= 1),
 CONSTRAINT fk_pp_personaje FOREIGN KEY (id_personaje)
  REFERENCES personaje(id_personaje) ON UPDATE CASCADE ON DELETE CASCADE,
 CONSTRAINT fk_pp_profesion FOREIGN KEY (id_profesion)
  REFERENCES profesion(id_profesion) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO personaje_profesion
(id_personaje,id_profesion,nivel_habilidad,fecha_aprendizaje,especializacion)
VALUES
(1,1,62,'2025-01-20','Maestría alquímica'),
(1,9,80,'2025-01-20',NULL),
(1,12,45,'2025-01-22',NULL),
(2,4,55,'2025-02-10','Ingeniería'),
(2,10,70,'2025-02-10',NULL),
(3,8,35,'2025-02-25',NULL),
(3,3,50,'2025-02-25',NULL),
(4,2,48,'2025-03-10',NULL),
(4,10,60,'2025-03-10',NULL),
(5,13,75,'2025-03-25',NULL),
(5,12,40,'2025-03-25',NULL),
(6,1,25,'2025-04-08',NULL),
(6,5,30,'2025-04-08',NULL),
(7,6,65,'2025-04-25',NULL),
(8,11,55,'2025-05-15',NULL),
(9,12,22,'2025-05-25',NULL),
(10,2,90,'2025-06-05',NULL),
(10,4,35,'2025-06-05',NULL),
(11,3,70,'2025-06-18',NULL),
(12,10,44,'2025-07-08',NULL),
(13,9,80,'2025-07-22',NULL),
(14,7,38,'2025-08-06',NULL),
(15,13,20,'2025-08-20',NULL);

-- =========================================================
-- 7. RECETAS DE ALQUIMIA - MIDNIGHT
-- El desbloqueo no siempre depende de un nivel numérico:
-- puede depender de descubrimientos, logros de fabricación,
-- especializaciones, conocimiento o reputación.
-- nivel_habilidad_minimo queda NULL cuando no existe un
-- umbral fijo publicado para esa receta.
-- =========================================================
CREATE TABLE receta_alquimia (
 id_receta SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(120) NOT NULL UNIQUE,
 nivel_habilidad_minimo TINYINT UNSIGNED NULL,
 tipo_desbloqueo ENUM('Habilidad','Descubrimiento','Conocimiento','Reputacion','Vendedor','Botin') NOT NULL,
 requisito_desbloqueo VARCHAR(220) NOT NULL,
 categoria ENUM('Pocion','Tonico','Frasco','Vial','Caldero','Transmutacion','Piedra','Decoracion') NOT NULL,
 expansion VARCHAR(40) NOT NULL DEFAULT 'Midnight',
 id_profesion TINYINT UNSIGNED NOT NULL,
 CONSTRAINT fk_receta_profesion FOREIGN KEY (id_profesion)
  REFERENCES profesion(id_profesion) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO receta_alquimia
(id_receta,nombre,nivel_habilidad_minimo,tipo_desbloqueo,requisito_desbloqueo,categoria,expansion,id_profesion)
VALUES
(1,'Silvermoon Health Potion',1,'Habilidad','Aprendida con instructor de profesión.','Pocion','Midnight',1),
(2,'Light''s Potential',NULL,'Descubrimiento','Completar el requisito de fabricación y descubrirla en la Caldera de Camberon.','Pocion','Midnight',1),
(3,'Potion of Zealotry',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Pocion','Midnight',1),
(4,'Light''s Preservation',NULL,'Conocimiento','Especialización Potion Prowess, ruta Path of Light.','Pocion','Midnight',1),
(5,'Lightfused Mana Potion',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Pocion','Midnight',1),
(6,'Refreshing Serum',15,'Habilidad','Aprendida con instructor de profesión.','Pocion','Midnight',1),
(7,'Enlightenment Tonic',5,'Habilidad','Aprendida con instructor de profesión.','Tonico','Midnight',1),
(8,'Concentrated Silvermoon Health Potion',50,'Reputacion','Renombre 5 con Zul''jarra''s Forces y 150 Artisan''s Moxie.','Pocion','Midnight',1),
(9,'Liquid Luster',50,'Vendedor','Comprar a Skull of Er''inye por 2,500 Corrosive Coins y 150 Artisan''s Moxie.','Pocion','Midnight',1),
(10,'Potion of Devoured Dreams',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Pocion','Midnight',1),
(11,'Potion of Recklessness',50,'Reputacion','Renombre 5 con The Singularity y 1,500 monedas más 150 Artisan''s Moxie.','Pocion','Midnight',1),
(12,'Amani Extract',50,'Reputacion','Renombre 5 con Amani Tribe y 150 Artisan''s Moxie.','Pocion','Midnight',1),
(13,'Draught of Rampant Abandon',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Pocion','Midnight',1),
(14,'Void-Shrouded Tincture',NULL,'Conocimiento','Especialización Potion Prowess, ruta Path of Void.','Tonico','Midnight',1),
(15,'Entropic Extract',5,'Habilidad','Aprendida con instructor de profesión.','Tonico','Midnight',1),
(16,'Alluring Nostrum',50,'Reputacion','Reputación con Captain Tokka (Cursed Angler) y 150 Artisan''s Moxie.','Pocion','Midnight',1),
(17,'Voidlight Potion Cauldron',NULL,'Conocimiento','Especialización Potion Prowess: inversión de 30 puntos.','Caldero','Midnight',1),
(18,'Cauldron of Sin''dorei Flasks',NULL,'Conocimiento','Especialización Fluent in Flasks: inversión de 30 puntos.','Caldero','Midnight',1),
(19,'Haranir Phial of Finesse',NULL,'Conocimiento','Especialización Fluent in Flasks, ruta Haranir Secrets.','Vial','Midnight',1),
(20,'Haranir Phial of Ingenuity',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Vial','Midnight',1),
(21,'Haranir Phial of Perception',50,'Reputacion','Renombre 5 con Hara''ti y 150 Artisan''s Moxie.','Vial','Midnight',1),
(22,'Flask of the Blood Knights',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Frasco','Midnight',1),
(23,'Flask of the Magisters',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Frasco','Midnight',1),
(24,'Flask of the Shattered Sun',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Frasco','Midnight',1),
(25,'Flask of Thalassian Resistance',NULL,'Conocimiento','Especialización Fluent in Flasks, ruta Sin''dorei Specialist.','Frasco','Midnight',1),
(26,'Vicious Thalassian Flask of Honor',50,'Vendedor','Comprar al vendedor Mirvedon con 7,500 puntos de Honor.','Frasco','Midnight',1),
(27,'Bouquet of Herbs',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Transmutacion','Midnight',1),
(28,'Box of Rocks',NULL,'Conocimiento','Especialización Transmutation Authority.','Transmutacion','Midnight',1),
(29,'School of Gems',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Transmutacion','Midnight',1),
(30,'Wondrous Synergist',NULL,'Conocimiento','Especialización Transmutation Authority, ruta Synthesis Synergy.','Transmutacion','Midnight',1),
(31,'Transmute: Mote of Light',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Transmutacion','Midnight',1),
(32,'Transmute: Mote of Primal Energy',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Transmutacion','Midnight',1),
(33,'Transmute: Mote of Pure Void',NULL,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Transmutacion','Midnight',1),
(34,'Transmute: Mote of Wild Magic',5,'Habilidad','Aprendida con instructor de profesión.','Transmutacion','Midnight',1),
(35,'Composite Flora',10,'Habilidad','Aprendida con instructor de profesión.','Transmutacion','Midnight',1),
(36,'Magister''s Alchemist Stone',NULL,'Conocimiento','Especialización Transmutation Authority: inversión de 30 puntos.','Piedra','Midnight',1),
(37,'Primal Philosopher''s Stone',10,'Descubrimiento','Descubrimiento mediante la Caldera de Camberon.','Piedra','Midnight',1),
(38,'Silvermoon Spire Fountain',50,'Botin','Botín de Heavy Trunk.','Decoracion','Midnight',1),
(39,'Entropic Illuminant',50,'Botin','Botín de tesoros de Voidstorm.','Decoracion','Midnight',1),
(40,'Haranir Preserving Agents',50,'Vendedor','Comprar a Melaris o Lyrendal por 150 Artisan''s Moxie.','Decoracion','Midnight',1),
(41,'Riftstone',50,'Botin','Botín de Heavy Trunk.','Decoracion','Midnight',1),
(42,'Rootbound Vat',50,'Reputacion','Renombre 5 con Hara''ti y 150 Artisan''s Moxie.','Decoracion','Midnight',1),
(43,'Sunsmoke Censer',50,'Vendedor','Comprar a Melaris o Lyrendal por 150 Artisan''s Moxie.','Decoracion','Midnight',1),
(44,'Ersatz Venom Splatter',50,'Vendedor','Comprar a Construct V''anore por 500 Remnant of Anguish y 150 Artisan''s Moxie (rango 2).','Decoracion','Midnight',1);

-- =========================================================
-- CONSULTAS DE COMPROBACIÓN INICIAL
-- =========================================================
-- Catálogos:
-- SELECT * FROM raza ORDER BY nombre;
-- SELECT * FROM clase ORDER BY nombre;
-- SELECT * FROM profesion ORDER BY tipo, nombre;
-- SELECT * FROM receta_alquimia ORDER BY categoria, nivel_habilidad_minimo;
--
-- Verificar que no existan personajes sin raza, clase o facción:
-- SELECT * FROM personaje
-- WHERE id_raza IS NULL OR id_clase IS NULL OR id_faccion IS NULL;
--
-- Verificar personajes sin profesión (caso didáctico válido):
-- SELECT p.nombre
-- FROM personaje p
-- LEFT JOIN personaje_profesion pp ON p.id_personaje = pp.id_personaje
-- WHERE pp.id_personaje IS NULL;
--
-- Ejemplo: recetas con requisito de habilidad conocido:
-- SELECT nombre, nivel_habilidad_minimo
-- FROM receta_alquimia
-- WHERE nivel_habilidad_minimo IS NOT NULL
-- ORDER BY nivel_habilidad_minimo;
--
-- NOTA DIDÁCTICA:
-- Midnight no desbloquea todas las recetas mediante un nivel fijo.
-- Algunas requieren descubrimientos/retos de fabricación, especializaciones,
-- conocimiento, reputación, vendedor o botín. Por eso se modelan por separado.
