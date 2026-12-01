use SERENA;

db.createCollection("pacientes", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "pacientes",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "id_paciente": {
                    "bsonType": "int"
                },
                "id_usuario": {
                    "bsonType": "int"
                },
                "nombres": {
                    "bsonType": "string"
                },
                "apellidos": {
                    "bsonType": "string"
                },
                "correo_electronico": {
                    "bsonType": "string"
                },
                "telefono": {
                    "bsonType": "string"
                },
                "fecha_nacimiento": {
                    "bsonType": "date"
                },
                "sexo": {
                    "bsonType": "string"
                },
                "distrito": {
                    "bsonType": "string"
                },
                "sistema_operativo": {
                    "bsonType": "string"
                },
                "condicion_principal": {
                    "bsonType": "string"
                },
                "estado_cuenta": {
                    "bsonType": "string"
                },
                "registros_recientes": {
                    "bsonType": "array",
                    "additionalItems": true,
                    "items": {
                        "bsonType": "object",
                        "properties": {
                            "id_registro": {
                                "bsonType": "int"
                            },
                            "emocion": {
                                "bsonType": "string"
                            },
                            "intensidad": {
                                "bsonType": "int"
                            },
                            "fecha_hora_registro": {
                                "bsonType": "date"
                            }
                        },
                        "additionalProperties": false
                    },
                    "maxItems": 2
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});

db.pacientes.createIndex({
    "id_paciente": 1
},
{
    "name": "idx_pacientes_id_paciente",
    "unique": true
});




db.createCollection("habitos_diarios", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "habitos_diarios",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "id_habito": {
                    "bsonType": "int"
                },
                "id_paciente": {
                    "bsonType": "int"
                },
                "fecha_habito": {
                    "bsonType": "date"
                },
                "horas_sueno": {
                    "bsonType": "double"
                },
                "calidad_sueno": {
                    "bsonType": "int"
                },
                "comidas_realizadas": {
                    "bsonType": "int"
                },
                "minutos_actividad_fisica": {
                    "bsonType": "int"
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});

db.habitos_diarios.createIndex({
    "id_habito": 1
},
{
    "name": "idx_hab_id",
    "unique": true
});

