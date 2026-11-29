// SERENA - BASE NO RELACIONAL (MongoDB, mongosh). Datos ficticios solo para fines academicos.
// Colecciones: registros_emocionales, auditoria_acceso, notificaciones.
// id_usuario, id_paciente, id_sesion e id_alerta referencian filas de SQL Server (SERENA);
// la integridad entre bases la controla la aplicacion. Requiere MongoDB 5.0+ (consulta 09).

use SERENA;

db.createCollection("registros_emocionales", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "registros_emocionales",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "id_registros_emocionales": {
                    "bsonType": "objectId"
                },
                "id_registro": {
                    "bsonType": "int"
                },
                "paciente": {
                    "bsonType": "object",
                    "properties": {
                        "id_paciente": {
                            "bsonType": "int"
                        },
                        "nombres": {
                            "bsonType": "string"
                        },
                        "apellidos": {
                            "bsonType": "string"
                        }
                    },
                    "additionalProperties": false
                },
                "emocion": {
                    "bsonType": "object",
                    "properties": {
                        "nombre": {
                            "bsonType": "string"
                        },
                        "categoria": {
                            "bsonType": "string"
                        }
                    },
                    "additionalProperties": false
                },
                "intensidad": {
                    "bsonType": "int"
                },
                "nota_texto": {
                    "bsonType": "string"
                },
                "url_audio": {
                    "bsonType": "string"
                },
                "canal_registro": {
                    "bsonType": "string"
                },
                "fecha_hora_registro": {
                    "bsonType": "date"
                },
                "disparadores": {
                    "bsonType": "array",
                    "additionalItems": true,
                    "items": {
                        "bsonType": "string"
                    }
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});

db.registros_emocionales.createIndex({
    "paciente.id_paciente": 1
},
{
    "name": "idx_registro_paciente"
});

db.registros_emocionales.createIndex({
    "id_registro": 1
},
{
    "name": "idx_registro_id",
    "unique": true
});

db.registros_emocionales.createIndex({
    "fecha_hora_registro": -1
},
{
    "name": "idx_registro_fecha"
});




db.createCollection("auditoria_acceso", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "auditoria_acceso",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "id_auditoria_acceso": {
                    "bsonType": "objectId"
                },
                "id_usuario": {
                    "bsonType": "int"
                },
                "accion": {
                    "bsonType": "string"
                },
                "entidad_afectada": {
                    "bsonType": "string"
                },
                "fecha_hora": {
                    "bsonType": "date"
                },
                "resultado": {
                    "bsonType": "string"
                },
                "detalle": {
                    "bsonType": "object",
                    "additionalProperties": false
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});

db.auditoria_acceso.createIndex({
    "id_usuario": 1
},
{
    "name": "idx_auditoria_usuario"
});

db.auditoria_acceso.createIndex({
    "fecha_hora": -1
},
{
    "name": "idx_auditoria_fecha"
});




db.createCollection("notificaciones", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "notificaciones",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "id_notificaciones": {
                    "bsonType": "objectId"
                },
                "id_usuario": {
                    "bsonType": "int"
                },
                "tipo_notificacion": {
                    "bsonType": "string"
                },
                "titulo": {
                    "bsonType": "string"
                },
                "mensaje": {
                    "bsonType": "string"
                },
                "fecha_envio": {
                    "bsonType": "date"
                },
                "leida": {
                    "bsonType": "bool"
                },
                "referencia": {
                    "bsonType": "object",
                    "additionalProperties": false
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});

db.notificaciones.createIndex({
    "id_usuario": 1,
    "leida": 1
},
{
    "name": "idx_notificacion_usuario_leida"
});

db.notificaciones.createIndex({
    "fecha_envio": -1
},
{
    "name": "idx_notificacion_fecha"
});

