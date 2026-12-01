use("SERENA");

// ═══════════════════════════════════════════════════════
// CONSULTA 01 — Panel: últimos 5 registros del paciente 1
// Índice: idx_reg_paciente_fecha
// ═══════════════════════════════════════════════════════
db.registros_emocionales
  .find({ id_paciente: NumberInt(1) },
        { _id: 0, id_registro: 1, emocion: 1, intensidad: 1, fecha_hora_registro: 1 })
  .sort({ fecha_hora_registro: -1 })
  .limit(5);

// ═══════════════════════════════════════════════════════
// CONSULTA 02 — Hábitos del paciente 1 en noviembre 2026
// Índice: idx_hab_paciente_fecha
// ═══════════════════════════════════════════════════════
db.habitos_diarios
  .find({ id_paciente: NumberInt(1),
          fecha_habito: { $gte: new Date("2026-11-01"), $lt: new Date("2026-12-01") } },
        { _id: 0, fecha_habito: 1, horas_sueno: 1, calidad_sueno: 1,
          comidas_realizadas: 1, minutos_actividad_fisica: 1 })
  .sort({ fecha_habito: -1 });

// ═══════════════════════════════════════════════════════
// CONSULTA 03 — Planes activos del paciente 1
// Índice: idx_plan_paciente_estado
// ═══════════════════════════════════════════════════════
db.planes_terapeuticos
  .find({ id_paciente: NumberInt(1), estado_plan: "Activo" },
        { _id: 0, id_plan: 1, fecha_inicio: 1, estado_plan: 1, objetivos: 1 })
  .sort({ fecha_inicio: -1 });

// ═══════════════════════════════════════════════════════
// CONSULTA 04 — Registros con emoción "Ansiedad"
// Índice: idx_reg_emocion
// ═══════════════════════════════════════════════════════
db.registros_emocionales
  .find({ "emocion.nombre_emocion": "Ansiedad" },
        { _id: 0, id_registro: 1, id_paciente: 1, emocion: 1,
          intensidad: 1, fecha_hora_registro: 1 })
  .sort({ fecha_hora_registro: -1 });

// ═══════════════════════════════════════════════════════
// CONSULTA 05 — Registros con disparador "Examenes"
// Índice: idx_reg_disparadores (multikey)
// ═══════════════════════════════════════════════════════
db.registros_emocionales.countDocuments({ "disparadores.nombre_disparador": "Examenes" });

db.registros_emocionales
  .find({ "disparadores.nombre_disparador": "Examenes" },
        { _id: 0, id_registro: 1, id_paciente: 1, emocion: 1, intensidad: 1 })
  .sort({ fecha_hora_registro: -1 });

// ═══════════════════════════════════════════════════════
// CONSULTA 06 — Búsqueda de pacientes por apellido
// Índice: idx_pacientes_nombre
// ═══════════════════════════════════════════════════════
db.pacientes
  .find({ apellidos: { $in: ["Salazar", "Vargas"] } },
        { _id: 0, id_paciente: 1, nombres: 1, apellidos: 1,
          correo_electronico: 1, estado_cuenta: 1 })
  .sort({ apellidos: 1, nombres: 1 });

// ═══════════════════════════════════════════════════════
// CONSULTA 07 — Promedio de sueño por paciente < 7h
// ═══════════════════════════════════════════════════════
db.habitos_diarios.aggregate([
  { $group: {
      _id: "$id_paciente",
      promedio_horas_sueno: { $avg: "$horas_sueno" },
      total_registros: { $sum: 1 }
  }},
  { $match: { promedio_horas_sueno: { $lt: 7 } } },
  { $sort: { promedio_horas_sueno: 1 } }
]);

// ═══════════════════════════════════════════════════════
// CONSULTA 08 — Registros con intensidad >= 7
// ═══════════════════════════════════════════════════════
db.registros_emocionales
  .find({ intensidad: { $gte: NumberInt(7) } },
        { _id: 0, id_registro: 1, id_paciente: 1, emocion: 1,
          intensidad: 1, fecha_hora_registro: 1 })
  .sort({ intensidad: -1, fecha_hora_registro: -1 });

// ═══════════════════════════════════════════════════════
// CONSULTA 09 — Conteo de registros por canal
// ═══════════════════════════════════════════════════════
db.registros_emocionales.aggregate([
  { $group: { _id: "$canal_registro", total: { $sum: 1 } } },
  { $sort: { total: -1 } }
]);

// ═══════════════════════════════════════════════════════
// CONSULTA 10 — Pacientes activos con condición registrada
// ═══════════════════════════════════════════════════════
db.pacientes
  .find({ $and: [ { estado_cuenta: "Activo" },
                  { condicion_principal: { $ne: null } } ] },
        { _id: 0, id_paciente: 1, nombres: 1, apellidos: 1, condicion_principal: 1 })
  .sort({ apellidos: 1 });