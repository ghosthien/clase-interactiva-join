export const factions = [
  { id: 1, nombre: "Alianza", capital: "Ventormenta", lider: "Consejo de la Alianza" },
  { id: 2, nombre: "Horda", capital: "Orgrimmar", lider: "Consejo de la Horda" },
  { id: 3, nombre: "Neutral", capital: "Dalaran", lider: "Consejo de Kirin Tor" }
];

export const razas = [
  { id: 1, nombre: "Humano", faccion: 1, continente: "Reinos del Este", rasgo: "Versatilidad" },
  { id: 2, nombre: "Orco", faccion: 2, continente: "Kalimdor", rasgo: "Resistencia" },
  { id: 3, nombre: "Elfo nocturno", faccion: 1, continente: "Kalimdor", rasgo: "Agilidad" },
  { id: 4, nombre: "Enano", faccion: 1, continente: "Khaz Modan", rasgo: "Fortaleza" },
  { id: 5, nombre: "No-muerto", faccion: 2, continente: "Reinos del Este", rasgo: "Tenacidad" },
  { id: 6, nombre: "Tauren", faccion: 2, continente: "Kalimdor", rasgo: "Fuerza" },
  { id: 7, nombre: "Goblin", faccion: 2, continente: "Kezan", rasgo: "Ingenio" },
  { id: 8, nombre: "Pandaren", faccion: 3, continente: "Pandaria", rasgo: "Equilibrio" }
];

export const personajes = [
  { id: 101, nombre: "Aelric", clase: "Paladín", nivel: 42, servidor: "Quel'Thalas", estado: "Activo", raza: 1 },
  { id: 102, nombre: "Morgha", clase: "Guerrero", nivel: 38, servidor: "Ragnaros", estado: "Activo", raza: 2 },
  { id: 103, nombre: "Sylwen", clase: "Druida", nivel: 60, servidor: "Quel'Thalas", estado: "Activo", raza: 3 },
  { id: 104, nombre: "Bruni", clase: "Cazador", nivel: 24, servidor: "Drakkari", estado: "Activo", raza: 4 },
  { id: 105, nombre: "Vark", clase: "Chamán", nivel: 18, servidor: "Ragnaros", estado: "Activo", raza: 2 },
  { id: 106, nombre: "Nyxara", clase: "Bruja", nivel: 51, servidor: "Ragnaros", estado: "Activo", raza: 5 },
  { id: 107, nombre: "Oron", clase: "Druida", nivel: 33, servidor: "Ragnaros", estado: "Activo", raza: 6 },
  { id: 108, nombre: "Rukha", clase: "Monje", nivel: 12, servidor: "Exodar", estado: "Borrador", raza: null }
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

export function joinPersonajeRazaFaccion(tipo) {
  if (tipo === "INNER") {
    return personajes.filter(p => p.raza !== null)
      .map(p => combinar(p));
  }
  if (tipo === "LEFT") {
    return personajes.map(p => combinar(p));
  }
  return razas.flatMap(r => {
    const relacionados = personajes.filter(p => p.raza === r.id);
    return relacionados.length
      ? relacionados.map(p => combinar(p, r))
      : [combinar(null, r)];
  });
}

export const joinDefinitions = {
  INNER: {
    label: "INNER JOIN",
    meaning: "Devuelve únicamente personajes que tienen una raza relacionada y cuya raza pertenece a una facción.",
    sql: "SELECT p.nombre, p.clase, p.nivel, r.nombre AS raza, f.nombre AS faccion, f.capital\nFROM personaje AS p\nINNER JOIN raza AS r ON r.id_raza = p.id_raza\nINNER JOIN faccion AS f ON f.id_faccion = r.id_faccion;",
    result: "Solo filas con coincidencia"
  },
  LEFT: {
    label: "LEFT JOIN",
    meaning: "Conserva todos los personajes. Si el registro está en borrador y aún no tiene raza, las columnas de raza y facción aparecerán como NULL.",
    sql: "SELECT p.nombre, p.clase, p.nivel, r.nombre AS raza, f.nombre AS faccion, f.capital\nFROM personaje AS p\nLEFT JOIN raza AS r ON r.id_raza = p.id_raza\nLEFT JOIN faccion AS f ON f.id_faccion = r.id_faccion;",
    result: "Todos los personajes + coincidencias"
  },
  RIGHT: {
    label: "RIGHT JOIN",
    meaning: "Conserva todas las razas. Las que aún no tienen personajes también aparecen; los campos del personaje quedan como NULL.",
    sql: "SELECT p.nombre, p.clase, p.nivel, r.nombre AS raza, f.nombre AS faccion, f.capital\nFROM personaje AS p\nRIGHT JOIN raza AS r ON r.id_raza = p.id_raza\nLEFT JOIN faccion AS f ON f.id_faccion = r.id_faccion;",
    result: "Todas las razas + coincidencias"
  }
};