// 2. CARGA DE DATOS
// registros_emocionales (16 documentos)
db.registros_emocionales.insertMany([
    { id_registro: NumberInt(1), paciente: { id_paciente: NumberInt(1), nombres: "Ana", apellidos: "Salazar" }, emocion: { nombre: "Ansiedad", categoria: "Negativa" }, intensidad: NumberInt(6), nota_texto: "Muchos pendientes de la universidad", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-18T21:00:00Z"), disparadores: ["Examenes", "Falta de sueno"] },
    { id_registro: NumberInt(2), paciente: { id_paciente: NumberInt(1), nombres: "Ana", apellidos: "Salazar" }, emocion: { nombre: "Cansancio", categoria: "Negativa" }, intensidad: NumberInt(5), nota_texto: "Dormi poco y me costo concentrarme", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-19T22:10:00Z"), disparadores: ["Falta de sueno"] },
    { id_registro: NumberInt(3), paciente: { id_paciente: NumberInt(1), nombres: "Ana", apellidos: "Salazar" }, emocion: { nombre: "Calma", categoria: "Positiva" }, intensidad: NumberInt(3), nota_texto: "Practique la respiracion guiada", url_audio: "https://example.com/audios/registro-3.mp3", canal_registro: "Audio", fecha_hora_registro: ISODate("2026-11-20T19:30:00Z"), disparadores: [] },
    { id_registro: NumberInt(4), paciente: { id_paciente: NumberInt(1), nombres: "Ana", apellidos: "Salazar" }, emocion: { nombre: "Tension", categoria: "Negativa" }, intensidad: NumberInt(7), nota_texto: "Sentia mucha presion y pedi apoyo profesional", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-22T20:15:00Z"), disparadores: ["Examenes", "Conflicto familiar"] },
    { id_registro: NumberInt(5), paciente: { id_paciente: NumberInt(1), nombres: "Ana", apellidos: "Salazar" }, emocion: { nombre: "Alegria", categoria: "Positiva" }, intensidad: NumberInt(4), nota_texto: "Termine una tarea importante", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-25T18:00:00Z"), disparadores: ["Logro academico"] },
    { id_registro: NumberInt(6), paciente: { id_paciente: NumberInt(2), nombres: "Gabriel", apellidos: "Vargas" }, emocion: { nombre: "Frustracion", categoria: "Negativa" }, intensidad: NumberInt(5), nota_texto: "El trabajo en grupo no avanzo", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-19T20:00:00Z"), disparadores: ["Trabajo en grupo"] },
    { id_registro: NumberInt(7), paciente: { id_paciente: NumberInt(2), nombres: "Gabriel", apellidos: "Vargas" }, emocion: { nombre: "Calma", categoria: "Positiva" }, intensidad: NumberInt(4), nota_texto: "Salir a caminar ayudo", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-21T18:30:00Z"), disparadores: ["Actividad fisica"] },
    { id_registro: NumberInt(8), paciente: { id_paciente: NumberInt(2), nombres: "Gabriel", apellidos: "Vargas" }, emocion: { nombre: "Alegria", categoria: "Positiva" }, intensidad: NumberInt(6), nota_texto: "Buen dia con amigos", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-24T21:00:00Z"), disparadores: ["Vida social"] },
    { id_registro: NumberInt(9), paciente: { id_paciente: NumberInt(3), nombres: "Lucia", apellidos: "Medina" }, emocion: { nombre: "Tristeza", categoria: "Negativa" }, intensidad: NumberInt(5), nota_texto: "Dia de bajo animo y poco descanso", url_audio: "https://example.com/audios/registro-9.mp3", canal_registro: "Audio", fecha_hora_registro: ISODate("2026-11-18T22:15:00Z"), disparadores: ["Falta de sueno"] },
    { id_registro: NumberInt(10), paciente: { id_paciente: NumberInt(3), nombres: "Lucia", apellidos: "Medina" }, emocion: { nombre: "Cansancio", categoria: "Negativa" }, intensidad: NumberInt(4), nota_texto: "Cuesta mantener el horario de descanso", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-21T23:00:00Z"), disparadores: ["Falta de sueno"] },
    { id_registro: NumberInt(11), paciente: { id_paciente: NumberInt(3), nombres: "Lucia", apellidos: "Medina" }, emocion: { nombre: "Calma", categoria: "Positiva" }, intensidad: NumberInt(3), nota_texto: "Use el recurso de habitos de descanso", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-23T21:30:00Z"), disparadores: [] },
    { id_registro: NumberInt(12), paciente: { id_paciente: NumberInt(4), nombres: "Mateo", apellidos: "Flores" }, emocion: { nombre: "Estres", categoria: "Negativa" }, intensidad: NumberInt(6), nota_texto: "Jornada laboral muy cargada", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-19T19:00:00Z"), disparadores: ["Carga laboral"] },
    { id_registro: NumberInt(13), paciente: { id_paciente: NumberInt(4), nombres: "Mateo", apellidos: "Flores" }, emocion: { nombre: "Gratitud", categoria: "Positiva" }, intensidad: NumberInt(4), nota_texto: "Pausas activas me ayudaron", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-24T18:00:00Z"), disparadores: ["Actividad fisica"] },
    { id_registro: NumberInt(14), paciente: { id_paciente: NumberInt(4), nombres: "Mateo", apellidos: "Flores" }, emocion: { nombre: "Alegria", categoria: "Positiva" }, intensidad: NumberInt(5), nota_texto: "Cerre pendientes del trabajo", canal_registro: "Texto", fecha_hora_registro: ISODate("2026-11-26T19:00:00Z"), disparadores: ["Logro laboral"] },
    { id_registro: NumberInt(15), paciente: { id_paciente: NumberInt(5), nombres: "Claudia", apellidos: "Ramos" }, emocion: { nombre: "Tension", categoria: "Negativa" }, intensidad: NumberInt(8), nota_texto: "Mucho malestar, solicite seguimiento", url_audio: "https://example.com/audios/registro-15.mp3", canal_registro: "Audio", fecha_hora_registro: ISODate("2026-11-21T17:45:00Z"), disparadores: ["Conflicto familiar", "Carga academica"] },
    { id_registro: NumberInt(16), paciente: { id_paciente: NumberInt(5), nombres: "Claudia", apellidos: "Ramos" }, emocion: { nombre: "Calma", categoria: "Positiva" }, intensidad: NumberInt(4), nota_texto: "Escuche el audio de calma", url_audio: "https://example.com/audios/registro-16.mp3", canal_registro: "Audio", fecha_hora_registro: ISODate("2026-11-25T19:30:00Z"), disparadores: [] }
]);

// auditoria_acceso (10 documentos)
db.auditoria_acceso.insertMany([
    { id_usuario: NumberInt(1), accion: "Inicio de sesion", entidad_afectada: "usuario", fecha_hora: ISODate("2026-11-20T08:00:00Z"), resultado: "Exitoso", detalle: {"ip": "10.0.0.1"} },
    { id_usuario: NumberInt(2), accion: "Consulta de registros", entidad_afectada: "registros_emocionales", fecha_hora: ISODate("2026-11-20T09:10:00Z"), resultado: "Exitoso", detalle: {"id_paciente": 1} },
    { id_usuario: NumberInt(3), accion: "Inicio de sesion", entidad_afectada: "usuario", fecha_hora: ISODate("2026-11-21T09:00:00Z"), resultado: "Denegado", detalle: {"motivo": "Clave incorrecta"} },
    { id_usuario: NumberInt(7), accion: "Consulta de registros", entidad_afectada: "registros_emocionales", fecha_hora: ISODate("2026-11-22T09:20:00Z"), resultado: "Exitoso", detalle: {"id_paciente": 1} },
    { id_usuario: NumberInt(8), accion: "Actualizacion de plan", entidad_afectada: "plan_terapeutico", fecha_hora: ISODate("2026-11-23T11:05:00Z"), resultado: "Exitoso", detalle: {"id_plan": 1} },
    { id_usuario: NumberInt(9), accion: "Consulta de alertas", entidad_afectada: "alerta_riesgo", fecha_hora: ISODate("2026-11-22T08:10:00Z"), resultado: "Exitoso", detalle: {"id_alerta": 3} },
    { id_usuario: NumberInt(2), accion: "Inicio de sesion", entidad_afectada: "usuario", fecha_hora: ISODate("2026-11-24T07:50:00Z"), resultado: "Exitoso", detalle: {"ip": "10.0.0.2"} },
    { id_usuario: NumberInt(4), accion: "Inicio de sesion", entidad_afectada: "usuario", fecha_hora: ISODate("2026-11-25T07:45:00Z"), resultado: "Exitoso", detalle: {"ip": "10.0.0.3"} },
    { id_usuario: NumberInt(5), accion: "Acceso a recursos", entidad_afectada: "recurso_apoyo", fecha_hora: ISODate("2026-11-25T19:00:00Z"), resultado: "Exitoso", detalle: {"id_recurso": 6} },
    { id_usuario: NumberInt(1), accion: "Exportacion de datos", entidad_afectada: "usuario", fecha_hora: ISODate("2026-11-26T10:00:00Z"), resultado: "Denegado", detalle: {"motivo": "Permiso insuficiente"} }
]);

// notificaciones (9 documentos)
db.notificaciones.insertMany([
    { id_usuario: NumberInt(2), tipo_notificacion: "Recordatorio", titulo: "Registro diario", mensaje: "Recuerda registrar tus emociones de hoy", fecha_envio: ISODate("2026-11-26T20:00:00Z"), leida: false, referencia: {"tipo": "registro"} },
    { id_usuario: NumberInt(3), tipo_notificacion: "Tarea", titulo: "Tarea pendiente", mensaje: "Tienes una tarea con fecha limite proxima", fecha_envio: ISODate("2026-11-26T09:00:00Z"), leida: false, referencia: {"id_tarea": 2} },
    { id_usuario: NumberInt(4), tipo_notificacion: "Recordatorio", titulo: "Sesion programada", mensaje: "Tu sesion es el 30 de noviembre", fecha_envio: ISODate("2026-11-27T08:00:00Z"), leida: true, referencia: {"id_sesion": 7} },
    { id_usuario: NumberInt(5), tipo_notificacion: "Recurso", titulo: "Nuevo recurso", mensaje: "Se recomendo el recurso Diario emocional", fecha_envio: ISODate("2026-11-16T08:05:00Z"), leida: true, referencia: {"id_recurso": 5} },
    { id_usuario: NumberInt(6), tipo_notificacion: "Recurso", titulo: "Nuevo recurso", mensaje: "Se recomendo el recurso Tecnicas de calma", fecha_envio: ISODate("2026-11-22T09:35:00Z"), leida: false, referencia: {"id_recurso": 6} },
    { id_usuario: NumberInt(7), tipo_notificacion: "Alerta", titulo: "Alerta pendiente", mensaje: "Hay una alerta de seguimiento prioritario", fecha_envio: ISODate("2026-11-22T07:20:00Z"), leida: true, referencia: {"id_alerta": 3} },
    { id_usuario: NumberInt(8), tipo_notificacion: "Alerta", titulo: "Alerta en seguimiento", mensaje: "Revisar patron de descanso", fecha_envio: ISODate("2026-11-24T07:20:00Z"), leida: true, referencia: {"id_alerta": 2} },
    { id_usuario: NumberInt(9), tipo_notificacion: "Alerta", titulo: "Alerta pendiente", mensaje: "Alerta pendiente de atencion", fecha_envio: ISODate("2026-11-22T07:25:00Z"), leida: false, referencia: {"id_alerta": 3} },
    { id_usuario: NumberInt(1), tipo_notificacion: "Sistema", titulo: "Politica de datos", mensaje: "Politica de datos version 1.0 vigente", fecha_envio: ISODate("2026-11-01T08:00:00Z"), leida: true, referencia: {"version": "1.0"} }
]);

// 3. VERIFICACION
print("registros_emocionales: " + db.registros_emocionales.countDocuments());
print("auditoria_acceso: " + db.auditoria_acceso.countDocuments());
print("notificaciones: " + db.notificaciones.countDocuments());