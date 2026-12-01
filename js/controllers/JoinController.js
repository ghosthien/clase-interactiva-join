import { render } from "../views/JoinView.js?v=20261130-mision6b";
const root = document.getElementById("app");
const state = { join: "INNER", confidence: 0, poll: null, answer: null, mission: { choice: null, justification: "", feedback: "", feedbackType: "" }, forge: { inner: { choice: null, done: false }, left: { choice: null, done: false }, right: { choice: null, done: false } } };
let current = "inicio";
const sections = ["inicio","activacion","conceptos","laboratorio","equipo","demostracion","desafio","docente"];
const labels = ["INICIO","ACTIVACIÓN","CONCEPTOS","SIMULADOR","MISIÓN EN EQUIPO","PUESTA EN COMÚN SQL","PRUEBA DE LA FORJA","GUÍA DOCENTE"];

function updateForgeProgress() {
  const solved = Object.values(state.forge).filter(item => item.done).length;
  const counter = document.getElementById("forge-progress");
  if (counter) counter.textContent = solved + " de 3 desafíos superados";
  const victory = document.getElementById("forge-victory");
  if (victory) victory.hidden = solved !== 3;
}
function restoreMissionState() {
  document.querySelectorAll("[data-mission-choice]").forEach(option =>
    option.classList.toggle("selected", option.dataset.missionChoice === state.mission.choice)
  );
  const textarea = document.getElementById("mission-justification");
  if (textarea) textarea.value = state.mission.justification;
  const feedback = document.getElementById("mission-feedback");
  if (feedback && state.mission.feedback) {
    feedback.className = "answer-feedback " + state.mission.feedbackType;
    feedback.textContent = state.mission.feedback;
  }
}

