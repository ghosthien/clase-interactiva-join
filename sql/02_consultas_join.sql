-- LA FORJA DEL JOIN | 30 ACTIVIDADES Y SOLUCIONARIO DOCENTE
-- MySQL 8.0.16+
-- Progresión: relaciones simples, filtros, múltiples JOIN y agrupaciones.
-- Recursos trabajados: CONCAT(), COUNT(), WHERE, ORDER BY, GROUP BY y HAVING.
-- No se utilizan COALESCE(), GROUP_CONCAT(), ROUND(), SUM(), AVG() ni funciones similares.

USE academia_azeroth;


/* ============================================================================
   SECCIÓN 1. ACTIVIDADES PARA LOS ESTUDIANTES
   No ejecutar las respuestas hasta que el docente lo indique.
   ============================================================================ */

/*----------------------------------------------------------------------------
ACTIVIDAD 01 - INNER JOIN
Requerimiento:
La dirección necesita identificar los personajes que tienen una raza asignada.

Indicaciones:
- Relacionar Personaje con Raza;
- mostrar identificador, nombre y raza;
- ordenar por nombre.

Pregunta:
¿Qué columnas permiten relacionar ambas tablas?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 02 - INNER JOIN
Requerimiento:
El consejo necesita conocer la raza y la facción a la que pertenece cada personaje.

Indicaciones:
- Relacionar Personaje, Raza y Faccion;
- mostrar personaje, raza y facción;
- ordenar por facción y personaje.

Pregunta:
¿Por qué se necesitan dos condiciones de unión para relacionar las tres tablas?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 03 - INNER JOIN
Requerimiento:
La Academia requiere un listado de personajes de nivel 40 o superior que tengan una raza registrada.

Indicaciones:
- Relacionar Personaje con Raza;
- mostrar nombre, clase, nivel y raza;
- aplicar el filtro de nivel;
- ordenar de mayor a menor nivel.

Pregunta:
¿Qué registros quedan excluidos por el INNER JOIN y cuáles por el filtro de nivel?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 04 - INNER JOIN
Requerimiento:
El consejo desea revisar los personajes que pertenecen a las facciones Alianza o Horda.

Indicaciones:
- Relacionar Personaje, Raza y Faccion;
- mostrar personaje, raza y facción;
- utilizar IN para filtrar las dos facciones solicitadas.

Pregunta:
¿Qué ventaja tiene utilizar IN en lugar de escribir dos condiciones unidas por OR?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 05 - INNER JOIN
Requerimiento:
El registro de la Academia necesita presentar una ficha breve de cada personaje con su clase y nivel.

Indicaciones:
- Relacionar Personaje, Raza y Faccion;
- utilizar CONCAT para construir una descripción;
- mostrar además raza y facción.

Pregunta:
¿Qué columnas se utilizan como argumentos de CONCAT?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 06 - INNER JOIN
Requerimiento:
La oficina de oficios necesita conocer las profesiones aprendidas por cada personaje y su nivel de habilidad.

Indicaciones:
- Relacionar Personaje, Personaje_Profesion y Profesion;
- mostrar personaje, profesión y nivel de habilidad.

Pregunta:
¿Qué función cumple la tabla Personaje_Profesion en esta relación?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 07 - INNER JOIN
Requerimiento:
El instructor necesita identificar personajes que practican profesiones de dificultad Avanzada y tienen habilidad igual o superior a 200.

Indicaciones:
- Relacionar Personaje, Personaje_Profesion y Profesion;
- filtrar por dificultad y nivel de habilidad;
- ordenar de mayor a menor habilidad.

Pregunta:
¿Por qué las condiciones del filtro hacen referencia a dos tablas diferentes?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 08 - INNER JOIN
Requerimiento:
La dirección quiere revisar personajes de una facción determinada que además hayan aprendido una profesión de categoría Artesanía.

Indicaciones:
- Relacionar Personaje, Raza, Faccion, Personaje_Profesion y Profesion;
- filtrar por facción y categoría;
- mostrar los datos principales.

Pregunta:
¿Qué efecto tiene utilizar INNER JOIN en todas las relaciones de esta consulta?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 09 - INNER JOIN
Requerimiento:
La coordinación necesita conocer cuántos personajes de cada clase tienen una raza registrada.

Indicaciones:
- Relacionar Personaje con Raza;
- agrupar por clase;
- contar los personajes;
- ordenar por cantidad;
- mostrar solo los grupos con más de un personaje.

Pregunta:
¿Qué diferencia existe entre WHERE y HAVING en esta consulta?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 10 - INNER JOIN
Requerimiento:
El consejo solicita un resumen de la cantidad de personajes por facción y clase, considerando solo personajes de nivel 30 o superior.

Indicaciones:
- Relacionar Personaje, Raza y Faccion;
- filtrar el nivel antes de agrupar;
- agrupar por facción y clase;
- ordenar por facción y cantidad.

Pregunta:
¿Por qué el filtro de nivel se aplica con WHERE y no con HAVING?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 11 - LEFT JOIN
Requerimiento:
La dirección necesita un listado de todos los personajes, incluso aquellos que todavía no tienen una raza asignada.

Indicaciones:
- Utilizar Personaje como tabla principal;
- relacionar con Raza mediante LEFT JOIN;
- mostrar identificador, personaje y raza.

Pregunta:
¿Por qué se conservan los personajes que no tienen una raza relacionada?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 12 - LEFT JOIN
Requerimiento:
El consejo solicita todos los personajes con su raza y facción cuando estas relaciones estén disponibles.

Indicaciones:
- Utilizar Personaje como tabla principal;
- relacionar con Raza y Faccion mediante LEFT JOIN;
- mostrar las tres entidades.

Pregunta:
¿Qué valores aparecen en las columnas de Raza y Faccion cuando el personaje no tiene raza?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 13 - LEFT JOIN
Requerimiento:
La administración necesita identificar personajes que aún no tienen una raza asignada.

Indicaciones:
- Partir desde Personaje;
- relacionar con Raza mediante LEFT JOIN;
- filtrar las filas sin coincidencia en Raza.

Pregunta:
¿Por qué se utiliza IS NULL sobre una columna de Raza?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 14 - LEFT JOIN
Requerimiento:
La administración del servidor Ragnaros necesita revisar todos sus personajes, incluso si alguno no tiene raza asignada.

Indicaciones:
- Utilizar Personaje como tabla principal;
- relacionar con Raza mediante LEFT JOIN;
- filtrar por servidor;
- mostrar nombre, servidor, nivel y raza.

Pregunta:
¿Por qué el filtro por servidor no elimina los personajes sin raza?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 15 - LEFT JOIN
Requerimiento:
La oficina de oficios necesita un listado de todos los personajes y las profesiones que han aprendido, incluyendo quienes no tienen ninguna.

Indicaciones:
- Utilizar Personaje como tabla principal;
- relacionar con Personaje_Profesion y Profesion mediante LEFT JOIN;
- mostrar personaje, profesión y habilidad.

Pregunta:
¿Qué diferencia habría si se utilizaran INNER JOIN en ambas relaciones?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 16 - LEFT JOIN
Requerimiento:
La dirección necesita identificar los personajes que todavía no han aprendido ninguna profesión.

Indicaciones:
- Utilizar Personaje como tabla principal;
- relacionar con Personaje_Profesion mediante LEFT JOIN;
- filtrar los registros sin coincidencia.

Pregunta:
¿Qué columna permite comprobar que no existe una profesión asociada?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 17 - LEFT JOIN
Requerimiento:
La coordinación necesita conocer cuántas profesiones tiene cada personaje, incluyendo a quienes tienen cero.

Indicaciones:
- Utilizar Personaje como tabla principal;
- relacionar con Personaje_Profesion mediante LEFT JOIN;
- agrupar por personaje;
- contar las profesiones;
- mostrar solo personajes con cero o una profesión.

Pregunta:
¿Por qué se cuenta pp.id_profesion y no COUNT(*)?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 18 - LEFT JOIN
Requerimiento:
La dirección de razas necesita conocer todas las razas y los personajes asociados, incluso cuando una raza no tenga personajes.

Indicaciones:
- Utilizar Raza como tabla principal;
- relacionar con Personaje mediante LEFT JOIN;
- agrupar por raza;
- contar los personajes.

Pregunta:
¿Qué tabla debe ubicarse a la izquierda para conservar todas las razas?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 19 - LEFT JOIN
Requerimiento:
El consejo necesita revisar todas las facciones, sus razas y los personajes asociados, incluyendo facciones sin razas.

Indicaciones:
- Relacionar Faccion con Raza y Personaje mediante LEFT JOIN;
- contar identificadores de raza y personaje;
- agrupar por facción.

Pregunta:
¿Por qué se cuentan identificadores de las tablas relacionadas y no COUNT(*)?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 20 - LEFT JOIN
Requerimiento:
La dirección necesita un listado de todas las razas de la facción Alianza y sus personajes de nivel 40 o superior, sin excluir razas que no tengan personajes de ese nivel.

Indicaciones:
- Relacionar Faccion con Raza mediante INNER JOIN;
- incorporar Personaje mediante LEFT JOIN;
- aplicar la condición de nivel en ON;
- ordenar por raza y personaje.

Pregunta:
¿Qué ocurriría si el filtro p.nivel >= 40 se ubicara en WHERE en lugar de ON?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 21 - RIGHT JOIN
Requerimiento:
El consejo de razas necesita un listado de todas las razas y los personajes asociados, incluso cuando una raza no tenga personajes.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN;
- mostrar identificador y nombre de raza junto al personaje.

Pregunta:
¿Qué tabla se conserva al utilizar RIGHT JOIN?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 22 - RIGHT JOIN
Requerimiento:
La dirección solicita todas las razas, su facción y los personajes asociados, sin excluir razas que no tengan personajes.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN;
- incorporar Faccion mediante INNER JOIN en la relación de raza;
- mostrar raza, facción y personaje.

Pregunta:
¿Por qué las razas sin personajes siguen apareciendo?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 23 - RIGHT JOIN
Requerimiento:
La coordinación necesita identificar las razas que todavía no tienen personajes registrados.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN;
- filtrar las filas donde el identificador del personaje sea NULL.

Pregunta:
¿Qué representa el valor NULL en la columna del personaje?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 24 - RIGHT JOIN
Requerimiento:
La oficina de oficios necesita un catálogo de todas las profesiones, incluso aquellas que no han sido asignadas a ningún personaje.

Indicaciones:
- Relacionar Personaje_Profesion con Profesion mediante RIGHT JOIN;
- incorporar Personaje mediante LEFT JOIN;
- mostrar profesión, personaje y nivel de habilidad.

Pregunta:
¿Qué tabla queda preservada por el RIGHT JOIN?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 25 - RIGHT JOIN
Requerimiento:
La dirección necesita conocer las profesiones que tienen al menos una asignación y conservar también las que no tienen personajes.

Indicaciones:
- Relacionar Personaje_Profesion con Profesion mediante RIGHT JOIN;
- agrupar por profesión;
- contar las asignaciones;
- ordenar por nombre.

Pregunta:
¿Por qué COUNT(pp.id_personaje) permite obtener cero para una profesión sin asignaciones?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 26 - RIGHT JOIN
Requerimiento:
El consejo necesita conocer todas las facciones y la cantidad de razas pertenecientes a cada una, incluso si una facción no tiene razas.

Indicaciones:
- Relacionar Raza con Faccion mediante RIGHT JOIN;
- agrupar por facción;
- contar identificadores de raza.

Pregunta:
¿Qué tabla se conserva en esta consulta?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 27 - RIGHT JOIN
Requerimiento:
La dirección solicita todas las facciones, sus razas y los personajes asociados, sin excluir facciones aunque no tengan registros relacionados.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN y luego conservar todas las facciones con otro RIGHT JOIN;
- mostrar las tres entidades.

Pregunta:
¿Qué sucede con los campos de raza y personaje cuando una facción no tiene registros relacionados?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 28 - RIGHT JOIN
Requerimiento:
La coordinación necesita revisar todas las razas y sus personajes de nivel 50 o superior, sin excluir razas que no tengan personajes de ese nivel.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN;
- aplicar el filtro de nivel en la condición ON;
- mostrar raza, personaje y nivel.

Pregunta:
¿Por qué el filtro de nivel se incorpora en ON para conservar las razas sin personajes que cumplan la condición?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 29 - RIGHT JOIN
Requerimiento:
La oficina de oficios necesita revisar todas las profesiones y los personajes que las practican, considerando solo personajes de nivel 30 o superior, sin excluir profesiones sin asignaciones.

Indicaciones:
- Relacionar Personaje_Profesion con Profesion mediante RIGHT JOIN;
- incorporar Personaje mediante INNER JOIN en la relación de asignación;
- filtrar el nivel en ON para conservar las profesiones.

Pregunta:
¿Qué diferencia existe entre aplicar el filtro de nivel en ON y aplicarlo en WHERE?
----------------------------------------------------------------------------
*/

