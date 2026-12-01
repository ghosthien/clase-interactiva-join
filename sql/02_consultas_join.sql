-- LA FORJA DEL JOIN | 30 CONSULTAS DE PRÁCTICA Y REFERENCIA
-- MySQL 8.0.16+ | 10 INNER + 10 LEFT + 10 RIGHT JOIN.
-- Progresión: coincidencias -> múltiples tablas -> filtros ->
-- CONCAT/GROUP_CONCAT -> GROUP BY/HAVING/ORDER BY.
USE academia_azeroth;

-- ============================================================
-- A. INNER JOIN — 10 consultas
-- ============================================================
/*
----------------------------------------------------------------------------
ACTIVIDAD 01 - INNER JOIN
Requerimiento:
La dirección de la Academia necesita identificar los personajes que tienen una
raza asignada. El listado debe mostrar el identificador del personaje, su
nombre y el nombre de su raza.

Indicaciones:
- Relacionar las tablas Personaje y Raza.
- Mostrar el identificador y nombre del personaje junto con el nombre de la raza.
- Ordenar el resultado por nombre del personaje.

Pregunta:
¿Qué condición permite relacionar ambas tablas y por qué INNER JOIN excluye a
los personajes que no tienen raza?
----------------------------------------------------------------------------
*/
SELECT p.id_personaje,p.nombre AS personaje,r.nombre AS raza
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
ORDER BY p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 02 - INNER JOIN
Requerimiento:
El consejo de la Academia necesita un informe de personajes que indique
también a qué facción pertenece cada uno, según su raza.

Indicaciones:
- Utilizar las tablas Personaje, Raza y Faccion.
- Mostrar el nombre del personaje, la raza y la facción.
- Relacionar cada tabla mediante sus claves correspondientes.
- Ordenar por facción y nombre del personaje.

Pregunta:
¿Cuántas condiciones de unión se necesitan para relacionar las tres tablas?
----------------------------------------------------------------------------
*/
SELECT p.nombre AS personaje,r.nombre AS raza,f.nombre AS faccion
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion
ORDER BY f.nombre,p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 03 - INNER JOIN
Requerimiento:
La dirección quiere reconocer a los aventureros de nivel avanzado. Se requiere
un listado de personajes de nivel 40 o superior que tengan una raza
registrada.

Indicaciones:
- Relacionar Personaje con Raza.
- Mostrar nombre, clase, nivel y raza.
- Considerar solamente personajes cuyo nivel sea igual o superior a 40.
- Ordenar desde el nivel más alto al más bajo.

Pregunta:
¿En qué cláusula se aplica la condición del nivel y qué registros quedan fuera
del resultado?
----------------------------------------------------------------------------
*/
SELECT p.nombre,p.clase,p.nivel,r.nombre AS raza
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
WHERE p.nivel>=40 ORDER BY p.nivel DESC,p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 04 - INNER JOIN
Requerimiento:
El consejo desea comparar los personajes pertenecientes a las facciones
Alianza y Horda.

Indicaciones:
- Relacionar Personaje, Raza y Faccion.
- Mostrar nombre del personaje, nivel, raza y facción.
- Filtrar las facciones Alianza y Horda.
- Ordenar por facción y nivel descendente.

Pregunta:
¿Por qué el filtro de facción se aplica sobre Faccion y no directamente sobre
Personaje?
----------------------------------------------------------------------------
*/
SELECT p.nombre AS personaje,p.nivel,r.nombre AS raza,f.nombre AS faccion
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion
WHERE f.nombre IN ('Alianza','Horda') ORDER BY f.nombre,p.nivel DESC;

/*
----------------------------------------------------------------------------
ACTIVIDAD 05 - INNER JOIN
Requerimiento:
El registro de la Academia necesita una ficha descriptiva por personaje,
combinando su nombre, clase y nivel en un solo campo.

Indicaciones:
- Relacionar Personaje, Raza y Faccion.
- Utilizar CONCAT() para construir el campo ficha_personaje.
- Mostrar además la raza y la facción.
- Ordenar alfabéticamente por personaje.

Pregunta:
¿Qué ventaja ofrece CONCAT() para presentar información proveniente de varias
columnas?
----------------------------------------------------------------------------
*/
SELECT CONCAT(p.nombre,' - ',p.clase,' nivel ',p.nivel) AS ficha_personaje,
r.nombre AS raza,f.nombre AS faccion
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion ORDER BY p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 06 - INNER JOIN
Requerimiento:
La oficina de oficios necesita conocer qué profesiones ha aprendido cada
personaje y el nivel de habilidad alcanzado.

