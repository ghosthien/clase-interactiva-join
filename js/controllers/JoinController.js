import { render } from "../views/JoinView.js";
const root = document.getElementById("app");
const state = { join: "INNER", confidence: 0, poll: null, answer: null, final: null, finalRevealed: false };
let current = "inicio";
const sections = ["inicio","activacion","conceptos","laboratorio","equipo","cierre","docente"];
const labels = ["INICIO","ACTIVACIÓN","CONCEPTOS","SIMULADOR","MISIÓN EN EQUIPO","CIERRE","GUÍA DOCENTE"];

function show(section) {
  current = section;
  root.innerHTML = render(section, state);
  document.querySelectorAll("[data-section]").forEach(b => b.classList.toggle("active", b.dataset.section === section));
  document.getElementById("crumb-current").textContent = labels[sections.indexOf(section)] || "INICIO";
  document.getElementById("progress-fill").style.width = (Math.max(0, sections.indexOf(section)) / 5 * 100) + "%";
  document.getElementById("progress-label").textContent = "Ruta " + Math.max(0, sections.indexOf(section)) + " de 5";
}
function toast(message) {
  const t = document.getElementById("toast");
  if (!t) return;
  t.textContent = message; t.classList.add("show");
  setTimeout(() => t.classList.remove("show"), 2200);
}
document.getElementById("lesson-nav").addEventListener("click", e => {
  const b = e.target.closest("[data-section]");
  if (b) show(b.dataset.section);
});
root.addEventListener("click", e => {
  const b = e.target.closest("button");
  if (!b) return;
  if (b.dataset.go) { show(b.dataset.go); return; }
  if (b.dataset.join) { state.join = b.dataset.join; show("laboratorio"); return; }
  if (b.dataset.poll) {
    state.poll = b.dataset.poll;
    const el = document.getElementById("poll-feedback");
    document.querySelectorAll("[data-poll]").forEach(x => x.classList.toggle("selected", x === b));
    el.className = "answer-feedback " + (state.poll === "si" ? "is-correct" : "is-incorrect");
    el.innerHTML = state.poll === "si"
      ? "<strong>Correcto.</strong> Sí. Si queremos listar todas las razas, debemos conservar la tabla RAZA. Un LEFT JOIN con RAZA a la izquierda permite incluir también las razas sin personajes."
      : "<strong>No es la mejor opción.</strong> La pregunta pide todas las razas, incluso las que no tienen personajes. Si usamos solo coincidencias, esas razas desaparecerían del resultado.";
    return;
  }
  if (b.dataset.answer) {
    const ok = b.dataset.answer === "LEFT";
    document.getElementById("quiz-feedback").className = "answer-feedback " + (ok ? "is-correct" : "is-incorrect");
    document.getElementById("quiz-feedback").innerHTML = ok
      ? "<strong>Correcto.</strong> PERSONAJE está a la izquierda de LEFT JOIN, por lo que se conservan todos sus registros. Rukha aparece y sus datos de raza quedan como NULL."
      : "<strong>Revisa el orden de las tablas.</strong> Para conservar todos los personajes, PERSONAJE debe estar a la izquierda de LEFT JOIN.";
    return;
  }
  if (b.hasAttribute("data-hint")) {
    document.getElementById("hint").textContent = "La relación entre PERSONAJE y PROFESION es N:N. La tabla PERSONAJE_PROFESION resuelve esa relación y almacena el nivel de habilidad.";
    return;
  }
  if (b.hasAttribute("data-solution")) {
    const el = document.getElementById("solution"); el.hidden = !el.hidden; return;
  }
  if (b.dataset.final) {
    state.final = b.dataset.final; state.finalRevealed = false;
    document.querySelectorAll("[data-final]").forEach(x => x.classList.toggle("selected", x === b));
    document.getElementById("final-feedback").className = "final-feedback";
    document.getElementById("final-feedback").textContent = "Alternativa seleccionada. Pulsa «Comprobar respuesta».";
    return;
  }
  if (b.hasAttribute("data-reveal")) {
    const el = document.getElementById("final-feedback");
    if (!state.final) { el.textContent = "Primero selecciona una alternativa."; el.className = "final-feedback is-incorrect"; return; }
    state.finalRevealed = true;
    const ok = state.final === "RIGHT";
    el.className = "final-feedback " + (ok ? "is-correct victory" : "is-incorrect");
    el.innerHTML = ok
      ? "<div class='victory-sword'>⚔</div><strong>¡Excelente! Respuesta correcta.</strong><p>RIGHT JOIN conserva todas las filas de la tabla situada a su derecha: RAZA. Las razas sin personajes también aparecen.</p>"
      : "<strong>Inténtalo nuevamente.</strong><p>PERSONAJE está primero y por tanto a la izquierda. La tabla que queremos conservar es RAZA, que está a la derecha. ¿Qué JOIN conserva ese lado?</p>";
    return;
  }
});
document.getElementById("contrast-toggle").addEventListener("click", () => document.body.classList.toggle("high-contrast"));
document.getElementById("fullscreen-toggle").addEventListener("click", async () => {
  try {
    if (!document.fullscreenElement) await document.documentElement.requestFullscreen();
    else await document.exitFullscreen();
  } catch { toast("Pantalla completa no disponible en este navegador."); }
});
show("inicio");