/*----------------------------------------------------------------------------
ACTIVIDAD 30 - RIGHT JOIN
Requerimiento:
El consejo solicita un resumen de todas las facciones y la cantidad de personajes asociados a sus razas, incluyendo facciones sin personajes.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN y conservar todas las facciones mediante RIGHT JOIN;
- agrupar por facción;
- contar identificadores de personaje;
- ordenar por cantidad.

Pregunta:
¿Por qué una facción sin personajes aparece con un total de cero?
----------------------------------------------------------------------------
*/

/* ============================================================================
   SECCIÓN 2. SOLUCIONARIO PARA EL DOCENTE
   Las consultas siguientes resuelven las 30 actividades anteriores.
   ============================================================================ */

/* ---------------------------------------------------------------------------
   SOLUCIÓN 01 - INNER JOIN
   La dirección necesita identificar los personajes que tienen una raza asignada.
   --------------------------------------------------------------------------- */

SELECT p.id_personaje, p.nombre AS personaje, r.nombre AS raza
FROM personaje AS p
INNER JOIN raza AS r ON p.id_raza = r.id_raza
ORDER BY p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 02 - INNER JOIN
   El consejo necesita conocer la raza y la facción a la que pertenece cada personaje.
   --------------------------------------------------------------------------- */

SELECT p.nombre AS personaje, r.nombre AS raza, f.nombre AS faccion
FROM personaje AS p
INNER JOIN raza AS r ON p.id_raza = r.id_raza
INNER JOIN faccion AS f ON r.id_faccion = f.id_faccion
ORDER BY f.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 03 - INNER JOIN
   La Academia requiere un listado de personajes de nivel 40 o superior que tengan una raza registrada.
   --------------------------------------------------------------------------- */