Indicaciones:
- Utilizar Personaje, Personaje_Profesion y Profesion.
- Mostrar nombre del personaje, profesión y nivel de habilidad.
- Relacionar las tres tablas mediante sus claves primarias y foráneas.
- Ordenar por personaje y nivel de habilidad descendente.

Pregunta:
¿Qué función cumple Personaje_Profesion para relacionar personajes con
profesiones?
----------------------------------------------------------------------------
*/
SELECT p.nombre AS personaje,pr.nombre AS profesion,pp.nivel_habilidad
FROM personaje p INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
INNER JOIN profesion pr ON pr.id_profesion=pp.id_profesion
ORDER BY p.nombre,pp.nivel_habilidad DESC;

/*
----------------------------------------------------------------------------
ACTIVIDAD 07 - INNER JOIN
Requerimiento:
El instructor de oficios necesita identificar a los personajes que poseen
profesiones de dificultad avanzada y una habilidad igual o superior a 200.

Indicaciones:
- Relacionar Personaje, Personaje_Profesion y Profesion.
- Mostrar personaje, profesión, categoría y nivel de habilidad.
- Filtrar por dificultad Avanzada y nivel de habilidad igual o superior a 200.
- Ordenar por nivel de habilidad descendente.

Pregunta:
¿Por qué las condiciones de dificultad y habilidad se aplican sobre columnas
de tablas distintas?
----------------------------------------------------------------------------
*/
SELECT p.nombre AS personaje,pr.nombre AS profesion,pr.categoria,pp.nivel_habilidad
FROM personaje p INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
INNER JOIN profesion pr ON pr.id_profesion=pp.id_profesion
WHERE pr.dificultad='Avanzada' AND pp.nivel_habilidad>=200
ORDER BY pp.nivel_habilidad DESC;

/*
----------------------------------------------------------------------------
ACTIVIDAD 08 - INNER JOIN
Requerimiento:
La dirección de oficios necesita un resumen de cuántos personajes distintos
practican cada profesión y cuál es el nivel promedio de habilidad registrado.

Indicaciones:
- Relacionar Profesion, Personaje_Profesion y Personaje.
- Agrupar los resultados por profesión.
- Contar personajes distintos y calcular el promedio de nivel de habilidad.
- Ordenar desde la profesión con más personajes.

Pregunta:
¿Por qué se utiliza COUNT(DISTINCT ...) y qué información aporta GROUP BY?
----------------------------------------------------------------------------
*/
SELECT pr.nombre AS profesion,COUNT(DISTINCT pp.id_personaje) AS total_personajes,
ROUND(AVG(pp.nivel_habilidad),1) AS habilidad_promedio
FROM profesion pr INNER JOIN personaje_profesion pp ON pp.id_profesion=pr.id_profesion
INNER JOIN personaje p ON p.id_personaje=pp.id_personaje
GROUP BY pr.id_profesion,pr.nombre ORDER BY total_personajes DESC,pr.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 09 - INNER JOIN
Requerimiento:
El consejo quiere conocer la cantidad de personajes y su nivel promedio,
organizados por facción y clase.

Indicaciones:
- Relacionar Personaje, Raza y Faccion.
- Agrupar por facción y clase.
- Calcular la cantidad de personajes y el nivel promedio.
- Ordenar por facción y cantidad de personajes.

Pregunta:
¿Qué diferencia existe entre WHERE y HAVING cuando se trabaja con resultados
agrupados?
----------------------------------------------------------------------------
*/
SELECT f.nombre AS faccion,p.clase,COUNT(*) AS total_personajes,
ROUND(AVG(p.nivel),1) AS nivel_promedio
FROM personaje p INNER JOIN raza r ON r.id_raza=p.id_raza
INNER JOIN faccion f ON f.id_faccion=r.id_faccion
GROUP BY f.id_faccion,f.nombre,p.clase
HAVING COUNT(*)>=1 ORDER BY f.nombre,total_personajes DESC;

