// SERENA - BASE NO RELACIONAL (MongoDB, mongosh). Datos ficticios solo para fines academicos.
// Colecciones: registros_emocionales, auditoria_acceso, notificaciones.
// id_usuario, id_paciente, id_sesion e id_alerta referencian filas de SQL Server (SERENA);
// la integridad entre bases la controla la aplicacion. Requiere MongoDB 5.0+ (consulta 09).

use serena_nosql;

// ---------- 1. registros_emocionales (reemplaza registro_emocional, registro_disparador, emocion, disparador) ----------
db.createCollection("registros_emocionales", {
  validator: { $jsonSchema: {
    bsonType: "object",
    required: ["id_registro", "paciente", "emocion", "intensidad", "canal_registro", "fecha_hora_registro"],
    properties: {
      id_registro: { bsonType: "int", minimum: 1 },
      paciente: {
        bsonType: "object",
        required: ["id_paciente", "nombres", "apellidos"],
        properties: {
          id_paciente: { bsonType: "int", minimum: 1 },
          nombres: { bsonType: "string" },
          apellidos: { bsonType: "string" }
        }
      },
      emocion: {
        bsonType: "object",
        required: ["nombre", "categoria"],
        properties: {
          nombre: { enum: ["Alegria", "Tristeza", "Ansiedad", "Calma", "Frustracion", "Miedo", "Esperanza"] },
          categoria: { enum: ["Positiva", "Negativa"] }
        }
      },
      intensidad: { bsonType: "int", minimum: 1, maximum: 10 },
      nota_texto: { bsonType: "string" },
      url_audio: { bsonType: "string" },
      canal_registro: { enum: ["Texto", "Audio", "Formulario"] },
      fecha_hora_registro: { bsonType: "date" },
      disparadores: { bsonType: "array", uniqueItems: true, items: { bsonType: "string" } }
    }
  }}
});

db.registros_emocionales.createIndex({ id_registro: 1 }, { unique: true });
db.registros_emocionales.createIndex({ "paciente.id_paciente": 1, fecha_hora_registro: -1 });
db.registros_emocionales.createIndex({ disparadores: 1 });

const P = { 1: ["Ana", "Salazar"], 2: ["Gabriel", "Vargas"], 3: ["Lucia", "Medina"], 4: ["Mateo", "Flores"], 5: ["Claudia", "Ramos"] };
const E = { 1: ["Alegria", "Positiva"], 2: ["Tristeza", "Negativa"], 3: ["Ansiedad", "Negativa"], 4: ["Calma", "Positiva"],
            5: ["Frustracion", "Negativa"], 6: ["Miedo", "Negativa"], 7: ["Esperanza", "Positiva"] };