SELECT p.nombre, p.clase, p.nivel, r.nombre AS raza
FROM personaje AS p
INNER JOIN raza AS r ON p.id_raza = r.id_raza
WHERE p.nivel >= 40
ORDER BY p.nivel DESC;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 04 - INNER JOIN
   El consejo desea revisar los personajes que pertenecen a las facciones Alianza o Horda.
   --------------------------------------------------------------------------- */

SELECT p.nombre AS personaje, r.nombre AS raza, f.nombre AS faccion
FROM personaje AS p
INNER JOIN raza AS r ON p.id_raza = r.id_raza
INNER JOIN faccion AS f ON r.id_faccion = f.id_faccion
WHERE f.nombre IN ('Alianza', 'Horda')
ORDER BY f.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 05 - INNER JOIN
   El registro de la Academia necesita presentar una ficha breve de cada personaje con su clase y nivel.
   --------------------------------------------------------------------------- */

SELECT CONCAT(p.nombre, ' - ', p.clase, ' nivel ', p.nivel) AS ficha_personaje,
       r.nombre AS raza, f.nombre AS faccion
FROM personaje AS p
INNER JOIN raza AS r ON p.id_raza = r.id_raza
INNER JOIN faccion AS f ON r.id_faccion = f.id_faccion
ORDER BY p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 06 - INNER JOIN
   La oficina de oficios necesita conocer las profesiones aprendidas por cada personaje y su nivel de habilidad.
   --------------------------------------------------------------------------- */

