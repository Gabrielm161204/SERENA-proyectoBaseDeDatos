use("SERENA");

// =====================================================================
// CONSULTA 01
// Descripción: Obtiene los 5 registros emocionales más recientes del paciente 
// para mostrar un resumen rápido en el panel antes de la sesión.
// UH asociada: UH-01 - Panel de resumen del paciente
// =====================================================================
db.registros_emocionales
  .find({ id_paciente: NumberInt(1) },
        { _id: 0, id_registro: 1, emocion: 1, intensidad: 1, fecha_hora_registro: 1 })
  .sort({ fecha_hora_registro: -1 })
  .limit(5);

// =====================================================================
// CONSULTA 02
// Descripción: Busca los registros emocionales con intensidad mayor o igual 
// a 7 para identificar posibles focos de riesgo que requieran alerta.
// UH asociada: UH-02 - Alertas de riesgo temprano
// =====================================================================
db.registros_emocionales
  .find({ intensidad: { $gte: NumberInt(7) } },
        { _id: 0, id_registro: 1, id_paciente: 1, emocion: 1,
          intensidad: 1, fecha_hora_registro: 1 })
  .sort({ intensidad: -1, fecha_hora_registro: -1 });

// =====================================================================
// CONSULTA 03
// Descripción: Recupera los planes terapéuticos activos del paciente junto 
// con sus objetivos embebidos para que el especialista revise el progreso.
// UH asociada: UH-03 - Gestión de tareas terapéuticas
// =====================================================================
db.planes_terapeuticos
  .find({ id_paciente: NumberInt(1), estado_plan: "Activo" },
        { _id: 0, id_plan: 1, fecha_inicio: 1, estado_plan: 1, objetivos: 1 })
  .sort({ fecha_inicio: -1 });

// =====================================================================
// CONSULTA 04
// Descripción: Permite al especialista buscar a sus pacientes por apellido 
// (usando $in) para gestionar eficientemente su lista de seguimiento.
// UH asociada: UH-04 - Gestión de carga de pacientes
// =====================================================================
db.pacientes
  .find({ apellidos: { $in: ["Salazar", "Vargas"] } },
        { _id: 0, id_paciente: 1, nombres: 1, apellidos: 1,
          correo_electronico: 1, estado_cuenta: 1 })
  .sort({ apellidos: 1, nombres: 1 });

// =====================================================================
// CONSULTA 05
// Descripción: Agrupa los registros emocionales por canal (Texto, Audio) para 
// medir qué tan rápido y fácil les resulta a los pacientes registrar sus emociones.
// UH asociada: UH-08 - Registro rápido de emociones
// =====================================================================
db.registros_emocionales.aggregate([
  { $group: { _id: "$canal_registro", total: { $sum: 1 } } },
  { $sort: { total: -1 } }
]);

// =====================================================================
// CONSULTA 06
// Descripción: Busca y cuenta cuántas veces aparece un disparador específico 
// (ej. "Examenes") en los registros del paciente para identificar patrones.
// UH asociada: UH-09 - Asociación de disparadores emocionales
// =====================================================================
db.registros_emocionales.countDocuments({ "disparadores.nombre_disparador": "Examenes" });

db.registros_emocionales
  .find({ "disparadores.nombre_disparador": "Examenes" },
        { _id: 0, id_registro: 1, id_paciente: 1, emocion: 1, intensidad: 1 })
  .sort({ fecha_hora_registro: -1 });

// =====================================================================
// CONSULTA 07
// Descripción: Recupera los hábitos del paciente en un mes específico para 
// que pueda visualizar sus patrones de sueño y alimentación en el tiempo.
// UH asociada: UH-11 - Visualización de patrones de bienestar
// =====================================================================
db.habitos_diarios
  .find({ id_paciente: NumberInt(1),
          fecha_habito: { $gte: new Date("2026-11-01"), $lt: new Date("2026-12-01") } },
        { _id: 0, fecha_habito: 1, horas_sueno: 1, calidad_sueno: 1,
          comidas_realizadas: 1, minutos_actividad_fisica: 1 })
  .sort({ fecha_habito: -1 });

// =====================================================================
// CONSULTA 08
// Descripción: Usa agregación para calcular el promedio de horas de sueño 
// por paciente y filtrar a los que duermen mal, para que el sistema de IA 
// genere un resumen clínico.
// UH asociada: UH-16 - Análisis periódico y puntaje de riesgo
// =====================================================================
db.habitos_diarios.aggregate([
  { $group: {
      _id: "$id_paciente",
      promedio_horas_sueno: { $avg: "$horas_sueno" },
      total_registros: { $sum: 1 }
  }},
  { $match: { promedio_horas_sueno: { $lt: 7 } } },
  { $sort: { promedio_horas_sueno: 1 } }
]);

// =====================================================================
// CONSULTA 09
// Descripción: Consulta el subdocumento embebido para extraer los registros 
// de una emoción específica (ej. "Ansiedad") para ser procesados por la IA.
// UH asociada: UH-16 - Análisis periódico y puntaje de riesgo
// =====================================================================
db.registros_emocionales
  .find({ "emocion.nombre_emocion": "Ansiedad" },
        { _id: 0, id_registro: 1, id_paciente: 1, emocion: 1,
          intensidad: 1, fecha_hora_registro: 1 })
  .sort({ fecha_hora_registro: -1 });

// =====================================================================
// CONSULTA 10
// Descripción: Filtra los pacientes que están activos y tienen una condición 
// principal asignada, para que el especialista priorice sus casos.
// UH asociada: UH-04 - Gestión de carga de pacientes
// =====================================================================
db.pacientes
  .find({ $and: [ { estado_cuenta: "Activo" },
                  { condicion_principal: { $ne: null } } ] },
        { _id: 0, id_paciente: 1, nombres: 1, apellidos: 1, condicion_principal: 1 })
  .sort({ apellidos: 1 });