/*
----------------------------------------------------------------------------
ACTIVIDAD 10 - INNER JOIN
Requerimiento:
La dirección solicita un informe consolidado de personajes que muestre su
raza, facción y las profesiones que tienen registradas.

Indicaciones:
- Relacionar Personaje, Raza, Faccion, Personaje_Profesion y Profesion.
- Construir una etiqueta del personaje con CONCAT().
- Agrupar las profesiones en un solo campo mediante GROUP_CONCAT().
- Mostrar solamente personajes que tengan relaciones correspondientes en todas las tablas.

Pregunta:
¿Por qué este informe puede omitir personajes que no tienen profesión
registrada?
----------------------------------------------------------------------------
*/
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
/*
----------------------------------------------------------------------------
ACTIVIDAD 11 - LEFT JOIN
Requerimiento:
La dirección necesita un listado completo de personajes, incluso aquellos que
todavía no tienen una raza asignada.

Indicaciones:
- Utilizar Personaje como tabla principal.
- Relacionar Personaje con Raza mediante LEFT JOIN.
- Mostrar identificador y nombre del personaje, además del nombre de la raza cuando exista.
- Ordenar por nombre.

Pregunta:
¿Por qué LEFT JOIN permite conservar personajes que no tienen una raza
relacionada?
----------------------------------------------------------------------------
*/
SELECT p.id_personaje,p.nombre AS personaje,r.nombre AS raza
FROM personaje p LEFT JOIN raza r ON r.id_raza=p.id_raza ORDER BY p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 12 - LEFT JOIN
Requerimiento:
El consejo solicita un listado de todos los personajes con su raza y facción,
cuando estas relaciones estén disponibles.

Indicaciones:
- Utilizar Personaje como tabla principal.
- Relacionar con Raza y luego con Faccion mediante LEFT JOIN.
- Mostrar nombre del personaje, raza y facción.
- Conservar los personajes aunque alguna relación no exista.

Pregunta:
¿Qué ocurre con las columnas de Raza y Faccion cuando un personaje no tiene
una raza asignada?
----------------------------------------------------------------------------
*/
SELECT p.nombre AS personaje,r.nombre AS raza,f.nombre AS faccion
FROM personaje p LEFT JOIN raza r ON r.id_raza=p.id_raza
LEFT JOIN faccion f ON f.id_faccion=r.id_faccion ORDER BY p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 13 - LEFT JOIN
Requerimiento:
La administración necesita identificar a los personajes que aún no tienen una
raza asignada.

Indicaciones:
- Partir desde Personaje.
- Relacionar con Raza mediante LEFT JOIN.
- Mostrar identificador y nombre del personaje.
- Filtrar los registros donde no exista una raza relacionada.

Pregunta:
¿Por qué se comprueba una columna de Raza con IS NULL para encontrar
personajes sin raza?
----------------------------------------------------------------------------
*/
SELECT p.id_personaje,p.nombre FROM personaje p
LEFT JOIN raza r ON r.id_raza=p.id_raza WHERE r.id_raza IS NULL ORDER BY p.id_personaje;

/*
----------------------------------------------------------------------------
ACTIVIDAD 14 - LEFT JOIN
Requerimiento:
La administración del servidor Ragnaros necesita revisar todos sus personajes,
incluso si alguno no tiene raza asignada.

Indicaciones:
- Utilizar Personaje como tabla principal.
- Relacionar con Raza mediante LEFT JOIN.
- Filtrar por servidor Ragnaros.
- Mostrar nombre, servidor, nivel y raza, cuando exista.

Pregunta:
¿Por qué el filtro por servidor no elimina los personajes que no tienen raza?
----------------------------------------------------------------------------
*/
SELECT p.nombre,p.servidor,p.nivel,r.nombre AS raza
FROM personaje p LEFT JOIN raza r ON r.id_raza=p.id_raza
WHERE p.servidor='Ragnaros' ORDER BY p.nivel DESC;

/*
----------------------------------------------------------------------------
ACTIVIDAD 15 - LEFT JOIN
Requerimiento:
La oficina de oficios necesita un listado de todos los personajes y las
profesiones que han aprendido, incluyendo quienes todavía no tienen ninguna.

Indicaciones:
- Utilizar Personaje como tabla principal.
- Relacionar con Personaje_Profesion y Profesion mediante LEFT JOIN.
- Mostrar personaje, profesión y nivel de habilidad.
- Ordenar por personaje y profesión.

Pregunta:
¿Qué diferencia habría si se utilizara INNER JOIN en lugar de LEFT JOIN?
----------------------------------------------------------------------------
*/
SELECT p.nombre AS personaje,pr.nombre AS profesion,pp.nivel_habilidad
FROM personaje p LEFT JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
LEFT JOIN profesion pr ON pr.id_profesion=pp.id_profesion ORDER BY p.nombre,pr.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 16 - LEFT JOIN
Requerimiento:
La dirección quiere obtener una lista de personajes que todavía no han
aprendido ninguna profesión.