SELECT p.nombre AS personaje, pr.nombre AS profesion, pp.nivel_habilidad
FROM personaje AS p
INNER JOIN personaje_profesion AS pp ON p.id_personaje = pp.id_personaje
INNER JOIN profesion AS pr ON pp.id_profesion = pr.id_profesion
ORDER BY p.nombre, pr.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 07 - INNER JOIN
   El instructor necesita identificar personajes que practican profesiones de dificultad Avanzada y tienen habilidad igual o superior a 200.
   --------------------------------------------------------------------------- */

SELECT p.nombre AS personaje, pr.nombre AS profesion,
       pr.dificultad, pp.nivel_habilidad
FROM personaje AS p
INNER JOIN personaje_profesion AS pp ON p.id_personaje = pp.id_personaje
INNER JOIN profesion AS pr ON pp.id_profesion = pr.id_profesion
WHERE pr.dificultad = 'Avanzada'
  AND pp.nivel_habilidad >= 200
ORDER BY pp.nivel_habilidad DESC;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 08 - INNER JOIN
   La dirección quiere revisar personajes de una facción determinada que además hayan aprendido una profesión de categoría Artesanía.
   --------------------------------------------------------------------------- */

SELECT p.nombre AS personaje, f.nombre AS faccion,
       pr.nombre AS profesion, pr.categoria