// [id_registro, id_paciente, id_emocion, intensidad, nota, canal, fecha (hora de Lima), disparadores]
const R = [
  [1, 1, 3, 7, "Preocupacion por evaluaciones de clase", "Texto", "2026-11-07T19:20:00", ["Examenes"]],
  [2, 1, 5, 6, "Dificultad para organizar actividades", "Texto", "2026-11-10T21:00:00", ["Examenes"]],
  [3, 1, 4, 4, "Me senti mas tranquilo despues de descansar", "Texto", "2026-11-15T18:40:00", []],
  [4, 1, 3, 8, "Tuve un dia de tension y pedi apoyo", "Texto", "2026-11-22T20:15:00", ["Examenes"]],
  [5, 2, 6, 6, "Inseguridad antes de una presentacion", "Texto", "2026-11-09T08:05:00", ["Relaciones sociales"]],
  [6, 2, 7, 5, "Confianza al finalizar la actividad", "Texto", "2026-11-16T20:05:00", ["Relaciones sociales"]],
  [7, 2, 1, 7, "Disfrute la reunion con mis amistades", "Texto", "2026-11-24T19:00:00", []],
  [8, 3, 2, 5, "Me costo conciliar el sueno", "Texto", "2026-11-12T07:40:00", ["Falta de descanso"]],
  [9, 3, 3, 6, "Preocupacion por una semana ocupada", "Texto", "2026-11-18T22:10:00", ["Falta de descanso"]],
  [10, 3, 4, 5, "Practique un ejercicio de respiracion", "Audio", "2026-11-23T21:20:00", ["Falta de descanso"]],
  [11, 4, 5, 7, "Muchos pendientes del trabajo", "Texto", "2026-11-13T18:30:00", ["Carga laboral"]],
  [12, 4, 3, 6, "Tension despues de una reunion", "Texto", "2026-11-19T20:45:00", ["Carga laboral"]],
  [13, 4, 7, 5, "La organizacion semanal me ayudo", "Texto", "2026-11-26T19:20:00", []],
  [14, 5, 2, 6, "Hoy me senti desanimada", "Texto", "2026-11-15T13:10:00", ["Conflictos familiares"]],
  [15, 5, 3, 8, "Busque apoyo luego de una situacion dificil", "Texto", "2026-11-21T17:30:00", ["Conflictos familiares"]],
  [16, 5, 4, 5, "Pude descansar y recuperar calma", "Texto", "2026-11-25T18:00:00", ["Falta de descanso"]],
  [17, 5, 1, 6, "Tuve una experiencia positiva hoy", "Texto", "2026-11-26T21:00:00", []]
];
db.registros_emocionales.insertMany(R.map(r => {
  const d = {
    id_registro: NumberInt(r[0]),
    paciente: { id_paciente: NumberInt(r[1]), nombres: P[r[1]][0], apellidos: P[r[1]][1] },
    emocion: { nombre: E[r[2]][0], categoria: E[r[2]][1] },
    intensidad: NumberInt(r[3]),
    nota_texto: r[4],
    canal_registro: r[5],
    fecha_hora_registro: new Date(r[6] + "-05:00"),
    disparadores: r[7]
  };
  if (r[0] === 10) d.url_audio = "https://example.com/audio/registro10.mp3";
  return d;
}));

// ---------- 2. auditoria_acceso (reemplaza la tabla SQL del mismo nombre) ----------
db.createCollection("auditoria_acceso", {
  validator: { $jsonSchema: {
    bsonType: "object",
    required: ["id_usuario", "accion", "fecha_hora", "resultado"],
    properties: {
      id_usuario: { bsonType: "int", minimum: 1 },
      accion: { bsonType: "string" },
      entidad_afectada: { bsonType: "string" },
      fecha_hora: { bsonType: "date" },
      resultado: { enum: ["Exito", "Error"] },
      detalle: { bsonType: "object" }
    }
  }}
});
db.auditoria_acceso.createIndex({ id_usuario: 1, fecha_hora: -1 });

// [id_usuario, accion, entidad_afectada, fecha (hora de Lima), resultado]
const A = [
  [1, "Inicio de sesion", "usuario", "2026-11-26T08:10:00", "Exito"],
  [1, "Consulta de reportes", "analisis_ia", "2026-11-26T08:20:00", "Exito"],
  [2, "Inicio de sesion", "usuario", "2026-11-22T19:50:00", "Exito"],
  [2, "Crear registro", "registro_emocional", "2026-11-22T20:15:00", "Exito"],
  [3, "Inicio de sesion", "usuario", "2026-11-24T18:50:00", "Exito"],
  [4, "Consultar recurso", "recurso_apoyo", "2026-11-25T20:50:00", "Exito"],
  [5, "Actualizar tarea", "tarea_terapeutica", "2026-11-20T17:35:00", "Exito"],
  [6, "Crear registro", "registro_emocional", "2026-11-26T21:00:00", "Exito"],
  [7, "Consultar alerta", "alerta_riesgo", "2026-11-23T10:45:00", "Exito"],
  [8, "Consultar alerta", "alerta_riesgo", "2026-11-24T12:00:00", "Exito"],
  [9, "Consultar alerta", "alerta_riesgo", "2026-11-22T08:00:00", "Exito"],
  [3, "Inicio de sesion", "usuario", "2026-11-26T23:00:00", "Error"]
];
db.auditoria_acceso.insertMany(A.map(a => {
  const d = {
    id_usuario: NumberInt(a[0]),
    accion: a[1],
    entidad_afectada: a[2],
    fecha_hora: new Date(a[3] + "-05:00"),
    resultado: a[4]
  };
  if (a[4] === "Error") d.detalle = { motivo: "Credenciales invalidas" };
  return d;
}));