Indicaciones:
- Utilizar Personaje como tabla principal.
- Relacionar con Personaje_Profesion mediante LEFT JOIN.
- Mostrar identificador y nombre del personaje.
- Identificar los registros sin coincidencia en la tabla intermedia.

Pregunta:
¿Qué columna permite comprobar que no existe una profesión asociada al
personaje?
----------------------------------------------------------------------------
*/
SELECT p.id_personaje,p.nombre FROM personaje p
LEFT JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
WHERE pp.id_personaje IS NULL ORDER BY p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 17 - LEFT JOIN
Requerimiento:
La coordinación de personajes necesita conocer cuántas profesiones tiene cada
personaje, incluyendo aquellos que tienen cero.

Indicaciones:
- Utilizar Personaje como tabla principal.
- Relacionar con Personaje_Profesion mediante LEFT JOIN.
- Agrupar por identificador y nombre del personaje.
- Contar las profesiones asociadas y ordenar de mayor a menor.

Pregunta:
¿Por qué se debe contar una columna de la tabla relacionada y no utilizar
COUNT(*) para obtener correctamente los ceros?
----------------------------------------------------------------------------
*/
SELECT p.id_personaje,p.nombre,COUNT(pp.id_profesion) AS total_profesiones
FROM personaje p LEFT JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
GROUP BY p.id_personaje,p.nombre ORDER BY total_profesiones DESC,p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 18 - LEFT JOIN
Requerimiento:
La dirección de razas necesita un resumen de personajes por raza, incluyendo
las razas que todavía no tienen personajes.

Indicaciones:
- Utilizar Raza como tabla principal.
- Relacionar con Personaje mediante LEFT JOIN.
- Agrupar por raza.
- Calcular cantidad de personajes y nivel promedio.

Pregunta:
¿Por qué en este caso Raza debe ser la tabla ubicada a la izquierda del JOIN?
----------------------------------------------------------------------------
*/
SELECT r.nombre AS raza,COUNT(p.id_personaje) AS total_personajes,
ROUND(AVG(p.nivel),1) AS nivel_promedio
FROM raza r LEFT JOIN personaje p ON p.id_raza=r.id_raza
GROUP BY r.id_raza,r.nombre ORDER BY total_personajes DESC,r.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 19 - LEFT JOIN
Requerimiento:
El consejo necesita conocer cuántas razas y personajes están asociados a cada
facción, sin excluir facciones que todavía no tengan razas registradas.

Indicaciones:
- Utilizar Faccion como tabla principal.
- Relacionar Faccion con Raza y luego con Personaje mediante LEFT JOIN.
- Contar identificadores distintos de razas y personajes.
- Agrupar por facción y ordenar por cantidad de personajes.

Pregunta:
¿Por qué se utiliza COUNT(DISTINCT ...) para contar razas y personajes en este
informe?
----------------------------------------------------------------------------
*/
SELECT f.nombre AS faccion,COUNT(DISTINCT r.id_raza) AS total_razas,
COUNT(DISTINCT p.id_personaje) AS total_personajes
FROM faccion f LEFT JOIN raza r ON r.id_faccion=f.id_faccion
LEFT JOIN personaje p ON p.id_raza=r.id_raza
GROUP BY f.id_faccion,f.nombre ORDER BY total_personajes DESC,f.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 20 - LEFT JOIN
Requerimiento:
La dirección solicita un informe general de todos los personajes, mostrando su
clase, nivel, raza, facción y profesiones, aunque falten algunas relaciones.

Indicaciones:
- Utilizar Personaje como tabla principal.
- Relacionar Raza, Faccion, Personaje_Profesion y Profesion mediante LEFT JOIN.
- Utilizar COALESCE() para mostrar textos alternativos cuando existan valores NULL.
- Agrupar las profesiones con GROUP_CONCAT().