FROM personaje AS p
INNER JOIN raza AS r ON p.id_raza = r.id_raza
INNER JOIN faccion AS f ON r.id_faccion = f.id_faccion
INNER JOIN personaje_profesion AS pp ON p.id_personaje = pp.id_personaje
INNER JOIN profesion AS pr ON pp.id_profesion = pr.id_profesion
WHERE f.nombre = 'Alianza'
  AND pr.categoria = 'Artesanía'
ORDER BY p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 09 - INNER JOIN
   La coordinación necesita conocer cuántos personajes de cada clase tienen una raza registrada.
   --------------------------------------------------------------------------- */

SELECT p.clase, COUNT(p.id_personaje) AS total_personajes
FROM personaje AS p
INNER JOIN raza AS r ON p.id_raza = r.id_raza
GROUP BY p.clase
HAVING COUNT(p.id_personaje) > 1
ORDER BY total_personajes DESC;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 10 - INNER JOIN
   El consejo solicita un resumen de la cantidad de personajes por facción y clase, considerando solo personajes de nivel 30 o superior.
   --------------------------------------------------------------------------- */

SELECT f.nombre AS faccion, p.clase,
       COUNT(p.id_personaje) AS total_personajes
FROM personaje AS p
INNER JOIN raza AS r ON p.id_raza = r.id_raza
INNER JOIN faccion AS f ON r.id_faccion = f.id_faccion
WHERE p.nivel >= 30
GROUP BY f.nombre, p.clase
ORDER BY f.nombre, total_personajes DESC;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 11 - LEFT JOIN
   La dirección necesita un listado de todos los personajes, incluso aquellos que todavía no tienen una raza asignada.
   --------------------------------------------------------------------------- */

SELECT p.id_personaje, p.nombre AS personaje, r.nombre AS raza
FROM personaje AS p
LEFT JOIN raza AS r ON p.id_raza = r.id_raza
ORDER BY p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 12 - LEFT JOIN
   El consejo solicita todos los personajes con su raza y facción cuando estas relaciones estén disponibles.
   --------------------------------------------------------------------------- */

SELECT p.nombre AS personaje, r.nombre AS raza, f.nombre AS faccion
FROM personaje AS p
LEFT JOIN raza AS r ON p.id_raza = r.id_raza
LEFT JOIN faccion AS f ON r.id_faccion = f.id_faccion
ORDER BY p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 13 - LEFT JOIN
   La administración necesita identificar personajes que aún no tienen una raza asignada.
   --------------------------------------------------------------------------- */

SELECT p.id_personaje, p.nombre
FROM personaje AS p
LEFT JOIN raza AS r ON p.id_raza = r.id_raza
WHERE r.id_raza IS NULL
ORDER BY p.id_personaje;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 14 - LEFT JOIN
   La administración del servidor Ragnaros necesita revisar todos sus personajes, incluso si alguno no tiene raza asignada.
   --------------------------------------------------------------------------- */

SELECT p.nombre, p.servidor, p.nivel, r.nombre AS raza
FROM personaje AS p
LEFT JOIN raza AS r ON p.id_raza = r.id_raza
WHERE p.servidor = 'Ragnaros'
ORDER BY p.nivel DESC;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 15 - LEFT JOIN
   La oficina de oficios necesita un listado de todos los personajes y las profesiones que han aprendido, incluyendo quienes no tienen ninguna.
   --------------------------------------------------------------------------- */

