# La Forja del JOIN — Laboratorio SQL

Proyecto didáctico interactivo para trabajar **INNER JOIN, LEFT JOIN y RIGHT JOIN** con MySQL, usando el escenario de fantasía Academia de Azeroth.

## Ejecutar la clase
1. Clona o descarga este repositorio.
2. Abre la carpeta en Visual Studio Code.
3. Instala la extensión **Live Server** y abre `index.html`.
4. Ejecuta `sql/01_academia_azeroth.sql` en MySQL Workbench para crear la base de datos y cargar los registros.
5. Usa `sql/02_consultas_join.sql` para revisar los 30 ejemplos de consultas.
6. Durante la misión colaborativa, trabaja en MySQL Workbench con la base `academia_azeroth` entregada por el docente.

**Requisito:** MySQL 8.0.16 o superior. El script configura `utf8mb4` y `utf8mb4_general_ci`, utiliza InnoDB, claves primarias, claves foráneas e índices. La ejecución del script elimina y vuelve a crear las tablas del esquema.

## Estructura
- `index.html`: punto de entrada.
- `css/styles.css`: estilos responsive.
- `js/models/JoinModel.js`: datos locales del simulador.
- `js/views/JoinView.js`: vistas de aprendizaje.
- `js/controllers/JoinController.js`: navegación e interacciones.
- `sql/01_academia_azeroth.sql`: esquema y 100 registros por tabla.
- `sql/02_consultas_join.sql`: 30 consultas progresivas (10 INNER, 10 LEFT y 10 RIGHT).

## Base de datos
Contiene cinco tablas: `faccion`, `raza`, `personaje`, `profesion` y `personaje_profesion`. Cada tabla contiene 100 registros. Se incluyen deliberadamente personajes sin raza, razas sin personajes y personajes sin profesión para practicar los JOIN externos.

## Recorrido de aprendizaje
- Activación de conocimientos previos.
- Explicación y simulación de INNER, LEFT y RIGHT JOIN.
- Misión colaborativa y ejercicios SQL.
- Puesta en común docente.
- Cierre metacognitivo.
- Guía del facilitador.

## GitHub Pages
El sitio es estático y puede publicarse desde **Settings → Pages** seleccionando la rama `main` y la carpeta raíz. El simulador del navegador usa datos locales; las consultas reales se ejecutan en MySQL Workbench.
