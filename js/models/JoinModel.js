export const factions = [
  { id: 1, nombre: "Alianza", capital: "Ventormenta", lider: "Alto rey" },
  { id: 2, nombre: "Horda", capital: "Orgrimmar", lider: "Jefe de guerra" },
  { id: 3, nombre: "Neutral", capital: "Dalaran", lider: "Consejo" }
];

export const razas = [
  { id: 1, nombre: "Humano", faccion: 1, continente: "Reinos del Este", esperanza: "Versátil" },
  { id: 2, nombre: "Orco", faccion: 2, continente: "Kalimdor", esperanza: "Resistente" },
  { id: 3, nombre: "Elfo nocturno", faccion: 1, continente: "Kalimdor", esperanza: "Ágil" },
  { id: 4, nombre: "Enano", faccion: 1, continente: "Khaz Modan", esperanza: "Resistente" },
  { id: 5, nombre: "No-muerto", faccion: 2, continente: "Reinos del Este", esperanza: "Tenaz" },
  { id: 6, nombre: "Tauren", faccion: 2, continente: "Kalimdor", esperanza: "Fuerte" },
  { id: 7, nombre: "Goblin", faccion: 2, continente: "Kezan", esperanza: "Ingenioso" },
  { id: 8, nombre: "Pandaren", faccion: 3, continente: "Pandaria", esperanza: "Equilibrado" }
];

export const personajes = [
  { id: 101, nombre: "Aelric", nivel: 42, clase: "Paladín", servidor: "Quel'Thalas", raza: 1 },
  { id: 102, nombre: "Morgha", nivel: 38, clase: "Guerrero", servidor: "Ragnaros", raza: 2 },
  { id: 103, nombre: "Sylwen", nivel: 60, clase: "Druida", servidor: "Quel'Thalas", raza: 3 },
  { id: 104, nombre: "Bruni", nivel: 24, clase: "Cazador", servidor: "Drakkari", raza: 4 },
  { id: 105, nombre: "Vark", nivel: 18, clase: "Chamán", servidor: "Ragnaros", raza: 2 },
  { id: 106, nombre: "Nyxara", nivel: 51, clase: "Bruja", servidor: "Ragnaros", raza: 5 },
  { id: 107, nombre: "Oron", nivel: 33, clase: "Druida", servidor: "Ragnaros", raza: 6 },
  { id: 108, nombre: "Rukha", nivel: 12, clase: "Monje", servidor: "Exodar", raza: null }
];

export const profesiones = [
  { id: 1, nombre: "Minería" }, { id: 2, nombre: "Herrería" },
  { id: 3, nombre: "Alquimia" }, { id: 4, nombre: "Cocina" },
  { id: 5, nombre: "Encantamiento" }, { id: 6, nombre: "Pesca" }
];

export const personajeProfesion = [
  { personaje: 101, profesion: 1, nivel: 145 }, { personaje: 101, profesion: 2, nivel: 92 },
  { personaje: 102, profesion: 1, nivel: 110 }, { personaje: 103, profesion: 3, nivel: 225 },
  { personaje: 103, profesion: 6, nivel: 170 }, { personaje: 104, profesion: 2, nivel: 80 },
  { personaje: 105, profesion: 4, nivel: 65 }, { personaje: 106, profesion: 5, nivel: 190 },
  { personaje: 107, profesion: 6, nivel: 120 }
];

export function joinPersonajeRazaFaccion(tipo) {
  const base = tipo === "RIGHT" ? razas : personajes;
  if (tipo === "INNER") return personajes.filter(p => p.raza !== null).map(p => combinar(p));
  if (tipo === "LEFT") return personajes.map(p => combinar(p));
  return base.map(r => {
    const p = personajes.find(personaje => personaje.raza === r.id);
    return combinar(p || null, r);
  });
}

function combinar(personaje, razaForzada = null) {
  const raza = razaForzada || razas.find(r => r.id === personaje?.raza) || null;
  const faccion = raza ? factions.find(f => f.id === raza.faccion) : null;
  return {
    id_personaje: personaje?.id ?? null,
    personaje: personaje?.nombre ?? null,
    clase: personaje?.clase ?? null,
    nivel: personaje?.nivel ?? null,
    id_raza: raza?.id ?? null,
    raza: raza?.nombre ?? null,
    continente: raza?.continente ?? null,
    id_faccion: faccion?.id ?? null,
    faccion: faccion?.nombre ?? null,
    capital: faccion?.capital ?? null
  };
}

export const joinDefinitions = {
  INNER: {
    label: "INNER JOIN",
    meaning: "Solo devuelve personajes que tienen una raza relacionada y una facción asociada.",
    sql: "SELECT p.nombre, p.clase, r.nombre AS raza, f.nombre AS faccion\nFROM personaje AS p\nINNER JOIN raza AS r ON r.id_raza = p.id_raza\nINNER JOIN faccion AS f ON f.id_faccion = r.id_faccion;",
    left: "personaje",
    right: "raza",
    result: "Coincidencias en las relaciones"
  },
  LEFT: {
    label: "LEFT JOIN",
    meaning: "Conserva todos los personajes. Si alguno no tiene raza, los campos de raza y facción aparecen como NULL.",
    sql: "SELECT p.nombre, p.clase, r.nombre AS raza, f.nombre AS faccion\nFROM personaje AS p\nLEFT JOIN raza AS r ON r.id_raza = p.id_raza\nLEFT JOIN faccion AS f ON f.id_faccion = r.id_faccion;",
    left: "personaje",
    right: "raza",
    result: "Todos los personajes + coincidencias"
  },
  RIGHT: {
    label: "RIGHT JOIN",
    meaning: "Conserva todas las razas. Las razas sin personajes también aparecen; los datos del personaje quedan como NULL.",
    sql: "SELECT p.nombre, p.clase, r.nombre AS raza, f.nombre AS faccion\nFROM personaje AS p\nRIGHT JOIN raza AS r ON r.id_raza = p.id_raza\nLEFT JOIN faccion AS f ON f.id_faccion = r.id_faccion;",
    left: "personaje",
    right: "raza",
    result: "Todas las razas + coincidencias"
  }
};