SELECT p.nombre AS personaje, pr.nombre AS profesion, pp.nivel_habilidad
FROM personaje AS p
LEFT JOIN personaje_profesion AS pp ON p.id_personaje = pp.id_personaje
LEFT JOIN profesion AS pr ON pp.id_profesion = pr.id_profesion
ORDER BY p.nombre, pr.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 16 - LEFT JOIN
   La dirección necesita identificar los personajes que todavía no han aprendido ninguna profesión.
   --------------------------------------------------------------------------- */

SELECT p.id_personaje, p.nombre
FROM personaje AS p
LEFT JOIN personaje_profesion AS pp ON p.id_personaje = pp.id_personaje
WHERE pp.id_personaje IS NULL
ORDER BY p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 17 - LEFT JOIN
   La coordinación necesita conocer cuántas profesiones tiene cada personaje, incluyendo a quienes tienen cero.
   --------------------------------------------------------------------------- */

SELECT p.id_personaje, p.nombre,
       COUNT(pp.id_profesion) AS total_profesiones
FROM personaje AS p
LEFT JOIN personaje_profesion AS pp ON p.id_personaje = pp.id_personaje
GROUP BY p.id_personaje, p.nombre
HAVING COUNT(pp.id_profesion) <= 1
ORDER BY total_profesiones, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 18 - LEFT JOIN
   La dirección de razas necesita conocer todas las razas y los personajes asociados, incluso cuando una raza no tenga personajes.
   --------------------------------------------------------------------------- */

SELECT r.id_raza, r.nombre AS raza,
       COUNT(p.id_personaje) AS total_personajes
FROM raza AS r
LEFT JOIN personaje AS p ON r.id_raza = p.id_raza
GROUP BY r.id_raza, r.nombre
ORDER BY total_personajes DESC, r.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 19 - LEFT JOIN
   El consejo necesita revisar todas las facciones, sus razas y los personajes asociados, incluyendo facciones sin razas.
   --------------------------------------------------------------------------- */

SELECT f.id_faccion, f.nombre AS faccion,
       COUNT(DISTINCT r.id_raza) AS total_razas,
       COUNT(DISTINCT p.id_personaje) AS total_personajes
FROM faccion AS f
LEFT JOIN raza AS r ON f.id_faccion = r.id_faccion
LEFT JOIN personaje AS p ON r.id_raza = p.id_raza
GROUP BY f.id_faccion, f.nombre
ORDER BY total_personajes DESC, f.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 20 - LEFT JOIN
   La dirección necesita un listado de todas las razas de la facción Alianza y sus personajes de nivel 40 o superior, sin excluir razas que no tengan personajes de ese nivel.
   --------------------------------------------------------------------------- */

SELECT f.nombre AS faccion, r.nombre AS raza,
       p.nombre AS personaje, p.nivel
FROM faccion AS f
INNER JOIN raza AS r ON f.id_faccion = r.id_faccion
LEFT JOIN personaje AS p
    ON r.id_raza = p.id_raza AND p.nivel >= 40
WHERE f.nombre = 'Alianza'
ORDER BY r.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 21 - RIGHT JOIN
   El consejo de razas necesita un listado de todas las razas y los personajes asociados, incluso cuando una raza no tenga personajes.
   --------------------------------------------------------------------------- */

SELECT r.id_raza, r.nombre AS raza, p.nombre AS personaje
FROM personaje AS p
RIGHT JOIN raza AS r ON p.id_raza = r.id_raza
ORDER BY r.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 22 - RIGHT JOIN
   La dirección solicita todas las razas, su facción y los personajes asociados, sin excluir razas que no tengan personajes.
   --------------------------------------------------------------------------- */

SELECT r.nombre AS raza, f.nombre AS faccion, p.nombre AS personaje
FROM personaje AS p
RIGHT JOIN raza AS r ON p.id_raza = r.id_raza
INNER JOIN faccion AS f ON r.id_faccion = f.id_faccion
ORDER BY f.nombre, r.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 23 - RIGHT JOIN
   La coordinación necesita identificar las razas que todavía no tienen personajes registrados.
   --------------------------------------------------------------------------- */