db.habitos_diarios.createIndex({
    "id_paciente": 1,
    "fecha_habito": -1
},
{
    "name": "idx_hab_paciente_fecha"
});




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
                "id_registro": {
                    "bsonType": "int"
                },
                "id_paciente": {
                    "bsonType": "int"
                },
                "emocion": {
                    "bsonType": "object",
                    "properties": {
                        "id_emocion": {
                            "bsonType": "int"
                        },
                        "nombre_emocion": {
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
                        "bsonType": "object",
                        "properties": {
                            "id_disparador": {
                                "bsonType": "int"
                            },
                            "nombre_disparador": {
                                "bsonType": "string"
                            }
                        },
                        "additionalProperties": false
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
    "id_registro": 1
},
{
    "name": "idx_reg_id",
    "unique": true
});

db.registros_emocionales.createIndex({
    "id_paciente": 1,
    "fecha_hora_registro": -1
},
{
    "name": "idx_reg_paciente_fecha"
});

db.registros_emocionales.createIndex({
    "emocion.nombre_emocion": 1
},
{
    "name": "idx_reg_emocion"
});

db.registros_emocionales.createIndex({
    "disparadores.nombre_disparador": 1
},
{
    "name": "idx_reg_disparadores"
});




db.createCollection("planes_terapeuticos", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "planes_terapeuticos",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "id_plan": {
                    "bsonType": "int"
                },
                "id_vinculo": {
                    "bsonType": "int"
                },
                "id_paciente": {
                    "bsonType": "int"
                },
                "fecha_inicio": {
                    "bsonType": "date"
                },
                "fecha_fin": {
                    "bsonType": "date"
                },
                "descripcion": {
                    "bsonType": "string"
                },
                "estado_plan": {
                    "bsonType": "string"
                },
                "objetivos": {
                    "bsonType": "array",
                    "additionalItems": true,
                    "items": {
                        "bsonType": "object",
                        "properties": {
                            "id_objetivo": {
                                "bsonType": "int"
                            },
                            "titulo": {
                                "bsonType": "string"
                            },
                            "descripcion": {
                                "bsonType": "string"
                            },
                            "fecha_objetivo": {
                                "bsonType": "date"
                            },
                            "estado_objetivo": {
                                "bsonType": "string"
                            },
                            "avances": {
                                "bsonType": "array",
                                "additionalItems": true,
                                "items": {
                                    "bsonType": "object",
                                    "properties": {
                                        "id_avance": {
                                            "bsonType": "int"
                                        },
                                        "fecha_registro": {
                                            "bsonType": "date"
                                        },
                                        "porcentaje_avance": {
                                            "bsonType": "double"
                                        },
                                        "observaciones": {
                                            "bsonType": "string"
                                        }
                                    },
                                    "additionalProperties": false
                                }
                            }
                        },
                        "additionalProperties": false
                    }
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});

db.planes_terapeuticos.createIndex({
    "id_plan": 1
},
{
    "name": "idx_plan_id",
    "unique": true
});

db.planes_terapeuticos.createIndex({
    "id_paciente": 1,
    "estado_plan": 1
},
{
    "name": "idx_plan_paciente_estado"
});



use("SERENA");
// ═══════════════════════════════════════════════════════
// 1. PACIENTES (5 documentos, derivados de paciente + usuario)
// ═══════════════════════════════════════════════════════
db.pacientes.insertMany([
  {
    id_paciente: NumberInt(1),
    id_usuario: NumberInt(2),
    nombres: "Ana",
    apellidos: "Salazar",
    correo_electronico: "ana.salazar@example.com",
    telefono: "900000002",
    fecha_nacimiento: new Date("2002-03-18"),
    sexo: "Femenino",
    distrito: "Miraflores",
    sistema_operativo: "Android",
    condicion_principal: "Estres academico",
    estado_cuenta: "Activo",
    registros_recientes: [
      { id_registro: NumberInt(4), emocion: "Ansiedad", intensidad: NumberInt(8), fecha_hora_registro: new Date("2026-11-22T20:15:00Z") },
      { id_registro: NumberInt(3), emocion: "Calma", intensidad: NumberInt(4), fecha_hora_registro: new Date("2026-11-15T18:40:00Z") }
    ]
  },
  {
    id_paciente: NumberInt(2),
    id_usuario: NumberInt(3),
    nombres: "Gabriel",
    apellidos: "Vargas",
    correo_electronico: "gabriel.vargas@example.com",
    telefono: "900000003",
    fecha_nacimiento: new Date("1999-07-09"),
    sexo: "Masculino",
    distrito: "San Miguel",
    sistema_operativo: "Windows",
    condicion_principal: "Ansiedad situacional",
    estado_cuenta: "Activo",
    registros_recientes: [
      { id_registro: NumberInt(7), emocion: "Alegria", intensidad: NumberInt(7), fecha_hora_registro: new Date("2026-11-24T19:00:00Z") },
      { id_registro: NumberInt(6), emocion: "Esperanza", intensidad: NumberInt(5), fecha_hora_registro: new Date("2026-11-16T20:05:00Z") }
    ]
  },
  {
    id_paciente: NumberInt(3),
    id_usuario: NumberInt(4),
    nombres: "Lucia",
    apellidos: "Medina",
    correo_electronico: "lucia.medina@example.com",
    telefono: "900000004",
    fecha_nacimiento: new Date("2001-01-25"),
    sexo: "Femenino",
    distrito: "Surco",
    sistema_operativo: "iOS",
    condicion_principal: "Dificultades de sueno",
    estado_cuenta: "Activo",
    registros_recientes: [
      { id_registro: NumberInt(10), emocion: "Calma", intensidad: NumberInt(5), fecha_hora_registro: new Date("2026-11-23T21:20:00Z") },
      { id_registro: NumberInt(9), emocion: "Ansiedad", intensidad: NumberInt(6), fecha_hora_registro: new Date("2026-11-18T22:10:00Z") }
    ]
  },
  {
    id_paciente: NumberInt(4),
    id_usuario: NumberInt(5),
    nombres: "Mateo",
    apellidos: "Flores",
    correo_electronico: "mateo.flores@example.com",
    telefono: "900000005",
    fecha_nacimiento: new Date("1997-09-12"),
    sexo: "Masculino",
    distrito: "Pueblo Libre",
    sistema_operativo: "Android",
    condicion_principal: "Estres laboral",
    estado_cuenta: "Activo",
    registros_recientes: [
      { id_registro: NumberInt(13), emocion: "Esperanza", intensidad: NumberInt(5), fecha_hora_registro: new Date("2026-11-26T19:20:00Z") },
      { id_registro: NumberInt(12), emocion: "Ansiedad", intensidad: NumberInt(6), fecha_hora_registro: new Date("2026-11-19T20:45:00Z") }
    ]
  },
  {
    id_paciente: NumberInt(5),
    id_usuario: NumberInt(6),
    nombres: "Claudia",
    apellidos: "Ramos",
    correo_electronico: "claudia.ramos@example.com",
    telefono: "900000006",
    fecha_nacimiento: new Date("2003-05-30"),
    sexo: "Femenino",
    distrito: "Jesus Maria",
    sistema_operativo: "iOS",
    condicion_principal: "Manejo emocional",
    estado_cuenta: "Activo",
    registros_recientes: [
      { id_registro: NumberInt(17), emocion: "Alegria", intensidad: NumberInt(6), fecha_hora_registro: new Date("2026-11-26T21:00:00Z") },
      { id_registro: NumberInt(16), emocion: "Calma", intensidad: NumberInt(5), fecha_hora_registro: new Date("2026-11-25T18:00:00Z") }
    ]
  }
]);

// ═══════════════════════════════════════════════════════
// 2. REGISTROS_EMOCIONALES (17 documentos, con emocion y disparadores embebidos)
// ═══════════════════════════════════════════════════════
db.registros_emocionales.insertMany([
  { id_registro: NumberInt(1), id_paciente: NumberInt(1),
    emocion: { id_emocion: NumberInt(3), nombre_emocion: "Ansiedad", categoria: "Negativa" },
    intensidad: NumberInt(7), nota_texto: "Preocupacion por evaluaciones de clase",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-07T19:20:00Z"),
    disparadores: [{ id_disparador: NumberInt(1), nombre_disparador: "Examenes" }] },
    
  { id_registro: NumberInt(2), id_paciente: NumberInt(1),
    emocion: { id_emocion: NumberInt(5), nombre_emocion: "Frustracion", categoria: "Negativa" },
    intensidad: NumberInt(6), nota_texto: "Dificultad para organizar actividades",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-10T21:00:00Z"),
    disparadores: [{ id_disparador: NumberInt(1), nombre_disparador: "Examenes" }] },
    
  { id_registro: NumberInt(3), id_paciente: NumberInt(1),
    emocion: { id_emocion: NumberInt(4), nombre_emocion: "Calma", categoria: "Positiva" },
    intensidad: NumberInt(4), nota_texto: "Me senti mas tranquilo despues de descansar",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-15T18:40:00Z"), 
    disparadores: [] },
    
  { id_registro: NumberInt(4), id_paciente: NumberInt(1),
    emocion: { id_emocion: NumberInt(3), nombre_emocion: "Ansiedad", categoria: "Negativa" },
    intensidad: NumberInt(8), nota_texto: "Tuve un dia de tension y pedi apoyo",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-22T20:15:00Z"),
    disparadores: [{ id_disparador: NumberInt(1), nombre_disparador: "Examenes" }] },
    
  { id_registro: NumberInt(5), id_paciente: NumberInt(2),
    emocion: { id_emocion: NumberInt(6), nombre_emocion: "Miedo", categoria: "Negativa" },
    intensidad: NumberInt(6), nota_texto: "Inseguridad antes de una presentacion",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-09T08:05:00Z"),
    disparadores: [{ id_disparador: NumberInt(5), nombre_disparador: "Relaciones sociales" }] },
    
  { id_registro: NumberInt(6), id_paciente: NumberInt(2),
    emocion: { id_emocion: NumberInt(7), nombre_emocion: "Esperanza", categoria: "Positiva" },
    intensidad: NumberInt(5), nota_texto: "Confianza al finalizar la actividad",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-16T20:05:00Z"),
    disparadores: [{ id_disparador: NumberInt(5), nombre_disparador: "Relaciones sociales" }] },
    
  { id_registro: NumberInt(7), id_paciente: NumberInt(2),
    emocion: { id_emocion: NumberInt(1), nombre_emocion: "Alegria", categoria: "Positiva" },
    intensidad: NumberInt(7), nota_texto: "Disfrute la reunion con mis amistades",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-24T19:00:00Z"), 
    disparadores: [] },
    
  { id_registro: NumberInt(8), id_paciente: NumberInt(3),
    emocion: { id_emocion: NumberInt(2), nombre_emocion: "Tristeza", categoria: "Negativa" },
    intensidad: NumberInt(5), nota_texto: "Me costo conciliar el sueno",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-12T07:40:00Z"),
    disparadores: [{ id_disparador: NumberInt(4), nombre_disparador: "Falta de descanso" }] },
    
  { id_registro: NumberInt(9), id_paciente: NumberInt(3),
    emocion: { id_emocion: NumberInt(3), nombre_emocion: "Ansiedad", categoria: "Negativa" },
    intensidad: NumberInt(6), nota_texto: "Preocupacion por una semana ocupada",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-18T22:10:00Z"),
    disparadores: [{ id_disparador: NumberInt(4), nombre_disparador: "Falta de descanso" }] },
    
  { id_registro: NumberInt(10), id_paciente: NumberInt(3),
    emocion: { id_emocion: NumberInt(4), nombre_emocion: "Calma", categoria: "Positiva" },
    intensidad: NumberInt(5), nota_texto: "Practique un ejercicio de respiracion",
    url_audio: "https://example.com/audio/registro10.mp3",
    canal_registro: "Audio", fecha_hora_registro: new Date("2026-11-23T21:20:00Z"),
    disparadores: [{ id_disparador: NumberInt(4), nombre_disparador: "Falta de descanso" }] },
    
  { id_registro: NumberInt(11), id_paciente: NumberInt(4),
    emocion: { id_emocion: NumberInt(5), nombre_emocion: "Frustracion", categoria: "Negativa" },
    intensidad: NumberInt(7), nota_texto: "Muchos pendientes del trabajo",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-13T18:30:00Z"),
    disparadores: [{ id_disparador: NumberInt(2), nombre_disparador: "Carga laboral" }] },
    
  { id_registro: NumberInt(12), id_paciente: NumberInt(4),
    emocion: { id_emocion: NumberInt(3), nombre_emocion: "Ansiedad", categoria: "Negativa" },
    intensidad: NumberInt(6), nota_texto: "Tension despues de una reunion",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-19T20:45:00Z"),
    disparadores: [{ id_disparador: NumberInt(2), nombre_disparador: "Carga laboral" }] },
    
  { id_registro: NumberInt(13), id_paciente: NumberInt(4),
    emocion: { id_emocion: NumberInt(7), nombre_emocion: "Esperanza", categoria: "Positiva" },
    intensidad: NumberInt(5), nota_texto: "La organizacion semanal me ayudo",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-26T19:20:00Z"), 
    disparadores: [] },
    
  { id_registro: NumberInt(14), id_paciente: NumberInt(5),
    emocion: { id_emocion: NumberInt(2), nombre_emocion: "Tristeza", categoria: "Negativa" },
    intensidad: NumberInt(6), nota_texto: "Hoy me senti desanimada",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-15T13:10:00Z"),
    disparadores: [{ id_disparador: NumberInt(3), nombre_disparador: "Conflictos familiares" }] },
    
  { id_registro: NumberInt(15), id_paciente: NumberInt(5),
    emocion: { id_emocion: NumberInt(3), nombre_emocion: "Ansiedad", categoria: "Negativa" },
    intensidad: NumberInt(8), nota_texto: "Busque apoyo luego de una situacion dificil",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-21T17:30:00Z"),
    disparadores: [{ id_disparador: NumberInt(3), nombre_disparador: "Conflictos familiares" }] },
    
  { id_registro: NumberInt(16), id_paciente: NumberInt(5),
    emocion: { id_emocion: NumberInt(4), nombre_emocion: "Calma", categoria: "Positiva" },
    intensidad: NumberInt(5), nota_texto: "Pude descansar y recuperar calma",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-25T18:00:00Z"),
    disparadores: [{ id_disparador: NumberInt(4), nombre_disparador: "Falta de descanso" }] },
    
  { id_registro: NumberInt(17), id_paciente: NumberInt(5),
    emocion: { id_emocion: NumberInt(1), nombre_emocion: "Alegria", categoria: "Positiva" },
    intensidad: NumberInt(6), nota_texto: "Tuve una experiencia positiva hoy",
    canal_registro: "Texto", fecha_hora_registro: new Date("2026-11-26T21:00:00Z"), 
    disparadores: [] }
]);

// ═══════════════════════════════════════════════════════
// 3. HABITOS_DIARIOS (13 documentos)
// ═══════════════════════════════════════════════════════
db.habitos_diarios.insertMany([
  { id_habito: NumberInt(1),  id_paciente: NumberInt(1), fecha_habito: new Date("2026-11-20"), horas_sueno: 6.50, calidad_sueno: NumberInt(3), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(20) },
  { id_habito: NumberInt(2),  id_paciente: NumberInt(1), fecha_habito: new Date("2026-11-21"), horas_sueno: 7.00, calidad_sueno: NumberInt(4), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(30) },
  { id_habito: NumberInt(3),  id_paciente: NumberInt(1), fecha_habito: new Date("2026-11-22"), horas_sueno: 5.50, calidad_sueno: NumberInt(2), comidas_realizadas: NumberInt(2), minutos_actividad_fisica: NumberInt(0)  },
  { id_habito: NumberInt(4),  id_paciente: NumberInt(2), fecha_habito: new Date("2026-11-20"), horas_sueno: 7.50, calidad_sueno: NumberInt(4), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(25) },
  { id_habito: NumberInt(5),  id_paciente: NumberInt(2), fecha_habito: new Date("2026-11-24"), horas_sueno: 8.00, calidad_sueno: NumberInt(5), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(35) },
  { id_habito: NumberInt(6),  id_paciente: NumberInt(3), fecha_habito: new Date("2026-11-18"), horas_sueno: 5.00, calidad_sueno: NumberInt(2), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(10) },
  { id_habito: NumberInt(7),  id_paciente: NumberInt(3), fecha_habito: new Date("2026-11-23"), horas_sueno: 7.00, calidad_sueno: NumberInt(4), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(20) },
  { id_habito: NumberInt(8),  id_paciente: NumberInt(4), fecha_habito: new Date("2026-11-19"), horas_sueno: 6.00, calidad_sueno: NumberInt(3), comidas_realizadas: NumberInt(2), minutos_actividad_fisica: NumberInt(15) },
  { id_habito: NumberInt(9),  id_paciente: NumberInt(4), fecha_habito: new Date("2026-11-24"), horas_sueno: 7.00, calidad_sueno: NumberInt(4), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(30) },
  { id_habito: NumberInt(10), id_paciente: NumberInt(4), fecha_habito: new Date("2026-11-26"), horas_sueno: 7.50, calidad_sueno: NumberInt(4), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(40) },
  { id_habito: NumberInt(11), id_paciente: NumberInt(5), fecha_habito: new Date("2026-11-21"), horas_sueno: 6.00, calidad_sueno: NumberInt(2), comidas_realizadas: NumberInt(2), minutos_actividad_fisica: NumberInt(5)  },
  { id_habito: NumberInt(12), id_paciente: NumberInt(5), fecha_habito: new Date("2026-11-25"), horas_sueno: 7.00, calidad_sueno: NumberInt(4), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(20) },
  { id_habito: NumberInt(13), id_paciente: NumberInt(5), fecha_habito: new Date("2026-11-26"), horas_sueno: 8.00, calidad_sueno: NumberInt(5), comidas_realizadas: NumberInt(3), minutos_actividad_fisica: NumberInt(30) }
]);

// ═══════════════════════════════════════════════════════
// 4. PLANES_TERAPEUTICOS (6 documentos con objetivos y avances embebidos)
// ═══════════════════════════════════════════════════════
db.planes_terapeuticos.insertMany([
  { id_plan: NumberInt(1), id_vinculo: NumberInt(1), id_paciente: NumberInt(1),
    fecha_inicio: new Date("2026-11-02"), descripcion: "Plan de seguimiento de estres y registro emocional",
    estado_plan: "Activo",
    objetivos: [
      { id_objetivo: NumberInt(1), titulo: "Identificar disparadores", descripcion: "Registrar situaciones relacionadas con tension",
        fecha_objetivo: new Date("2026-12-01"), estado_objetivo: "En progreso",
        avances: [
          { id_avance: NumberInt(1), fecha_registro: new Date("2026-11-15T18:00:00Z"), porcentaje_avance: 35.00, observaciones: "Inicio del reconocimiento de disparadores" },
          { id_avance: NumberInt(2), fecha_registro: new Date("2026-11-24T18:00:00Z"), porcentaje_avance: 65.00, observaciones: "Mayor frecuencia de registros" }
        ]},
      { id_objetivo: NumberInt(2), titulo: "Practicar respiracion", descripcion: "Realizar una practica de respiracion diaria",
        fecha_objetivo: new Date("2026-12-10"), estado_objetivo: "En progreso",
        avances: [
          { id_avance: NumberInt(3), fecha_registro: new Date("2026-11-24T18:10:00Z"), porcentaje_avance: 40.00, observaciones: "Practicas de respiracion parciales" }
        ]}
    ]},
  { id_plan: NumberInt(2), id_vinculo: NumberInt(2), id_paciente: NumberInt(2),
    fecha_inicio: new Date("2026-11-04"), descripcion: "Plan de organizacion y autocuidado",
    estado_plan: "Activo",
    objetivos: [
      { id_objetivo: NumberInt(3), titulo: "Organizar actividades", descripcion: "Definir prioridades semanales",
        fecha_objetivo: new Date("2026-11-25"), estado_objetivo: "Completado",
        avances: [{ id_avance: NumberInt(4), fecha_registro: new Date("2026-11-24T19:00:00Z"), porcentaje_avance: 100.00, observaciones: "Actividad alcanzada" }] },
      { id_objetivo: NumberInt(4), titulo: "Mantener autocuidado", descripcion: "Reservar tiempo para descanso personal",
        fecha_objetivo: new Date("2026-12-10"), estado_objetivo: "En progreso",
        avances: [{ id_avance: NumberInt(5), fecha_registro: new Date("2026-11-25T19:15:00Z"), porcentaje_avance: 50.00, observaciones: "En progreso" }] }
    ]},
  { id_plan: NumberInt(3), id_vinculo: NumberInt(3), id_paciente: NumberInt(3),
    fecha_inicio: new Date("2026-11-06"), descripcion: "Plan de habitos de descanso",
    estado_plan: "Activo",
    objetivos: [
      { id_objetivo: NumberInt(5), titulo: "Mejorar descanso", descripcion: "Mantener una rutina de sueno",
        fecha_objetivo: new Date("2026-12-15"), estado_objetivo: "En progreso",
        avances: [{ id_avance: NumberInt(6), fecha_registro: new Date("2026-11-23T20:00:00Z"), porcentaje_avance: 45.00, observaciones: "Se implemento una rutina inicial" }] }
    ]},
  { id_plan: NumberInt(4), id_vinculo: NumberInt(4), id_paciente: NumberInt(4),
    fecha_inicio: new Date("2026-11-07"), descripcion: "Plan de equilibrio entre actividad y descanso",
    estado_plan: "Activo",
    objetivos: [
      { id_objetivo: NumberInt(6), titulo: "Incorporar pausas", descripcion: "Realizar pausas durante la jornada",
        fecha_objetivo: new Date("2026-11-21"), estado_objetivo: "Completado",
        avances: [{ id_avance: NumberInt(7), fecha_registro: new Date("2026-11-20T18:30:00Z"), porcentaje_avance: 100.00, observaciones: "Pausas incorporadas" }] }
    ]},
  { id_plan: NumberInt(5), id_vinculo: NumberInt(5), id_paciente: NumberInt(5),
    fecha_inicio: new Date("2026-11-08"), descripcion: "Plan de regulacion emocional",
    estado_plan: "Activo",
    objetivos: [
      { id_objetivo: NumberInt(7), titulo: "Reconocer emociones", descripcion: "Identificar y describir emociones",
        fecha_objetivo: new Date("2026-12-05"), estado_objetivo: "En progreso",
        avances: [{ id_avance: NumberInt(8), fecha_registro: new Date("2026-11-25T17:30:00Z"), porcentaje_avance: 55.00, observaciones: "Registro emocional frecuente" }] },
      { id_objetivo: NumberInt(8), titulo: "Usar apoyos", descripcion: "Utilizar recursos de calma cuando se necesite",
        fecha_objetivo: new Date("2026-12-15"), estado_objetivo: "Pendiente",
        avances: [{ id_avance: NumberInt(9), fecha_registro: new Date("2026-11-26T17:45:00Z"), porcentaje_avance: 20.00, observaciones: "Se compartieron recursos de apoyo" }] }
    ]},
  { id_plan: NumberInt(6), id_vinculo: NumberInt(6), id_paciente: NumberInt(1),
    fecha_inicio: new Date("2026-09-20"), fecha_fin: new Date("2026-10-15"),
    descripcion: "Plan previo de seguimiento",
    estado_plan: "Finalizado",
    objetivos: [
      { id_objetivo: NumberInt(9), titulo: "Reflexionar sobre avances", descripcion: "Cerrar el proceso anterior",
        fecha_objetivo: new Date("2026-10-15"), estado_objetivo: "Completado",
        avances: [{ id_avance: NumberInt(10), fecha_registro: new Date("2026-10-14T14:30:00Z"), porcentaje_avance: 100.00, observaciones: "Cierre del objetivo" }] }
    ]}
]);

print("✓ Carga de datos completada: 5 pacientes, 17 registros emocionales, 13 hábitos diarios, 6 planes terapéuticos.");