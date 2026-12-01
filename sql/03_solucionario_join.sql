-- LA FORJA DEL JOIN | SOLUCIONARIO 03
-- Academia de Azeroth
-- MySQL 8.0.16+
-- Respuestas para las seis consultas de la actividad interactiva.
-- Ejecutar cada consulta por separado o el archivo completo.
 
USE academia_azeroth;

/* ============================================================================
   CONSULTA 01 - PERSONAJES CON RAZA ASIGNADA
   Mostrar nombre, clase, nivel y raza de los personajes que tienen una raza.
   INNER JOIN conserva solamente las filas con coincidencia en ambas tablas.
   ============================================================================ */

SELECT
    p.nombre AS personaje,
    p.clase,
    p.nivel,
    r.nombre AS raza
FROM personaje AS p
INNER JOIN raza AS r
    ON p.id_raza = r.id_raza
ORDER BY p.nombre;


/* ============================================================================
   CONSULTA 02 - TODOS LOS PERSONAJES
   Incluir todos los personajes, aunque no tengan raza asignada.
   En esos casos, las columnas de RAZA mostrarán NULL.
   ============================================================================ */

SELECT
    p.nombre AS personaje,
    p.clase,
    p.nivel,
    r.nombre AS raza
FROM personaje AS p
LEFT JOIN raza AS r
    ON p.id_raza = r.id_raza
ORDER BY p.nombre;


/* ============================================================================
   CONSULTA 03 - CENSO COMPLETO DE RAZAS
   Incluir todas las razas, incluso aquellas que no tienen personajes.
   RIGHT JOIN conserva todas las filas de la tabla RAZA, ubicada a la derecha.
   ============================================================================ */

SELECT
    r.nombre AS raza,
    p.nombre AS personaje
FROM personaje AS p
RIGHT JOIN raza AS r
    ON p.id_raza = r.id_raza
ORDER BY r.nombre, p.nombre;


/* ============================================================================
   CONSULTA 04 - PERSONAJES, RAZAS Y FACCIONES
   Mostrar personaje, raza, facción y capital de la facción.
   INNER JOIN considera únicamente registros con relaciones completas.
   ============================================================================ */

SELECT
    p.nombre AS personaje,
    r.nombre AS raza,
    f.nombre AS faccion,
    f.capital
FROM personaje AS p
INNER JOIN raza AS r
    ON p.id_raza = r.id_raza
INNER JOIN faccion AS f
    ON r.id_faccion = f.id_faccion
ORDER BY p.nombre;


/* ============================================================================
   CONSULTA 05 - PROFESIONES DE TODOS LOS PERSONAJES
   Incluir todos los personajes y sus profesiones, si las tienen.
   LEFT JOIN permite conservar personajes sin profesión registrada.
   ============================================================================ */

SELECT
    p.nombre AS personaje,
    pr.nombre AS profesion,
    pp.nivel_habilidad
FROM personaje AS p
LEFT JOIN personaje_profesion AS pp
    ON p.id_personaje = pp.id_personaje
LEFT JOIN profesion AS pr
    ON pp.id_profesion = pr.id_profesion
ORDER BY p.nombre, pr.nombre;


/* ============================================================================
   CONSULTA 06 - PERSONAJES SIN PROFESIÓN
   Mostrar únicamente los personajes que no tienen profesión asociada.
   IS NULL identifica las filas sin coincidencia en la tabla puente.
   ============================================================================ */

SELECT
    p.nombre AS personaje
FROM personaje AS p
LEFT JOIN personaje_profesion AS pp
    ON p.id_personaje = pp.id_personaje
WHERE pp.id_personaje IS NULL
ORDER BY p.nombre;
