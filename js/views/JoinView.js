import { factions, razas, personajes, joinPersonajeRazaFaccion, joinDefinitions } from "../models/JoinModel.js";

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
    <div class="grid-2"><section class="panel"><h2>Recorrido de la sesión</h2><div class="timeline"><div>Activación <b>8 min</b></div><div>Modelo de datos <b>12 min</b></div><div>JOIN visual y SQL <b>20 min</b></div><div>Simulador <b>18 min</b></div><div>Misión del clan <b>22 min</b></div><div>Cierre <b>10 min</b></div></div></section><section class="panel"><h2>Objetivo</h2><p>Construir consultas que relacionen tablas mediante claves y elegir el tipo de JOIN según los registros que se necesitan conservar.</p></section></div>`;

  if (section === "activacion") return head("01 · ACTIVACIÓN", "Antes de consultar, pensemos", "Una base de datos representa entidades distintas y las conecta mediante identificadores.") +
    `<div class="panel"><h2>Escenario: crear un personaje</h2><p>Al crear un personaje se selecciona una raza. Cada personaje queda asociado a una sola raza y cada raza pertenece a una sola facción. Una facción puede agrupar varias razas. Los identificadores permiten conectar esas tablas sin repetir sus datos descriptivos.</p>
    <div class="rule-grid"><div><b>PERSONAJE → RAZA</b><span>Cada personaje activo tiene una raza asignada.</span></div><div><b>RAZA → FACCION</b><span>Cada raza pertenece a una facción.</span></div><div><b>FACCION → RAZAS</b><span>Una facción puede reunir varias razas.</span></div></div>
    <p class="muted">Relaciones: PERSONAJE.id_raza → RAZA.id_raza y RAZA.id_faccion → FACCION.id_faccion.</p></div>
    ${modelTables()}
    <section class="panel poll-panel"><h2>Pregunta para conversar</h2><p>Si una raza todavía no tiene personajes, ¿debería aparecer al consultar todas las razas?</p><div class="choice-row"><button class="small-choice" data-poll="si">Sí</button><button class="small-choice" data-poll="no">No</button></div><div id="poll-feedback" class="answer-feedback" aria-live="polite">Selecciona una respuesta para ver la retroalimentación.</div></section>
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

  if (section === "equipo") return head("04 · MISIÓN COLABORATIVA", "El clan (la hermandad) necesita un informe", "El equipo debe preparar un listado de personajes y las profesiones que han desarrollado.") +
    `<section class="mission-card"><p class="eyebrow">MISIÓN DE EQUIPO</p><h2>¿Quiénes dominan cada oficio?</h2><p>El clan quiere conocer todos sus personajes, incluso aquellos que todavía no han aprendido una profesión. Cuando exista una profesión asociada, el informe debe mostrar su nombre y nivel de habilidad.</p>
    <h3>Instrucciones</h3><ol><li>Identifiquen las tablas que contienen los datos solicitados.</li><li>Reconozcan la relación N:N entre PERSONAJE y PROFESION.</li><li>Determinen qué tabla debe conservarse completa.</li><li>Incorporen la tabla puente PERSONAJE_PROFESION.</li><li>Escriban la consulta y expliquen por qué eligieron ese JOIN.</li></ol>
    <div class="deliverable"><b>Producto esperado</b><span>Una consulta SQL funcional y una explicación breve de su resultado.</span></div></section>
    <div class="grid-2"><section class="panel"><h2>Organización del equipo</h2><p>Analista · Diseñador SQL · Verificador · Vocero</p><p class="muted">Acuerden quién revisa las claves y quién valida los registros NULL.</p></section><section class="panel"><h2>Apoyo</h2><button class="secondary-btn" data-hint>Mostrar pista</button><p id="hint" class="muted"></p><button class="ghost-btn" data-solution>Ver consulta de referencia</button><div id="solution" hidden>${sql("SELECT p.nombre, pr.nombre AS profesion, pp.nivel_habilidad\nFROM personaje AS p\nLEFT JOIN personaje_profesion AS pp\n ON pp.id_personaje = p.id_personaje\nLEFT JOIN profesion AS pr\n ON pr.id_profesion = pp.id_profesion;")}</div></section></div>
    <button class="primary-btn" data-go="cierre">Continuar</button>`;

  if (section === "cierre") return head("05 · CIERRE Y VERIFICACIÓN", "La última prueba de la forja", "Responde la pregunta. Después, revisa la explicación y comprueba qué criterio usaste para elegir.") +
    `<section class="final-challenge"><div class="sword-mark" aria-hidden="true">⚔</div><p class="eyebrow">DESAFÍO FINAL</p><h2>El maestro de la forja pregunta:</h2><p>Necesitamos listar todas las razas, aunque todavía no tengan personajes. La consulta comienza con PERSONAJE en FROM. ¿Qué JOIN conserva todas las razas?</p>
    <div class="choice-row final-choices"><button class="small-choice" data-final="INNER">INNER JOIN</button><button class="small-choice" data-final="LEFT">LEFT JOIN</button><button class="small-choice" data-final="RIGHT">RIGHT JOIN</button></div>
    <button class="primary-btn" data-reveal>Comprobar respuesta</button><div id="final-feedback" class="final-feedback" aria-live="polite">Elige una alternativa y comprueba tu razonamiento.</div></section>
    <section class="panel"><h2>Síntesis 3–2–1</h2><p>Para cerrar, comparte con el grupo:</p><div class="reflection-grid"><div><b>3</b><span>ideas que te llevas</span></div><div><b>2</b><span>diferencias entre JOIN</span></div><div><b>1</b><span>pregunta que aún tienes</span></div></div><p class="muted">La síntesis se realiza en voz alta o en una breve reflexión grupal. Esta versión de la actividad no almacena respuestas.</p></section>`;

  return head("GUÍA DEL FACILITADOR", "Orientaciones para conducir la sesión", "Secuencia, preguntas y evidencias para acompañar el aprendizaje.") +
    `<section class="panel"><h2>Planificación sugerida</h2><div class="timeline"><div>0–8 min · Activación y predicciones</div><div>8–20 min · Modelo relacional y tablas</div><div>20–40 min · JOIN visual y consulta SQL</div><div>40–58 min · Simulador y verificación</div><div>58–80 min · Misión colaborativa</div><div>80–90 min · Desafío final y síntesis</div></div></section>
    <section class="panel"><h2>Preguntas para verificar comprensión</h2><ul><li>¿Qué tabla queda a la izquierda de JOIN?</li><li>¿Qué registros se conservan aunque no exista coincidencia?</li><li>¿Por qué aparece NULL en algunas columnas?</li><li>¿Qué claves permiten relacionar las tres tablas?</li></ul></section>
    <section class="panel"><h2>Participación</h2><p>Solicitar primero una predicción, dar tiempo para pensar y luego mostrar el resultado. Permitir respuestas orales, escritas o en pareja.</p></section>`;
}