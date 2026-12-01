-- LA FORJA DEL JOIN | Consultas de referencia
USE academia_azeroth;
-- INNER JOIN: solo razas con personajes relacionados.
SELECT r.nombre AS raza,p.nombre AS personaje,p.nivel
FROM raza AS r INNER JOIN personaje AS p ON p.id_raza=r.id_raza
ORDER BY r.nombre,p.nombre;
-- LEFT JOIN: conserva todas las razas, incluso Goblin y Pandaren.
SELECT r.nombre AS raza,p.nombre AS personaje,p.nivel
FROM raza AS r LEFT JOIN personaje AS p ON p.id_raza=r.id_raza
ORDER BY r.nombre,p.nombre;
-- RIGHT JOIN: conserva todas las razas (equivalente al LEFT JOIN anterior).
SELECT r.nombre AS raza,p.nombre AS personaje,p.nivel
FROM personaje AS p RIGHT JOIN raza AS r ON p.id_raza=r.id_raza
ORDER BY r.nombre,p.nombre;
-- Personajes sin raza asignada.
SELECT p.nombre AS personaje,p.nivel,r.nombre AS raza
FROM personaje AS p LEFT JOIN raza AS r ON p.id_raza=r.id_raza
WHERE r.id_raza IS NULL;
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