SELECT r.id_raza, r.nombre AS raza
FROM personaje AS p
RIGHT JOIN raza AS r ON p.id_raza = r.id_raza
WHERE p.id_personaje IS NULL
ORDER BY r.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 24 - RIGHT JOIN
   La oficina de oficios necesita un catálogo de todas las profesiones, incluso aquellas que no han sido asignadas a ningún personaje.
   --------------------------------------------------------------------------- */

SELECT pr.id_profesion, pr.nombre AS profesion,
       p.nombre AS personaje, pp.nivel_habilidad
FROM personaje AS p
LEFT JOIN personaje_profesion AS pp ON p.id_personaje = pp.id_personaje
RIGHT JOIN profesion AS pr ON pp.id_profesion = pr.id_profesion
ORDER BY pr.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 25 - RIGHT JOIN
   La dirección necesita conocer las profesiones que tienen al menos una asignación y conservar también las que no tienen personajes.
   --------------------------------------------------------------------------- */

SELECT pr.id_profesion, pr.nombre AS profesion,
       COUNT(pp.id_personaje) AS total_asignaciones
FROM personaje_profesion AS pp
RIGHT JOIN profesion AS pr ON pp.id_profesion = pr.id_profesion
GROUP BY pr.id_profesion, pr.nombre
ORDER BY total_asignaciones DESC, pr.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 26 - RIGHT JOIN
   El consejo necesita conocer todas las facciones y la cantidad de razas pertenecientes a cada una, incluso si una facción no tiene razas.
   --------------------------------------------------------------------------- */

SELECT f.id_faccion, f.nombre AS faccion,
       COUNT(r.id_raza) AS total_razas
FROM raza AS r
RIGHT JOIN faccion AS f ON r.id_faccion = f.id_faccion
GROUP BY f.id_faccion, f.nombre
ORDER BY total_razas DESC, f.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 27 - RIGHT JOIN
   La dirección solicita todas las facciones, sus razas y los personajes asociados, sin excluir facciones aunque no tengan registros relacionados.
   --------------------------------------------------------------------------- */

SELECT f.nombre AS faccion, r.nombre AS raza, p.nombre AS personaje
FROM personaje AS p
RIGHT JOIN raza AS r ON p.id_raza = r.id_raza
RIGHT JOIN faccion AS f ON r.id_faccion = f.id_faccion
ORDER BY f.nombre, r.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 28 - RIGHT JOIN
   La coordinación necesita revisar todas las razas y sus personajes de nivel 50 o superior, sin excluir razas que no tengan personajes de ese nivel.
   --------------------------------------------------------------------------- */

SELECT r.nombre AS raza, p.nombre AS personaje, p.nivel
FROM personaje AS p
RIGHT JOIN raza AS r
    ON p.id_raza = r.id_raza AND p.nivel >= 50
ORDER BY r.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 29 - RIGHT JOIN
   La oficina de oficios necesita revisar todas las profesiones y los personajes que las practican, considerando solo personajes de nivel 30 o superior, sin excluir profesiones sin asignaciones.
   --------------------------------------------------------------------------- */

SELECT pr.nombre AS profesion, p.nombre AS personaje, p.nivel
FROM personaje AS p
INNER JOIN personaje_profesion AS pp ON p.id_personaje = pp.id_personaje
RIGHT JOIN profesion AS pr ON pp.id_profesion = pr.id_profesion
    AND p.nivel >= 30
ORDER BY pr.nombre, p.nombre;

/* ---------------------------------------------------------------------------
   SOLUCIÓN 30 - RIGHT JOIN
   El consejo solicita un resumen de todas las facciones y la cantidad de personajes asociados a sus razas, incluyendo facciones sin personajes.
   --------------------------------------------------------------------------- */

SELECT f.id_faccion, f.nombre AS faccion,
       COUNT(p.id_personaje) AS total_personajes
FROM personaje AS p
RIGHT JOIN raza AS r ON p.id_raza = r.id_raza
RIGHT JOIN faccion AS f ON r.id_faccion = f.id_faccion
GROUP BY f.id_faccion, f.nombre
ORDER BY total_personajes DESC, f.nombre;
