-- LA FORJA DEL JOIN | 30 CONSULTAS DE PRÁCTICA Y REFERENCIA
-- MySQL 8.0.16+ | 10 INNER + 10 LEFT + 10 RIGHT JOIN.
-- Progresión: coincidencias -> múltiples tablas -> filtros ->
-- CONCAT/GROUP_CONCAT -> GROUP BY/HAVING/ORDER BY.
USE academia_azeroth;

-- ============================================================
-- A. INNER JOIN — 10 consultas
-- ============================================================
-- INNER 01. Personajes que tienen raza.
SELECT p.id_personaje,p.nombre AS personaje,r.nombre AS raza
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
ORDER BY p.nombre;

-- INNER 02. Incorporar la facción de la raza.
SELECT p.nombre AS personaje,r.nombre AS raza,f.nombre AS faccion
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion
ORDER BY f.nombre,p.nombre;

-- INNER 03. Personajes de nivel 40 o superior.
SELECT p.nombre,p.clase,p.nivel,r.nombre AS raza
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
WHERE p.nivel>=40 ORDER BY p.nivel DESC,p.nombre;

-- INNER 04. Filtrar por facción.
SELECT p.nombre AS personaje,p.nivel,r.nombre AS raza,f.nombre AS faccion
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion
WHERE f.nombre IN ('Alianza','Horda') ORDER BY f.nombre,p.nivel DESC;

-- INNER 05. CONCAT para construir una ficha.
SELECT CONCAT(p.nombre,' - ',p.clase,' nivel ',p.nivel) AS ficha_personaje,
r.nombre AS raza,f.nombre AS faccion
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion ORDER BY p.nombre;

-- INNER 06. Personajes y profesiones mediante la tabla puente.
SELECT p.nombre AS personaje,pr.nombre AS profesion,pp.nivel_habilidad
FROM personaje p INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
INNER JOIN profesion pr ON pr.id_profesion=pp.id_profesion
ORDER BY p.nombre,pp.nivel_habilidad DESC;

-- INNER 07. Profesiones avanzadas con habilidad igual o superior a 200.
SELECT p.nombre AS personaje,pr.nombre AS profesion,pr.categoria,pp.nivel_habilidad
FROM personaje p INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
INNER JOIN profesion pr ON pr.id_profesion=pp.id_profesion
WHERE pr.dificultad='Avanzada' AND pp.nivel_habilidad>=200
ORDER BY pp.nivel_habilidad DESC;

-- INNER 08. Agrupar por profesión.
SELECT pr.nombre AS profesion,COUNT(DISTINCT pp.id_personaje) AS total_personajes,
ROUND(AVG(pp.nivel_habilidad),1) AS habilidad_promedio
FROM profesion pr INNER JOIN personaje_profesion pp ON pp.id_profesion=pr.id_profesion
INNER JOIN personaje p ON p.id_personaje=pp.id_personaje
GROUP BY pr.id_profesion,pr.nombre ORDER BY total_personajes DESC,pr.nombre;

-- INNER 09. Agrupar por facción y clase.
SELECT f.nombre AS faccion,p.clase,COUNT(*) AS total_personajes,
ROUND(AVG(p.nivel),1) AS nivel_promedio
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion
GROUP BY f.id_faccion,f.nombre,p.clase
HAVING COUNT(*)>=1 ORDER BY f.nombre,total_personajes DESC;

-- INNER 10. Informe integrado con GROUP_CONCAT.
SELECT CONCAT(p.nombre,' (',p.clase,')') AS personaje,r.nombre AS raza,f.nombre AS faccion,
GROUP_CONCAT(DISTINCT pr.nombre ORDER BY pr.nombre SEPARATOR ', ') AS profesiones
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion
INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
INNER JOIN profesion pr ON pr.id_profesion=pp.id_profesion
GROUP BY p.id_personaje,p.nombre,p.clase,r.nombre,f.nombre
ORDER BY f.nombre,p.nombre;

-- ============================================================
-- B. LEFT JOIN — 10 consultas
-- ============================================================
-- LEFT 01. Conservar todos los personajes.
SELECT p.id_personaje,p.nombre AS personaje,r.nombre AS raza
FROM personaje p LEFT JOIN raza r ON r.id_raza=p.id_raza ORDER BY p.nombre;

-- LEFT 02. Conservar personajes y mostrar raza y facción si existen.
SELECT p.nombre AS personaje,r.nombre AS raza,f.nombre AS faccion
FROM personaje p LEFT JOIN raza r ON r.id_raza=p.id_raza
LEFT JOIN faccion f ON f.id_faccion=r.id_faccion ORDER BY p.nombre;

-- LEFT 03. Personajes sin raza.
SELECT p.id_personaje,p.nombre FROM personaje p
LEFT JOIN raza r ON r.id_raza=p.id_raza WHERE r.id_raza IS NULL ORDER BY p.id_personaje;

-- LEFT 04. Personajes de Ragnaros, con o sin raza.
SELECT p.nombre,p.servidor,p.nivel,r.nombre AS raza
FROM personaje p LEFT JOIN raza r ON r.id_raza=p.id_raza
WHERE p.servidor='Ragnaros' ORDER BY p.nivel DESC;

-- LEFT 05. Todos los personajes, aunque no tengan profesión.
SELECT p.nombre AS personaje,pr.nombre AS profesion,pp.nivel_habilidad
FROM personaje p LEFT JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
LEFT JOIN profesion pr ON pr.id_profesion=pp.id_profesion ORDER BY p.nombre,pr.nombre;

-- LEFT 06. Personajes sin profesión.
SELECT p.id_personaje,p.nombre FROM personaje p
LEFT JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
WHERE pp.id_personaje IS NULL ORDER BY p.nombre;

