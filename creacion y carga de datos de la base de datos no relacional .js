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
                "correo electronico": {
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
                "New Field": {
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
                    }
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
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




db.createCollection("registro_emociones", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "registro_emociones",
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
                            "id_avance": {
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