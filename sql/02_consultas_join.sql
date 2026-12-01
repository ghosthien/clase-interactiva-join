-- LA FORJA DEL JOIN | Consultas de referencia
USE academia_azeroth;

-- INNER JOIN: solo personajes con raza y facción relacionadas.
SELECT p.nombre AS personaje,p.clase,p.nivel,
       r.nombre AS raza,f.nombre AS faccion,f.capital
FROM personaje AS p
INNER JOIN raza AS r ON r.id_raza=p.id_raza
INNER JOIN faccion AS f ON f.id_faccion=r.id_faccion
ORDER BY p.nombre;

-- LEFT JOIN: conserva todos los personajes, incluido Rukha en borrador.
SELECT p.nombre AS personaje,p.clase,p.nivel,
       r.nombre AS raza,f.nombre AS faccion,f.capital
FROM personaje AS p
LEFT JOIN raza AS r ON r.id_raza=p.id_raza
LEFT JOIN faccion AS f ON f.id_faccion=r.id_faccion
ORDER BY p.nombre;

-- RIGHT JOIN: conserva todas las razas, aunque no tengan personajes.
SELECT p.nombre AS personaje,p.clase,p.nivel,
       r.nombre AS raza,f.nombre AS faccion,f.capital
FROM personaje AS p
RIGHT JOIN raza AS r ON r.id_raza=p.id_raza
LEFT JOIN faccion AS f ON f.id_faccion=r.id_faccion
ORDER BY r.nombre,p.nombre;

-- Relación N:N: personaje-profesion mediante tabla puente.
SELECT p.nombre AS personaje,pr.nombre AS profesion,pp.nivel_habilidad
FROM personaje AS p
INNER JOIN personaje_profesion AS pp ON pp.id_personaje=p.id_personaje
INNER JOIN profesion AS pr ON pr.id_profesion=pp.id_profesion
ORDER BY p.nombre,pr.nombre;

-- Todos los personajes, aunque no tengan profesión asociada.
SELECT p.nombre AS personaje,pr.nombre AS profesion,pp.nivel_habilidad
FROM personaje AS p
LEFT JOIN personaje_profesion AS pp ON pp.id_personaje=p.id_personaje
LEFT JOIN profesion AS pr ON pr.id_profesion=pp.id_profesion
ORDER BY p.nombre,pr.nombre;

-- Personajes sin profesión.
SELECT p.nombre AS personaje
FROM personaje AS p
LEFT JOIN personaje_profesion AS pp ON pp.id_personaje=p.id_personaje
WHERE pp.id_personaje IS NULL;