-- LEFT 07. Contar profesiones por personaje, incluyendo cero.
SELECT p.id_personaje,p.nombre,COUNT(pp.id_profesion) AS total_profesiones
FROM personaje p LEFT JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
GROUP BY p.id_personaje,p.nombre ORDER BY total_profesiones DESC,p.nombre;

-- LEFT 08. Resumen por raza, incluyendo razas sin personajes.
SELECT r.nombre AS raza,COUNT(p.id_personaje) AS total_personajes,
ROUND(AVG(p.nivel),1) AS nivel_promedio
FROM raza r LEFT JOIN personaje p ON p.id_raza=r.id_raza
GROUP BY r.id_raza,r.nombre ORDER BY total_personajes DESC,r.nombre;

-- LEFT 09. Todas las facciones y sus cantidades.
SELECT f.nombre AS faccion,COUNT(DISTINCT r.id_raza) AS total_razas,
COUNT(DISTINCT p.id_personaje) AS total_personajes
FROM faccion f LEFT JOIN raza r ON r.id_faccion=f.id_faccion
LEFT JOIN personaje p ON p.id_raza=r.id_raza
GROUP BY f.id_faccion,f.nombre ORDER BY total_personajes DESC,f.nombre;

-- LEFT 10. Informe de personaje, raza, facción y profesiones.
SELECT p.nombre AS personaje,p.clase,p.nivel,
COALESCE(r.nombre,'Sin raza asignada') AS raza,
COALESCE(f.nombre,'Sin facción') AS faccion,
COALESCE(GROUP_CONCAT(DISTINCT pr.nombre ORDER BY pr.nombre SEPARATOR ', '),'Sin profesión') AS profesiones
FROM personaje p LEFT JOIN raza r ON r.id_raza=p.id_raza
LEFT JOIN faccion f ON f.id_faccion=r.id_faccion
LEFT JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
LEFT JOIN profesion pr ON pr.id_profesion=pp.id_profesion
GROUP BY p.id_personaje,p.nombre,p.clase,p.nivel,r.nombre,f.nombre
ORDER BY p.nivel DESC,p.nombre;

-- ============================================================
-- C. RIGHT JOIN — 10 consultas
-- ============================================================
-- RIGHT 01. Conservar todas las razas.
SELECT r.id_raza,r.nombre AS raza,p.nombre AS personaje
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza ORDER BY r.nombre,p.nombre;

-- RIGHT 02. Todas las razas con facción y personaje.
SELECT r.nombre AS raza,f.nombre AS faccion,p.nombre AS personaje
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza
LEFT JOIN faccion f ON f.id_faccion=r.id_faccion ORDER BY f.nombre,r.nombre;

-- RIGHT 03. Razas sin personajes.
SELECT r.id_raza,r.nombre AS raza FROM personaje p
RIGHT JOIN raza r ON r.id_raza=p.id_raza WHERE p.id_personaje IS NULL ORDER BY r.nombre;

-- RIGHT 04. Conservar todas las profesiones, incluso sin asignación.
SELECT pr.id_profesion,pr.nombre AS profesion,p.nombre AS personaje,pp.nivel_habilidad
FROM personaje p INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
RIGHT JOIN profesion pr ON pr.id_profesion=pp.id_profesion ORDER BY pr.nombre,p.nombre;

-- RIGHT 05. Contar asignaciones por profesión, incluyendo cero.
SELECT pr.id_profesion,pr.nombre AS profesion,COUNT(pp.id_personaje) AS total_asignaciones
FROM personaje_profesion pp RIGHT JOIN profesion pr ON pr.id_profesion=pp.id_profesion
GROUP BY pr.id_profesion,pr.nombre ORDER BY total_asignaciones DESC,pr.nombre;

-- RIGHT 06. Todas las facciones y cantidad de razas.
SELECT f.id_faccion,f.nombre AS faccion,COUNT(r.id_raza) AS total_razas
FROM raza r RIGHT JOIN faccion f ON f.id_faccion=r.id_faccion
GROUP BY f.id_faccion,f.nombre ORDER BY total_razas DESC,f.nombre;

-- RIGHT 07. Todas las facciones con sus razas y personajes.
SELECT f.nombre AS faccion,r.nombre AS raza,p.nombre AS personaje
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza
RIGHT JOIN faccion f ON f.id_faccion=r.id_faccion ORDER BY f.nombre,r.nombre,p.nombre;

-- RIGHT 08. Resumen por raza, conservando razas sin personajes.
SELECT r.nombre AS raza,COUNT(p.id_personaje) AS total_personajes,
COALESCE(ROUND(AVG(p.nivel),1),0) AS nivel_promedio
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza
GROUP BY r.id_raza,r.nombre ORDER BY total_personajes DESC,r.nombre;

-- RIGHT 09. Todas las profesiones y lista de personajes.
SELECT pr.nombre AS profesion,
COALESCE(GROUP_CONCAT(p.nombre ORDER BY p.nombre SEPARATOR ', '),'Sin personajes asignados') AS personajes
FROM personaje p INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
RIGHT JOIN profesion pr ON pr.id_profesion=pp.id_profesion
GROUP BY pr.id_profesion,pr.nombre ORDER BY pr.nombre;

-- RIGHT 10. Informe de cobertura por facción y raza.
SELECT f.nombre AS faccion,r.nombre AS raza,COUNT(p.id_personaje) AS total_personajes,
COALESCE(SUM(p.nivel),0) AS suma_niveles,COALESCE(ROUND(AVG(p.nivel),1),0) AS nivel_promedio
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza
RIGHT JOIN faccion f ON f.id_faccion=r.id_faccion
GROUP BY f.id_faccion,f.nombre,r.id_raza,r.nombre
ORDER BY f.nombre,total_personajes DESC,r.nombre;