Pregunta:
¿Qué ventaja ofrece COALESCE() al presentar los resultados de una consulta con
LEFT JOIN?
----------------------------------------------------------------------------
*/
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
/*
----------------------------------------------------------------------------
ACTIVIDAD 21 - RIGHT JOIN
Requerimiento:
El consejo de razas necesita un listado de todas las razas y los personajes
asociados a cada una, incluso cuando una raza todavía no tenga personajes.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN.
- Mostrar identificador y nombre de la raza junto con el nombre del personaje.
- Ordenar por raza y personaje.

Pregunta:
¿Qué tabla se conserva al utilizar RIGHT JOIN en esta consulta?
----------------------------------------------------------------------------
*/
SELECT r.id_raza,r.nombre AS raza,p.nombre AS personaje
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza ORDER BY r.nombre,p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 22 - RIGHT JOIN
Requerimiento:
La dirección solicita un informe de todas las razas, su facción y los
personajes asociados, sin excluir razas que no tengan personajes.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN.
- Incorporar Faccion para mostrar el nombre de la facción.
- Mostrar raza, facción y personaje.
- Ordenar por facción y raza.

Pregunta:
¿Por qué RIGHT JOIN permite conservar las razas aunque no exista un personaje
relacionado?
----------------------------------------------------------------------------
*/
SELECT r.nombre AS raza,f.nombre AS faccion,p.nombre AS personaje
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza
LEFT JOIN faccion f ON f.id_faccion=r.id_faccion ORDER BY f.nombre,r.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 23 - RIGHT JOIN
Requerimiento:
La coordinación necesita identificar las razas que todavía no tienen
personajes registrados.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN.
- Mostrar identificador y nombre de la raza.
- Filtrar las filas donde el identificador del personaje sea NULL.

Pregunta:
¿Qué representa el valor NULL en la columna del personaje en este resultado?
----------------------------------------------------------------------------
*/
SELECT r.id_raza,r.nombre AS raza FROM personaje p
RIGHT JOIN raza r ON r.id_raza=p.id_raza WHERE p.id_personaje IS NULL ORDER BY r.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 24 - RIGHT JOIN
Requerimiento:
La oficina de oficios necesita un catálogo de todas las profesiones, incluso
aquellas que todavía no han sido asignadas a ningún personaje.

Indicaciones:
- Relacionar Personaje, Personaje_Profesion y Profesion.
- Utilizar RIGHT JOIN para conservar todas las profesiones.
- Mostrar identificador y nombre de la profesión, personaje y nivel de habilidad cuando exista.

Pregunta:
¿Por qué la tabla Profesion debe quedar al lado derecho del RIGHT JOIN para
conservar todos sus registros?
----------------------------------------------------------------------------
*/
SELECT pr.id_profesion,pr.nombre AS profesion,p.nombre AS personaje,pp.nivel_habilidad
FROM personaje p INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
RIGHT JOIN profesion pr ON pr.id_profesion=pp.id_profesion ORDER BY pr.nombre,p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 25 - RIGHT JOIN
Requerimiento:
La dirección necesita conocer cuántos personajes tienen asignada cada
profesión, incluyendo profesiones que no registran asignaciones.

Indicaciones:
- Relacionar Personaje_Profesion con Profesion mediante RIGHT JOIN.
- Agrupar por identificador y nombre de la profesión.
- Contar las asignaciones de personajes por profesión.
- Ordenar desde la profesión con más asignaciones.

Pregunta:
¿Por qué COUNT(pp.id_personaje) permite que las profesiones sin asignaciones
tengan un total igual a cero?
----------------------------------------------------------------------------
*/
SELECT pr.id_profesion,pr.nombre AS profesion,COUNT(pp.id_personaje) AS total_asignaciones
FROM personaje_profesion pp RIGHT JOIN profesion pr ON pr.id_profesion=pp.id_profesion
GROUP BY pr.id_profesion,pr.nombre ORDER BY total_asignaciones DESC,pr.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 26 - RIGHT JOIN
Requerimiento:
El consejo necesita un resumen de todas las facciones y la cantidad de razas
que pertenecen a cada una, incluso cuando una facción no tenga razas
asociadas.

Indicaciones:
- Relacionar Raza con Faccion mediante RIGHT JOIN.
- Agrupar por facción.
- Contar los identificadores de raza.
- Ordenar por cantidad de razas descendente.

