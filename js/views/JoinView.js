import { factions, razas, personajes, joinPersonajeRazaFaccion, joinDefinitions } from "../models/JoinModel.js?v=20261130-mision6b";

const esc = value => String(value ?? "NULL").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
const head = (kicker, title, subtitle) => `<header class="page-head"><p class="section-kicker">${kicker}</p><h1 class="page-title">${title}</h1><p class="page-subtitle">${subtitle}</p></header>`;
const sql = code => `<div class="sql-block"><pre>${esc(code)}</pre></div>`;
const table = (title, columns, rows, cls = "") => `<section class="data-card ${cls}"><div class="data-card-head"><h3>${title}</h3><span>${rows.length} registros</span></div><div class="table-wrap"><table class="data-table"><thead><tr>${columns.map(c => `<th>${c[1]}</th>`).join("")}</tr></thead><tbody>${rows.map(row => `<tr>${columns.map(c => `<td>${esc(row[c[0]])}</td>`).join("")}</tr>`).join("")}</tbody></table></div></section>`;

function modelTables() {
  return `<div class="schema-grid">
    ${table("PERSONAJE · tabla principal", [["id","ID personaje"],["nombre","Nombre"],["clase","Clase"],["nivel","Nivel"],["servidor","Servidor"],["estado","Estado"],["raza","FK raza"]], personajes.map(p=>({id:p.id,nombre:p.nombre,clase:p.clase,nivel:p.nivel,servidor:p.servidor,estado:p.estado,raza:p.raza ?? "NULL"})), "schema-personaje")}
    ${table("RAZA · tabla relacionada", [["id","ID raza"],["nombre","Nombre"],["continente","Continente"],["rasgo","Rasgo"],["faccion","FK facción"]], razas.map(r=>({id:r.id,nombre:r.nombre,continente:r.continente,rasgo:r.rasgo,faccion:r.faccion})), "schema-raza")}
    ${table("FACCION · catálogo", [["id","ID facción"],["nombre","Nombre"],["capital","Capital"],["lider","Liderazgo"]], factions, "schema-faccion")}
  </div><p class="model-note"><strong>Nota del ejemplo:</strong> Rukha está guardado como <em>Borrador</em>, por eso todavía no tiene una raza asignada. Un personaje activo debe tener una raza; este registro incompleto permite observar qué conserva un LEFT JOIN.</p>`;
}

function joinDiagram(tipo) {
  const labels = { INNER: "Solo la intersección", LEFT: "Todo el conjunto izquierdo", RIGHT: "Todo el conjunto derecho" };
  const fill = tipo === "RIGHT"
    ? '<circle cx="315" cy="110" r="82"/>'
    : '<circle cx="205" cy="110" r="82"/>';
  return `<div class="join-visual join-${tipo.toLowerCase()}">
    <svg viewBox="0 0 520 230" role="img" aria-label="Diagrama de conjuntos para ${tipo} JOIN">
      <defs><clipPath id="rightCircle"><circle cx="315" cy="110" r="82"/></clipPath></defs>
      <circle class="set-left" cx="205" cy="110" r="82"/>
      <circle class="set-right" cx="315" cy="110" r="82"/>
      <g class="join-fill">${fill}</g>
      <text x="145" y="218">PERSONAJE (izquierda)</text><text x="335" y="218">RAZA (derecha)</text>
      <text x="205" y="24" text-anchor="middle">A</text><text x="315" y="24" text-anchor="middle">B</text>
    </svg>
    <strong>${labels[tipo]}</strong><p>${joinDefinitions[tipo].meaning}</p>
  </div>`;
}

function joinSchema() {
  return `<div class="join-schema">
    <div class="join-schema-card"><h3>PERSONAJE</h3><span>id_personaje · PK</span><span>nombre</span><span>clase</span><span>nivel</span><b class="join-key">id_raza · FK</b></div>
    <div class="join-schema-link"><span>id_raza = id_raza</span><b>1 : N</b></div>
    <div class="join-schema-card"><h3>RAZA</h3><b class="join-key">id_raza · PK</b><span>nombre</span><span>continente</span><b class="join-key">id_faccion · FK</b></div>
    <div class="join-schema-link"><span>id_faccion = id_faccion</span><b>N : 1</b></div>
    <div class="join-schema-card"><h3>FACCION</h3><b class="join-key">id_faccion · PK</b><span>nombre</span><span>capital</span></div>
  </div>`;
}

