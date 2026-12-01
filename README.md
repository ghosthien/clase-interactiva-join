# La Forja del JOIN — Laboratorio SQL

Repositorio del proyecto didáctico interactivo para trabajar INNER JOIN, LEFT JOIN y RIGHT JOIN con MySQL y una temática de fantasía inspirada en una academia de Azeroth.

## Descargar el proyecto

El código fuente completo, los recursos web y los scripts SQL están incluidos en [`clase-join-mvc.zip`](./clase-join-mvc.zip). Descárgalo y descomprímelo para abrir la carpeta `clase-join-mvc` en Visual Studio Code.

## Ejecutar localmente

1. Abre la carpeta descomprimida en Visual Studio Code.
2. Instala la extensión Live Server.
3. Abre `index.html` y selecciona **Open with Live Server**.
4. Ejecuta `sql/01_academia_azeroth.sql` en MySQL Workbench para crear y poblar la base didáctica.
5. Usa `sql/02_consultas_join.sql` para revisar las consultas de ejemplo.

No requiere Node.js, compilación ni credenciales. El simulador del navegador utiliza datos locales y no se conecta directamente a MySQL.

## Estructura incluida en el ZIP

- `index.html`
- `css/styles.css`
- `js/models/JoinModel.js`
- `js/views/JoinView.js`
- `js/controllers/JoinController.js`
- `sql/01_academia_azeroth.sql`
- `sql/02_consultas_join.sql`
- `README.md` con planificación y guía de facilitación.

## GitHub Pages

El sitio estático se puede servir con GitHub Pages una vez que se configure la publicación. La automatización de Pages se agregará cuando el origen de publicación del repositorio esté configurado como **GitHub Actions**.
