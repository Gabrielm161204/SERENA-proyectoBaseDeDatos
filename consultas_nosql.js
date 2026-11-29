use SERENA;

// CONSULTA 01: Registros emocionales con intensidad alta (>= 7).
// Teoria: find con operador de comparacion, proyeccion y ordenamiento.
db.registros_emocionales.find(
    { intensidad: { $gte: 7 } },
    { _id: 0, id_registro: 1, "paciente.nombres": 1, "paciente.apellidos": 1, "emocion.nombre": 1, intensidad: 1, fecha_hora_registro: 1 }
).sort({ intensidad: -1, fecha_hora_registro: -1 });

// CONSULTA 02: Registros negativos de un paciente (id_paciente = 1), del mas reciente al mas antiguo.
// Teoria: find con filtro sobre documentos anidados (notacion de punto).
db.registros_emocionales.find(
    { "paciente.id_paciente": 1, "emocion.categoria": "Negativa" },
    { _id: 0, id_registro: 1, "emocion.nombre": 1, intensidad: 1, nota_texto: 1, fecha_hora_registro: 1 }
).sort({ fecha_hora_registro: -1 });

// CONSULTA 03: Registros asociados al disparador "Falta de sueno" o "Examenes".
// Teoria: $in sobre un arreglo.
db.registros_emocionales.find(
    { disparadores: { $in: ["Falta de sueno", "Examenes"] } },
    { _id: 0, id_registro: 1, "paciente.apellidos": 1, disparadores: 1 }
);

// CONSULTA 04: Registros realizados con audio dentro del periodo del 18 al 22 de noviembre de 2026.
// Teoria: filtro con $and implicito, rango de fechas y existencia de campo.
db.registros_emocionales.find(
    {
        canal_registro: "Audio",
        url_audio: { $exists: true },
        fecha_hora_registro: { $gte: ISODate("2026-11-18T00:00:00Z"), $lt: ISODate("2026-11-23T00:00:00Z") }
    },
    { _id: 0, id_registro: 1, url_audio: 1, fecha_hora_registro: 1 }
);

// CONSULTA 05: Cantidad de registros por emocion.
// Teoria: aggregate con $group, $sum y $sort.
db.registros_emocionales.aggregate([
    { $group: { _id: "$emocion.nombre", total: { $sum: 1 } } },
    { $sort: { total: -1, _id: 1 } }
]);

// CONSULTA 06: Intensidad promedio por paciente, solo pacientes con promedio >= 5.
// Teoria: $group con $avg y $match posterior (equivalente a HAVING).
db.registros_emocionales.aggregate([
    { $group: {
        _id: { id_paciente: "$paciente.id_paciente", nombres: "$paciente.nombres", apellidos: "$paciente.apellidos" },
        promedio_intensidad: { $avg: "$intensidad" },
        total_registros: { $sum: 1 }
    } },
    { $match: { promedio_intensidad: { $gte: 5 } } },
    { $sort: { promedio_intensidad: -1 } }
]);

// CONSULTA 07: Disparadores mas frecuentes.
// Teoria: $unwind de arreglos, $group y $limit.
db.registros_emocionales.aggregate([
    { $unwind: "$disparadores" },
    { $group: { _id: "$disparadores", veces: { $sum: 1 } } },
    { $sort: { veces: -1, _id: 1 } },
    { $limit: 5 }
]);

// CONSULTA 08: Notificaciones no leidas por tipo.
// Teoria: $match, $group y $sort.
db.notificaciones.aggregate([
    { $match: { leida: false } },
    { $group: { _id: "$tipo_notificacion", no_leidas: { $sum: 1 } } },
    { $sort: { no_leidas: -1 } }
]);

// CONSULTA 09: Registros con intensidad mayor al promedio de su propio paciente.
// Teoria: $setWindowFields (MongoDB 5.0+) con $avg por particion.
db.registros_emocionales.aggregate([
    { $setWindowFields: {
        partitionBy: "$paciente.id_paciente",
        output: { promedio_paciente: { $avg: "$intensidad" } }
    } },
    { $match: { $expr: { $gt: ["$intensidad", "$promedio_paciente"] } } },
    { $project: { _id: 0, id_registro: 1, "paciente.nombres": 1, "paciente.apellidos": 1, intensidad: 1, promedio_paciente: 1 } },
    { $sort: { "paciente.apellidos": 1, intensidad: -1 } }
]);

// CONSULTA 10: Usuarios con accesos denegados y el total de sus notificaciones.
// Teoria: $match, $group, $lookup entre colecciones y $project.
db.auditoria_acceso.aggregate([
    { $match: { resultado: "Denegado" } },
    { $group: { _id: "$id_usuario", accesos_denegados: { $sum: 1 } } },
    { $lookup: { from: "notificaciones", localField: "_id", foreignField: "id_usuario", as: "notificaciones_usuario" } },
    { $project: { _id: 0, id_usuario: "$_id", accesos_denegados: 1, total_notificaciones: { $size: "$notificaciones_usuario" } } },
    { $sort: { id_usuario: 1 } }
]);