export function render(section, state) {
  if (section === "inicio") return head("LABORATORIO SQL · 90 MIN", "La Forja del JOIN", "Una sesión práctica para comprender cómo se combinan los registros relacionados.") +
    `<section class="hero-card"><p class="eyebrow">ACADEMIA DE AZEROTH</p><h2 class="hero-title">Los datos también <em>se conectan.</em></h2><p class="hero-copy">Cada personaje tiene una raza y cada raza pertenece a una facción. Vamos a reunir esos datos mediante consultas SQL.</p><button class="primary-btn" data-go="activacion">Comenzar</button></section>
    <div class="grid-2"><section class="panel"><h2>Recorrido de la sesión</h2><div class="timeline"><div>Activación <b>8 min</b></div><div>Modelo de datos <b>10 min</b></div><div>JOIN visual y SQL <b>18 min</b></div><div>Simulador <b>14 min</b></div><div>Misión del clan <b>22 min</b></div><div>Puesta en común SQL <b>8 min</b></div><div>Cierre metacognitivo <b>10 min</b></div></div></section><section class="panel"><h2>Objetivo</h2><p>Construir consultas que relacionen tablas mediante claves y elegir el tipo de JOIN según los registros que se necesitan conservar.</p></section></div>`;

  if (section === "activacion") return head("01 · ACTIVACIÓN", "Antes de consultar, pensemos", "Una base de datos representa entidades distintas y las conecta mediante identificadores.") +
    `<div class="panel"><h2>Escenario: crear un personaje</h2><p>Al crear un personaje se selecciona una raza. Cada personaje queda asociado a una sola raza y cada raza pertenece a una sola facción. Una facción puede agrupar varias razas. Los identificadores permiten conectar esas tablas sin repetir sus datos descriptivos.</p>
    <div class="rule-grid"><div><b>PERSONAJE → RAZA</b><span>Cada personaje activo tiene una raza asignada.</span></div><div><b>RAZA → FACCION</b><span>Cada raza pertenece a una facción.</span></div><div><b>FACCION → RAZAS</b><span>Una facción puede reunir varias razas.</span></div></div>
    <p class="muted">Relaciones: PERSONAJE.id_raza → RAZA.id_raza y RAZA.id_faccion → FACCION.id_faccion.</p></div>
    ${modelTables()}
    <section class="panel poll-panel"><h2>Pregunta para conversar</h2><p>La Academia necesita mostrar todas las razas registradas, incluso aquellas que todavía no tienen personajes asociados. ¿Qué tipo de JOIN permite obtener ese resultado?</p><div class="choice-row"><button class="small-choice" data-poll="LEFT">LEFT JOIN</button><button class="small-choice" data-poll="RIGHT">RIGHT JOIN</button></div><div id="poll-feedback" class="answer-feedback" aria-live="polite">Selecciona el tipo de JOIN que utilizarías.</div></section>
    <button class="primary-btn" data-go="conceptos">Continuar</button>`;

  if (section === "conceptos") return head("02 · MODELO Y CONCEPTOS", "Tres tablas, una relación", "Observa cómo una consulta puede reunir atributos que están almacenados en tablas diferentes.") +
    `<section class="panel"><h2>¿Qué ocurre cuando creamos un personaje?</h2><p>PERSONAJE almacena su identificador de raza. RAZA permite conocer el nombre y su facción; FACCION aporta información propia, como su nombre y capital. Las claves foráneas conectan esos datos.</p>
    ${joinSchema()}
    <p class="muted">Las claves destacadas son los campos que se comparan en las condiciones ON.</p></section>
    ${modelTables()}
    <section class="panel"><h2>¿Qué hace un JOIN?</h2><p>Combina filas de dos o más tablas usando una condición de relación. En este ejemplo, primero se relaciona PERSONAJE con RAZA y luego RAZA con FACCION.</p>
    ${sql("ON raza.id_raza = personaje.id_raza\nON faccion.id_faccion = raza.id_faccion")}
    <p class="muted">El motor compara los identificadores y determina qué filas cumplen las condiciones.</p></section>
    <button class="primary-btn" data-go="laboratorio">Explorar los JOIN</button>`;

  if (section === "laboratorio") {
    const tipo = state.join || "INNER", def = joinDefinitions[tipo], rows = joinPersonajeRazaFaccion(tipo);
    const columns = [["personaje","Personaje"],["clase","Clase"],["nivel","Nivel"],["raza","Raza"],["faccion","Facción"],["capital","Capital"]];
    return head("03 · EXPLORACIÓN VISUAL", "Elige qué registros conservar", "Selecciona un JOIN. Observa el diagrama, los campos relacionados, la consulta y las filas que devuelve.") +
      `<section class="panel"><div class="join-selector" role="group" aria-label="Seleccionar tipo de JOIN">${["INNER","LEFT","RIGHT"].map(t=>`<button class="join-tab ${tipo===t?"selected":""}" data-join="${t}">${t} JOIN</button>`).join("")}</div>
      ${joinDiagram(tipo)}
      <div class="join-explanation"><h2>${def.label}</h2><p>${def.meaning}</p><span class="tag">${def.result}</span></div>
      <h3>Campos que se relacionan</h3>${joinSchema()}
      <h3>Consulta SQL</h3>${sql(def.sql)}
      <h3>Resultado de la consulta</h3><p class="muted">Se muestran ${rows.length} filas. NULL indica que no existe una fila relacionada para esa parte del resultado.</p>
      ${table("Resultado · "+tipo+" JOIN", columns, rows, "result-table")}
      <div class="concept-note"><b>Recuerda:</b> LEFT y RIGHT dependen del orden de las tablas en FROM y JOIN. El tipo de JOIN determina qué lado se conserva completo. La tercera tabla se incorpora mediante otra condición ON.</div></section>
      <section class="panel"><h2>Comprueba tu interpretación</h2><p>¿Qué JOIN permite mostrar todos los personajes, incluso a Rukha, cuyo registro aún está en borrador y no tiene una raza asignada?</p><div class="choice-row"><button class="small-choice" data-answer="INNER">INNER</button><button class="small-choice" data-answer="LEFT">LEFT</button><button class="small-choice" data-answer="RIGHT">RIGHT</button></div><div id="quiz-feedback" class="answer-feedback" aria-live="polite"></div></section>
      <button class="primary-btn" data-go="equipo">Continuar</button>`;
  }



  if (section === "equipo") {
    const characterRows = personajes.map(p => ({
      id_personaje: p.id, nombre: p.nombre, clase: p.clase, nivel: p.nivel, id_raza: p.raza ?? "NULL"
    }));
    const raceRows = razas.map(r => ({
      id_raza: r.id, nombre: r.nombre, id_faccion: r.faccion
    }));
    const tasks = [
      {
        id: "01", title: "Personajes con raza asignada",
        statement: "El clan quiere un listado con el nombre, la clase, el nivel y la raza de los personajes que tienen una raza registrada.",
        hint: "El informe debe mostrar solamente las filas que tengan coincidencia entre PERSONAJE y RAZA."
      },
      {
        id: "02", title: "Todos los personajes",
        statement: "Ahora se necesita incluir a todos los personajes, incluso aquellos que todavía no tienen una raza asignada. En ese caso, los datos de raza deben aparecer como NULL.",
        hint: "La tabla que contiene a todos los personajes debe conservarse completa y ocupar el lado izquierdo de la consulta."
      },
      {
        id: "03", title: "Censo completo de razas",
        statement: "Preparen un listado con todas las razas y los personajes que pertenecen a cada una. Las razas sin personajes también deben aparecer.",
        hint: "Comiencen la consulta con PERSONAJE en FROM. La tabla RAZA debe quedar a la derecha del JOIN que conserva todas sus filas."
      },
      {
        id: "04", title: "Personajes, razas y facciones",
        statement: "El clan solicita un informe que muestre el nombre del personaje, su raza, la facción a la que pertenece y la capital de esa facción. Consideren solo registros que tengan sus relaciones completas.",
        hint: "Se necesitan dos uniones consecutivas: PERSONAJE con RAZA y luego RAZA con FACCION. Cada unión requiere su propia condición ON."
      },
      {
        id: "05", title: "Profesiones de todos los personajes",
        statement: "Construyan un informe con todos los personajes, las profesiones que han aprendido y su nivel de habilidad. Los personajes sin profesión también deben permanecer en el resultado.",
        hint: "La consulta pasa por PERSONAJE_PROFESION. Mantengan PERSONAJE como tabla principal y revisen qué ocurre cuando no existe un registro asociado."
      },
      {
        id: "06", title: "Personajes sin profesión",
        statement: "Identifiquen qué personajes todavía no tienen ninguna profesión registrada. El resultado debe mostrar únicamente sus nombres.",
        hint: "Pueden conservar todos los personajes con una unión externa y luego filtrar los registros donde la clave del lado de PERSONAJE_PROFESION sea NULL."
      }
    ];
    const taskCards = tasks.map(task => `
      <article class="sql-task">
        <div class="sql-task-head"><span>CONSULTA ${task.id}</span><span>SQL</span></div>
        <h3>${task.title}</h3>
        <p>${task.statement}</p>
        <button class="hint-button" type="button" data-task-hint="${task.id}">Ver pista</button>
        <p class="task-hint" id="task-hint-${task.id}" hidden>${task.hint}</p>
      </article>`).join("");

    return head("04 · MISIÓN COLABORATIVA", "El clan (la hermandad) necesita un informe", "Primero resuelvan el caso en la página. Después, lleven el trabajo al motor MySQL.") +
      `<section class="panel mission-brief">
        <p class="eyebrow">CASO DEL CLAN · DESAFÍO EN PANTALLA</p>
        <h2>Un informe para todos los personajes</h2>
        <p>El clan necesita consultar el nombre, la clase, el nivel y la raza de <strong>todos</strong> sus personajes. Si un personaje todavía no tiene una raza asignada, igualmente debe aparecer en el informe.</p>
        <div class="mission-tables">
          ${table("PERSONAJE", [["id_personaje","ID personaje"],["nombre","Nombre"],["clase","Clase"],["nivel","Nivel"],["id_raza","ID raza (FK)"]], characterRows, "mission-personajes")}
          ${table("RAZA", [["id_raza","ID raza"],["nombre","Nombre"],["id_faccion","ID facción (FK)"]], raceRows, "mission-razas")}
        </div>
        <div class="mission-question">
          <p class="section-kicker">RESUELVE CON TU EQUIPO</p>
          <h3>¿Qué tipo de JOIN utilizarías?</h3>
          <p>Selecciona la alternativa y justifica por qué ese JOIN permite cumplir el requerimiento.</p>
          <div class="choice-row mission-choices">
            <button class="small-choice ${state.mission?.choice === "INNER" ? "selected" : ""}" data-mission-choice="INNER">INNER JOIN</button>
            <button class="small-choice ${state.mission?.choice === "LEFT" ? "selected" : ""}" data-mission-choice="LEFT">LEFT JOIN</button>
            <button class="small-choice ${state.mission?.choice === "RIGHT" ? "selected" : ""}" data-mission-choice="RIGHT">RIGHT JOIN</button>
          </div>
          <div class="field-group mission-justification">
            <label for="mission-justification">Justificación del equipo</label>
            <textarea id="mission-justification" rows="3" placeholder="Explica qué tabla debe conservarse y por qué...">${esc(state.mission?.justification || "")}</textarea>
          </div>
          <div class="mission-hint-row"><button class="hint-button" type="button" data-mission-hint>Mostrar pista</button><p id="mission-hint" class="task-hint" hidden>Fíjense en qué tabla contiene a todos los personajes. ¿A qué lado de JOIN debe quedar para que ninguno desaparezca?</p></div>
          <button class="primary-btn mission-check" type="button" data-mission-check>Comprobar propuesta</button>
          <div id="mission-feedback" class="answer-feedback ${state.mission?.feedbackType || ""}" aria-live="polite">${esc(state.mission?.feedback || "Seleccionen una alternativa y escriban una justificación para revisar su propuesta.")}</div>
        </div>
      </section>
      <section class="panel mysql-practice">
        <p class="eyebrow">AHORA TE TOCA TRABAJAR A TI</p>
        <h2>Volvemos a MySQL</h2>
        <p>Abran MySQL Workbench o el cliente SQL indicado por el docente. Utilicen la base de datos <strong>Academia de Azeroth</strong> disponible en el Aula Virtual y resuelvan los siguientes enunciados directamente en el motor.</p>
        <div class="mysql-instructions">
          <div><b>01</b><span>Conéctense a la instancia indicada y seleccionen la base de datos.</span></div>
          <div><b>02</b><span>Escriban y ejecuten una consulta SQL para cada enunciado.</span></div>
          <div><b>03</b><span>Revisen las filas devueltas y los valores NULL.</span></div>
          <div><b>04</b><span>Justifiquen brevemente el JOIN elegido en cada consulta.</span></div>
        </div>
        <div class="sql-task-grid">${taskCards}</div>
        <div class="deliverable"><b>Producto esperado</b><span>Un archivo SQL con las seis consultas numeradas y comentadas, listas para ejecutar y revisar.</span></div>
      </section>
      <div class="footer-actions"><button class="primary-btn" data-go="demostracion">Continuar a la puesta en común</button></div>`;
  }

  if (section === "demostracion") return head("05 · PUESTA EN COMÚN", "Volvemos a revisar los JOIN", "Después del trabajo en MySQL, revisamos las tres consultas principales y comparamos los resultados.") +
    `<section class="panel teacher-demo"><p class="eyebrow">DEMOSTRACIÓN GUIADA · A CARGO DEL DOCENTE</p><h2>Revisemos las consultas en el motor SQL</h2><p>Ejecuta cada consulta en MySQL con la base Academia de Azeroth. Antes de mostrar el resultado, pide al curso que anticipe qué registros aparecerán y cuáles podrían quedar fuera.</p>
      <div class="teacher-query"><div class="query-heading"><span class="query-icon">01</span><div><h3>INNER JOIN · solo coincidencias</h3><p>Personajes que tienen una raza y una facción relacionadas.</p></div></div>${sql(joinDefinitions.INNER.sql)}<p class="query-prompt">¿Qué registros no aparecen en este resultado? ¿Por qué?</p></div>
      <div class="teacher-query"><div class="query-heading"><span class="query-icon">02</span><div><h3>LEFT JOIN · conservar personajes</h3><p>Todos los personajes, incluso los que no tienen raza asignada.</p></div></div>${sql(joinDefinitions.LEFT.sql)}<p class="query-prompt">¿Por qué Rukha permanece en el resultado y qué significan los valores NULL?</p></div>
      <div class="teacher-query"><div class="query-heading"><span class="query-icon">03</span><div><h3>RIGHT JOIN · conservar razas</h3><p>Todas las razas, aunque alguna todavía no tenga personajes.</p></div></div>${sql(joinDefinitions.RIGHT.sql)}<p class="query-prompt">¿Por qué Goblin y Pandaren aparecen aunque no tengan personajes?</p></div>
      <p class="demo-note">Con los datos del script de práctica, los resultados esperados son 7 filas con INNER JOIN, 8 con LEFT JOIN y 9 con RIGHT JOIN.</p>
    </section>
    <section class="panel"><h2>Preguntas para cerrar la demostración</h2><ol><li>¿Qué determina qué tabla se conserva en un LEFT JOIN o RIGHT JOIN?</li><li>¿Qué diferencia observan entre los registros que devuelve INNER JOIN y los JOIN externos?</li><li>¿Qué nos informa la presencia de NULL en el resultado?</li></ol></section>
    <button class="primary-btn section-next" data-go="desafio">Ir al desafío final</button>`;

  if (section === "desafio") return head("06 · CIERRE METACOGNITIVO", "El maestro de la forja te desafía", "Tres pruebas para demostrar que puedes distinguir cuándo utilizar INNER, LEFT y RIGHT JOIN.") +
    `<section class="final-challenge"><div class="sword-mark" aria-hidden="true">⚔ ⚔ ⚔</div><p class="eyebrow">DESAFÍO FINAL · TRES PRUEBAS</p><h2>El maestro de la forja te pone a prueba</h2><p>Lee cada situación, selecciona una alternativa y comprueba tu razonamiento. Cada respuesta correcta encenderá una espada.</p>
    <div class="forge-progress" id="forge-progress" aria-live="polite">0 de 3 desafíos superados</div>
    <div class="forge-grid">
      <article class="forge-question" data-forge-card="inner"><div class="forge-question-head"><span class="forge-number">ESPADA I</span><span class="forge-symbol">⚔</span></div><h3>La unión de los elegidos</h3><p>Necesitamos un listado que incluya únicamente personajes que tengan una raza relacionada. ¿Qué JOIN selecciona solo las filas con coincidencia?</p><div class="forge-choices"><button class="small-choice" data-forge="inner" data-choice="INNER">INNER JOIN</button><button class="small-choice" data-forge="inner" data-choice="LEFT">LEFT JOIN</button><button class="small-choice" data-forge="inner" data-choice="RIGHT">RIGHT JOIN</button></div><div class="forge-actions"><button class="primary-btn forge-check" data-forge-check="inner">Comprobar respuesta</button></div><div id="forge-feedback-inner" class="final-feedback" aria-live="polite">Selecciona tu respuesta.</div></article>
      <article class="forge-question" data-forge-card="left"><div class="forge-question-head"><span class="forge-number">ESPADA II</span><span class="forge-symbol">⚔</span></div><h3>Nadie queda atrás</h3><p>Queremos mostrar todos los personajes, incluso a Rukha, que aún no tiene raza. PERSONAJE está a la izquierda de la consulta. ¿Qué JOIN corresponde?</p><div class="forge-choices"><button class="small-choice" data-forge="left" data-choice="INNER">INNER JOIN</button><button class="small-choice" data-forge="left" data-choice="LEFT">LEFT JOIN</button><button class="small-choice" data-forge="left" data-choice="RIGHT">RIGHT JOIN</button></div><div class="forge-actions"><button class="primary-btn forge-check" data-forge-check="left">Comprobar respuesta</button></div><div id="forge-feedback-left" class="final-feedback" aria-live="polite">Selecciona tu respuesta.</div></article>
      <article class="forge-question" data-forge-card="right"><div class="forge-question-head"><span class="forge-number">ESPADA III</span><span class="forge-symbol">⚔</span></div><h3>Todas las razas cuentan</h3><p>Necesitamos listar todas las razas, aunque algunas no tengan personajes. La consulta comienza con PERSONAJE y RAZA está a la derecha. ¿Qué JOIN conserva ese lado?</p><div class="forge-choices"><button class="small-choice" data-forge="right" data-choice="INNER">INNER JOIN</button><button class="small-choice" data-forge="right" data-choice="LEFT">LEFT JOIN</button><button class="small-choice" data-forge="right" data-choice="RIGHT">RIGHT JOIN</button></div><div class="forge-actions"><button class="primary-btn forge-check" data-forge-check="right">Comprobar respuesta</button></div><div id="forge-feedback-right" class="final-feedback" aria-live="polite">Selecciona tu respuesta.</div></article>
    </div>
    <div class="forge-victory" id="forge-victory" hidden><div class="victory-swords">⚔ ⚔ ⚔</div><h2>¡Forja superada!</h2><p>Has distinguido cuándo conservar las coincidencias, la tabla izquierda y la tabla derecha.</p></div>
    </section>`;
  return head("GUÍA DEL FACILITADOR", "Orientaciones para conducir la sesión", "Secuencia, preguntas y evidencias para acompañar el aprendizaje.") +
    `<section class="panel"><h2>Planificación sugerida</h2><div class="timeline"><div>0–8 min · Activación y predicciones</div><div>8–18 min · Modelo relacional y tablas</div><div>18–36 min · JOIN visual y consulta SQL</div><div>36–50 min · Simulador y verificación</div><div>50–72 min · Misión colaborativa en MySQL</div><div>72–80 min · Puesta en común SQL</div><div>80–90 min · Maestro de la forja y cierre metacognitivo</div></div></section>
    <section class="panel"><h2>Preguntas para verificar comprensión</h2><ul><li>¿Qué tabla queda a la izquierda de JOIN?</li><li>¿Qué registros se conservan aunque no exista coincidencia?</li><li>¿Por qué aparece NULL en algunas columnas?</li><li>¿Qué claves permiten relacionar las tres tablas?</li></ul></section>
    <section class="panel"><h2>Participación</h2><p>Solicitar primero una predicción, dar tiempo para pensar y luego mostrar el resultado. Permitir respuestas orales, escritas o en pareja.</p></section>`;
}