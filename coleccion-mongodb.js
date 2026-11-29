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