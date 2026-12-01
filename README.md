# La Forja del JOIN — Laboratorio SQL

Proyecto didáctico interactivo para trabajar **INNER JOIN, LEFT JOIN y RIGHT JOIN** con MySQL, usando un escenario de fantasía inspirado en una academia de Azeroth.

## Ejecutar la clase

1. Clona o descarga este repositorio.
2. Abre la carpeta en Visual Studio Code.
3. Instala la extensión **Live Server**.
4. Abre `index.html` y selecciona **Open with Live Server**.
5. Ejecuta `sql/01_academia_azeroth.sql` en MySQL Workbench para crear y poblar la base de datos.
6. Usa `sql/02_consultas_join.sql` para revisar las consultas SQL.
7. Durante la misión colaborativa, trabaja en MySQL Workbench con la base `academia_azeroth` que entregará el docente.

No requiere Node.js, compilación ni credenciales. El simulador del navegador trabaja con un conjunto de datos local de demostración y no se conecta directamente a MySQL.

## Estructura

- `index.html`: punto de entrada.
- `css/styles.css`: estilos responsive.
- `js/models/JoinModel.js`: datos de ejemplo y modelo.
- `js/views/JoinView.js`: vistas de aprendizaje.
- `js/controllers/JoinController.js`: navegación e interacciones.
- `sql/01_academia_azeroth.sql`: esquema y datos iniciales.
- `sql/02_consultas_join.sql`: consultas de referencia.

## Recorrido de aprendizaje

- Activación de conocimientos previos.
- Explicación de INNER, LEFT y RIGHT JOIN.
- Simulador de resultados y valores NULL.
- Misión colaborativa: resolución visual de un caso con PERSONAJE y RAZA, seguida de seis ejercicios SQL sobre la base del Aula Virtual. Incluye pistas y un producto esperado.
- Puesta en común docente con consultas INNER JOIN, LEFT JOIN y RIGHT JOIN.
- Cierre metacognitivo independiente con tres desafíos interactivos, uno por cada tipo de JOIN.
- Guía del facilitador.

## Base de datos de práctica

La base `academia_azeroth` contiene cinco tablas: `faccion`, `raza`, `personaje`, `profesion` y `personaje_profesion`. Incluye registros sin correspondencia para observar el comportamiento de los JOIN externos.

## GitHub Pages

El repositorio contiene un sitio estático apto para GitHub Pages. Para publicarlo, entra en **Settings → Pages**, selecciona **Deploy from a branch**, elige la rama `main` y la carpeta `/(root)`, y guarda. La URL tendrá el formato `https://ghosthien.github.io/clase-interactiva-join/`.

> Nota: el simulador es una representación didáctica local. Las consultas SQL reales se ejecutan en MySQL Workbench mediante los scripts de la carpeta `sql`.