function show(section) {
  current = section;
  root.innerHTML = render(section, state);
  document.querySelectorAll("[data-section]").forEach(b => b.classList.toggle("active", b.dataset.section === section));
  document.getElementById("crumb-current").textContent = labels[sections.indexOf(section)] || "INICIO";
  const step = Math.min(6, Math.max(0, sections.indexOf(section)));
  document.getElementById("progress-fill").style.width = (step / 6 * 100) + "%";
  document.getElementById("progress-label").textContent = "Ruta " + step + " de 6";
  if (section === "desafio") restoreForgeState();
  if (section === "equipo") restoreMissionState();
}
function restoreForgeState() {
  const messages = {
    inner: "INNER JOIN devuelve únicamente filas que coinciden en las tablas relacionadas.",
    left: "LEFT JOIN conserva todos los personajes, incluido Rukha, aunque sus datos de raza sean NULL.",
    right: "RIGHT JOIN conserva todas las razas, incluidas Goblin y Pandaren, aunque no tengan personajes."
  };
  for (const key of ["inner", "left", "right"]) {
    const selected = state.forge[key].choice;
    document.querySelectorAll('[data-forge="' + key + '"]').forEach(option =>
      option.classList.toggle("selected", option.dataset.choice === selected)
    );
    const feedback = document.getElementById("forge-feedback-" + key);
    if (!feedback) continue;
    if (state.forge[key].done) {
      feedback.className = "final-feedback is-correct";
      feedback.innerHTML = "<div class='victory-sword'>⚔</div><strong>¡Correcto!</strong><p>" + messages[key] + "</p>";
    } else if (selected) {
      feedback.className = "final-feedback";
      feedback.textContent = "Alternativa seleccionada. Pulsa «Comprobar respuesta».";
    }
  }
  updateForgeProgress();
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
root.addEventListener("input", e => {
  if (e.target.id === "mission-justification") state.mission.justification = e.target.value;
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
    const ok = state.poll === "LEFT";
    el.className = "answer-feedback " + (ok ? "is-correct" : "is-incorrect");
    el.innerHTML = ok
      ? "<strong>Correcto.</strong> Debemos utilizar LEFT JOIN colocando RAZA a la izquierda de la consulta. Así aparecerán todas las razas, aunque alguna no tenga personajes relacionados. En esos casos, los datos del personaje aparecerán como NULL."
      : "<strong>Revisa tu elección.</strong> La consulta debe conservar todas las razas, incluso las que no tienen personajes. Para lograrlo, RAZA debe estar a la izquierda de LEFT JOIN.";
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

  if (b.dataset.missionChoice) {
    state.mission.choice = b.dataset.missionChoice;
    state.mission.feedback = "";
    state.mission.feedbackType = "";
    document.querySelectorAll("[data-mission-choice]").forEach(option =>
      option.classList.toggle("selected", option === b)
    );
    const feedback = document.getElementById("mission-feedback");
    feedback.className = "answer-feedback";
    feedback.textContent = "Alternativa seleccionada. Escribe una justificación y comprueba tu propuesta.";
    return;
  }
  if (b.hasAttribute("data-mission-hint")) {
    const hint = document.getElementById("mission-hint");
    hint.hidden = !hint.hidden;
    b.textContent = hint.hidden ? "Mostrar pista" : "Ocultar pista";
    return;
  }
  if (b.dataset.missionCheck !== undefined) {
    const feedback = document.getElementById("mission-feedback");
    const justification = document.getElementById("mission-justification").value.trim();
    state.mission.justification = justification;
    if (!state.mission.choice) {
      state.mission.feedbackType = "is-incorrect";
      state.mission.feedback = "Seleccionen primero un tipo de JOIN.";
    } else if (justification.length < 12) {
      state.mission.feedbackType = "";
      state.mission.feedback = "Agreguen una justificación breve antes de comprobar la propuesta.";
    } else if (state.mission.choice === "LEFT") {
      state.mission.feedbackType = "is-correct";
      state.mission.feedback = "¡Propuesta correcta! LEFT JOIN conserva todas las filas de PERSONAJE, que está a la izquierda. Si un personaje no tiene raza, sus columnas relacionadas aparecerán como NULL.";
    } else {
      state.mission.feedbackType = "is-incorrect";
      state.mission.feedback = "Revisen el requerimiento: el informe no puede perder ningún personaje. ¿Qué tipo de JOIN conserva completa la tabla PERSONAJE cuando está a la izquierda?";
    }
    feedback.className = "answer-feedback " + state.mission.feedbackType;
    feedback.textContent = state.mission.feedback;
    return;
  }
  if (b.dataset.taskHint) {
    const hint = document.getElementById("task-hint-" + b.dataset.taskHint);
    hint.hidden = !hint.hidden;
    b.textContent = hint.hidden ? "Ver pista" : "Ocultar pista";
    return;
  }
  if (b.dataset.choice && b.dataset.forge) {
    const key = b.dataset.forge;
    if (!state.forge[key]) return;
    state.forge[key].choice = b.dataset.choice;
    state.forge[key].done = false;
    const card = b.closest("[data-forge-card]");
    card.querySelectorAll("[data-forge]").forEach(option =>
      option.classList.toggle("selected", option === b)
    );
    const feedback = document.getElementById("forge-feedback-" + key);
    feedback.className = "final-feedback";
    feedback.textContent = "Alternativa seleccionada. Pulsa «Comprobar respuesta».";
    updateForgeProgress();
    return;
  }
  if (b.dataset.forgeCheck) {
    const key = b.dataset.forgeCheck;
    const selection = state.forge[key]?.choice;
    const feedback = document.getElementById("forge-feedback-" + key);
    if (!selection) {
      feedback.className = "final-feedback is-incorrect";
      feedback.textContent = "Primero selecciona una alternativa.";
      return;
    }
    const answers = {
      inner: {
        correct: "INNER",
        success: "INNER JOIN devuelve únicamente las filas que tienen coincidencia en las tablas relacionadas.",
        explanation: "Para obtener solo los registros coincidentes, utiliza INNER JOIN."
      },
      left: {
        correct: "LEFT",
        success: "LEFT JOIN conserva todas las filas de PERSONAJE, que está a la izquierda. Rukha permanece en el resultado y sus datos de raza aparecen como NULL.",
        explanation: "Como debemos conservar todos los personajes y PERSONAJE está a la izquierda, corresponde LEFT JOIN."
      },
      right: {
        correct: "RIGHT",
        success: "RIGHT JOIN conserva todas las filas de RAZA, que está a la derecha. Goblin y Pandaren aparecen aunque no tengan personajes.",
        explanation: "Como RAZA está a la derecha y necesitamos conservar todas sus filas, corresponde RIGHT JOIN."
      }
    };
    const item = answers[key];
    const ok = selection === item.correct;
    state.forge[key].done = ok;
    feedback.className = "final-feedback " + (ok ? "is-correct" : "is-incorrect");
    feedback.innerHTML = ok
      ? "<div class='victory-sword'>⚔</div><strong>¡Correcto!</strong><p>" + item.success + "</p>"
      : "<strong>Respuesta no correcta.</strong><p>" + item.explanation + " Inténtalo nuevamente.</p>";
    updateForgeProgress();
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