Pregunta:
¿Qué tabla se conserva en esta consulta y cómo se refleja en los resultados?
----------------------------------------------------------------------------
*/
SELECT f.id_faccion,f.nombre AS faccion,COUNT(r.id_raza) AS total_razas
FROM raza r RIGHT JOIN faccion f ON f.id_faccion=r.id_faccion
GROUP BY f.id_faccion,f.nombre ORDER BY total_razas DESC,f.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 27 - RIGHT JOIN
Requerimiento:
La dirección solicita un informe completo de todas las facciones, sus razas y
los personajes asociados, sin excluir facciones aunque no tengan razas o
personajes.

Indicaciones:
- Relacionar Personaje con Raza y luego conservar todas las facciones mediante RIGHT JOIN.
- Mostrar facción, raza y personaje.
- Ordenar por facción, raza y personaje.

Pregunta:
¿Qué sucede con los campos de raza y personaje cuando una facción no tiene
registros relacionados?
----------------------------------------------------------------------------
*/
SELECT f.nombre AS faccion,r.nombre AS raza,p.nombre AS personaje
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza
RIGHT JOIN faccion f ON f.id_faccion=r.id_faccion ORDER BY f.nombre,r.nombre,p.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 28 - RIGHT JOIN
Requerimiento:
La coordinación necesita un resumen de todas las razas y la cantidad de
personajes asociados, incluyendo razas sin personajes.

Indicaciones:
- Relacionar Personaje con Raza mediante RIGHT JOIN.
- Agrupar por identificador y nombre de raza.
- Calcular cantidad de personajes y nivel promedio.
- Utilizar COALESCE() para mostrar cero cuando no exista promedio.

Pregunta:
¿Por qué COUNT() devuelve cero mientras AVG() puede devolver NULL para una
raza sin personajes?
----------------------------------------------------------------------------
*/
SELECT r.nombre AS raza,COUNT(p.id_personaje) AS total_personajes,
COALESCE(ROUND(AVG(p.nivel),1),0) AS nivel_promedio
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza
GROUP BY r.id_raza,r.nombre ORDER BY total_personajes DESC,r.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 29 - RIGHT JOIN
Requerimiento:
La oficina de oficios necesita revisar todas las profesiones y conocer los
nombres de los personajes que las practican. Si una profesión no tiene
asignaciones, debe indicarse expresamente.

Indicaciones:
- Relacionar Personaje y Personaje_Profesion con Profesion.
- Conservar todas las profesiones mediante RIGHT JOIN.
- Agrupar por profesión y concatenar los nombres de personajes con GROUP_CONCAT().
- Utilizar COALESCE() para mostrar un texto cuando no existan personajes.

Pregunta:
¿Qué función cumplen GROUP_CONCAT() y COALESCE() en la presentación de este
informe?
----------------------------------------------------------------------------
*/
SELECT pr.nombre AS profesion,
COALESCE(GROUP_CONCAT(p.nombre ORDER BY p.nombre SEPARATOR ', '),'Sin personajes asignados') AS personajes
FROM personaje p INNER JOIN personaje_profesion pp ON pp.id_personaje=p.id_personaje
RIGHT JOIN profesion pr ON pr.id_profesion=pp.id_profesion
GROUP BY pr.id_profesion,pr.nombre ORDER BY pr.nombre;

/*
----------------------------------------------------------------------------
ACTIVIDAD 30 - RIGHT JOIN
Requerimiento:
El consejo solicita un informe de cobertura por facción y raza, mostrando la
cantidad de personajes, la suma de sus niveles y el nivel promedio, sin
excluir facciones ni razas sin personajes.

Indicaciones:
- Relacionar Personaje, Raza y Faccion mediante RIGHT JOIN.
- Agrupar por facción y raza.
- Calcular COUNT(), SUM() y AVG() sobre el nivel de los personajes.
- Utilizar COALESCE() para reemplazar resultados NULL por cero.
- Ordenar por facción y cantidad de personajes.

Pregunta:
¿Por qué se deben incluir las columnas de facción y raza en GROUP BY para
obtener el resumen solicitado?
----------------------------------------------------------------------------
*/
SELECT f.nombre AS faccion,r.nombre AS raza,COUNT(p.id_personaje) AS total_personajes,
COALESCE(SUM(p.nivel),0) AS suma_niveles,COALESCE(ROUND(AVG(p.nivel),1),0) AS nivel_promedio
FROM personaje p RIGHT JOIN raza r ON r.id_raza=p.id_raza
RIGHT JOIN faccion f ON f.id_faccion=r.id_faccion
GROUP BY f.id_faccion,f.nombre,r.id_raza,r.nombre
ORDER BY f.nombre,total_personajes DESC,r.nombre;