// ---------- 3. notificaciones (reemplaza la tabla SQL notificacion) ----------
db.createCollection("notificaciones", {
  validator: { $jsonSchema: {
    bsonType: "object",
    required: ["id_usuario", "tipo_notificacion", "titulo", "mensaje", "fecha_envio"],
    properties: {
      id_usuario: { bsonType: "int", minimum: 1 },
      tipo_notificacion: { enum: ["Recordatorio", "Tarea", "Recurso", "Alerta", "Sistema"] },
      titulo: { bsonType: "string", maxLength: 150 },
      mensaje: { bsonType: "string" },
      fecha_envio: { bsonType: "date" },
      leida: { bsonType: "bool" },
      referencia: { bsonType: "object" }
    }
  }}
});
db.notificaciones.createIndex({ id_usuario: 1, fecha_envio: -1 });

// [id_usuario, tipo, titulo, mensaje, fecha (hora de Lima), leida]
const N = [
  [2, "Recordatorio", "Sesion programada", "Recuerda tu proxima sesion", "2026-11-26T09:00:00", false],
  [3, "Tarea", "Actividad completada", "Se registro el cierre de una actividad", "2026-11-24T09:30:00", true],
  [4, "Recordatorio", "Sesion programada", "Tu proxima sesion se acerca", "2026-11-27T08:00:00", false],
  [5, "Recurso", "Recurso recomendado", "Tienes un recurso nuevo disponible", "2026-11-25T14:00:00", false],
  [6, "Recurso", "Ejercicio de apoyo", "Se compartio un ejercicio de bienestar", "2026-11-23T13:00:00", true],
  [7, "Alerta", "Seguimiento pendiente", "Revisa el caso asignado en el panel", "2026-11-23T07:20:00", true],
  [8, "Alerta", "Seguimiento preventivo", "Tienes una alerta para evaluar", "2026-11-24T07:20:00", false],
  [9, "Alerta", "Atencion requerida", "Revisa la alerta pendiente", "2026-11-22T07:20:00", false],
  [1, "Sistema", "Carga de prueba", "Se preparo el entorno academico", "2026-11-26T08:30:00", true]
];
db.notificaciones.insertMany(N.map(n => ({
  id_usuario: NumberInt(n[0]),
  tipo_notificacion: n[1],
  titulo: n[2],
  mensaje: n[3],
  fecha_envio: new Date(n[4] + "-05:00"),
  leida: n[5]
})));

// ---------- CONSULTAS ----------

// Consulta 07 (antes en SQL): registros con intensidad >= 7
db.registros_emocionales.find(
  { intensidad: { $gte: 7 } },
  { _id: 0, id_registro: 1, paciente: 1, "emocion.nombre": 1, intensidad: 1, canal_registro: 1, fecha_hora_registro: 1 }
).sort({ intensidad: -1, fecha_hora_registro: -1 });

// Consulta 09 (antes en SQL): registros cuya intensidad supera el promedio de su paciente
db.registros_emocionales.aggregate([
  { $setWindowFields: { partitionBy: "$paciente.id_paciente", output: { promedio: { $avg: "$intensidad" } } } },
  { $match: { $expr: { $gt: ["$intensidad", "$promedio"] } } },
  { $project: { _id: 0, id_registro: 1, paciente: 1, intensidad: 1, promedio: 1, fecha_hora_registro: 1 } },
  { $sort: { intensidad: -1, fecha_hora_registro: -1 } }
]);

// Disparadores mas frecuentes (aprovecha el arreglo embebido)
db.registros_emocionales.aggregate([
  { $unwind: "$disparadores" },
  { $group: { _id: "$disparadores", total: { $sum: 1 }, intensidad_prom: { $avg: "$intensidad" } } },
  { $sort: { total: -1 } }
]);

// Intentos de acceso fallidos
db.auditoria_acceso.find({ resultado: "Error" });

// Acciones mas frecuentes en la auditoria
db.auditoria_acceso.aggregate([
  { $group: { _id: "$accion", total: { $sum: 1 } } },
  { $sort: { total: -1 } }
]);

// Notificaciones no leidas por tipo
db.notificaciones.aggregate([
  { $match: { leida: false } },
  { $group: { _id: "$tipo_notificacion", pendientes: { $sum: 1 } } }
]);
