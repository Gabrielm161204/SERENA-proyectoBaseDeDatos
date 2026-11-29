CREATE DATABASE SERENA;
GO

USE SERENA;
GO

-- 1. CREACION DE TABLAS Y DEFINICION DE RESTRICCIONES (SQL Server, 24 tablas)
-- Primero se crean las tablas padre, luego las tablas dependientes.
-- Los valores permitidos en los CHECK coinciden con los usados en 'carga de datos.sql'.
-- Las entidades registro_emocional, registro_disparador, emocion, disparador,
-- notificacion y auditoria_acceso se almacenan en MongoDB (ver coleccion-mongodb.js).

-- 01. Tabla rol
CREATE TABLE rol (
    id_rol INT IDENTITY(1,1) NOT NULL,
    nombre_rol VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    CONSTRAINT PK_rol PRIMARY KEY (id_rol),
    CONSTRAINT UQ_rol_nombre_rol UNIQUE (nombre_rol)
);
GO

-- 02. Tabla usuario
CREATE TABLE usuario (
    id_usuario INT IDENTITY(1,1) NOT NULL,
    id_rol INT NOT NULL,
    nombres VARCHAR(150) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    correo_electronico VARCHAR(150) NOT NULL,
    contrasena_hash VARCHAR(500) NOT NULL,
    telefono VARCHAR(20) NULL,
    fecha_registro DATETIME2(0) NOT NULL CONSTRAINT DF_usuario_fecha_registro DEFAULT SYSDATETIME(),
    estado_cuenta VARCHAR(30) NOT NULL CONSTRAINT DF_usuario_estado_cuenta DEFAULT 'Activo',
    CONSTRAINT PK_usuario PRIMARY KEY (id_usuario),
    CONSTRAINT UQ_usuario_correo_electronico UNIQUE (correo_electronico),
    CONSTRAINT FK_usuario_rol_id_rol FOREIGN KEY (id_rol) REFERENCES rol (id_rol),
    CONSTRAINT CK_usuario_estado_cuenta CHECK (estado_cuenta IN ('Activo','Inactivo','Suspendido','Bloqueado'))
);
GO

-- 03. Tabla paciente
CREATE TABLE paciente (
    id_paciente INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    fecha_nacimiento DATE NULL,
    sexo VARCHAR(20) NULL,
    distrito VARCHAR(150) NULL,
    sistema_operativo VARCHAR(150) NULL,
    condicion_principal VARCHAR(150) NULL,
    CONSTRAINT PK_paciente PRIMARY KEY (id_paciente),
    CONSTRAINT UQ_paciente_id_usuario UNIQUE (id_usuario),
    CONSTRAINT FK_paciente_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);
GO

-- 04. Tabla especialista
CREATE TABLE especialista (
    id_especialista INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    tipo_especialista VARCHAR(150) NULL,
    numero_colegiatura VARCHAR(150) NULL,
    centro_atencion VARCHAR(150) NULL,
    anios_experiencia INT NULL,
    CONSTRAINT PK_especialista PRIMARY KEY (id_especialista),
    CONSTRAINT UQ_especialista_id_usuario UNIQUE (id_usuario),
    CONSTRAINT UQ_especialista_numero_colegiatura UNIQUE (numero_colegiatura),
    CONSTRAINT FK_especialista_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario),
    CONSTRAINT CK_especialista_anios_experiencia CHECK (anios_experiencia IS NULL OR anios_experiencia >= 0)
);
GO

-- 05. Tabla vinculo_terapeutico
CREATE TABLE vinculo_terapeutico (
    id_vinculo INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_especialista INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    estado_vinculo VARCHAR(30) NOT NULL CONSTRAINT DF_vinculo_estado_vinculo DEFAULT 'Activo',
    frecuencia_sesion VARCHAR(150) NULL,
    CONSTRAINT PK_vinculo_terapeutico PRIMARY KEY (id_vinculo),
    CONSTRAINT FK_vinculo_terapeutico_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_vinculo_terapeutico_especialista_id_especialista FOREIGN KEY (id_especialista) REFERENCES especialista (id_especialista),
    CONSTRAINT CK_vinculo_estado_vinculo CHECK (estado_vinculo IN ('Activo','Finalizado','Pausado')),
    CONSTRAINT CK_vinculo_fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);
GO

-- Un solo vinculo abierto por paciente y especialista
CREATE UNIQUE INDEX UX_vinculo_abierto
    ON vinculo_terapeutico (id_paciente, id_especialista)
    WHERE fecha_fin IS NULL;
GO

-- 06. Tabla sesion_terapeutica
CREATE TABLE sesion_terapeutica (
    id_sesion INT IDENTITY(1,1) NOT NULL,
    id_vinculo INT NOT NULL,
    fecha_hora_sesion DATETIME2(0) NOT NULL,
    duracion_minutos INT NULL,
    modalidad VARCHAR(30) NULL,
    estado_sesion VARCHAR(30) NOT NULL,
    observaciones_clinicas VARCHAR(MAX) NULL,
    CONSTRAINT PK_sesion_terapeutica PRIMARY KEY (id_sesion),
    CONSTRAINT FK_sesion_terapeutica_vinculo_terapeutico_id_vinculo FOREIGN KEY (id_vinculo) REFERENCES vinculo_terapeutico (id_vinculo),
    CONSTRAINT CK_sesion_duracion_minutos CHECK (duracion_minutos IS NULL OR duracion_minutos > 0),
    CONSTRAINT CK_sesion_modalidad CHECK (modalidad IS NULL OR modalidad IN ('Presencial','Virtual')),
    CONSTRAINT CK_sesion_estado_sesion CHECK (estado_sesion IN ('Programada','Realizada','Cancelada','Reprogramada'))
);
GO

-- 07. Tabla habito_diario
CREATE TABLE habito_diario (
    id_habito INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    fecha_habito DATE NOT NULL,
    horas_sueno DECIMAL(10,2) NULL,
    calidad_sueno INT NULL,
    comidas_realizadas INT NULL,
    minutos_actividad_fisica INT NULL,
    CONSTRAINT PK_habito_diario PRIMARY KEY (id_habito),
    CONSTRAINT UQ_habito_diario_paciente_fecha UNIQUE (id_paciente, fecha_habito),
    CONSTRAINT FK_habito_diario_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT CK_habito_diario_horas_sueno CHECK (horas_sueno IS NULL OR horas_sueno BETWEEN 0 AND 24),
    CONSTRAINT CK_habito_diario_calidad_sueno CHECK (calidad_sueno IS NULL OR calidad_sueno BETWEEN 1 AND 5),
    CONSTRAINT CK_habito_diario_comidas CHECK (comidas_realizadas IS NULL OR comidas_realizadas BETWEEN 0 AND 10),
    CONSTRAINT CK_habito_diario_actividad CHECK (minutos_actividad_fisica IS NULL OR minutos_actividad_fisica >= 0)
);
GO

-- 08. Tabla tarea_terapeutica
CREATE TABLE tarea_terapeutica (
    id_tarea INT IDENTITY(1,1) NOT NULL,
    id_vinculo INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    fecha_asignacion DATE NOT NULL,
    fecha_limite DATE NULL,
    estado_tarea VARCHAR(30) NOT NULL CONSTRAINT DF_tarea_estado_tarea DEFAULT 'Pendiente',
    fecha_completado DATE NULL,
    comentario_paciente VARCHAR(MAX) NULL,
    CONSTRAINT PK_tarea_terapeutica PRIMARY KEY (id_tarea),
    CONSTRAINT FK_tarea_terapeutica_vinculo_terapeutico_id_vinculo FOREIGN KEY (id_vinculo) REFERENCES vinculo_terapeutico (id_vinculo),
    CONSTRAINT CK_tarea_estado_tarea CHECK (estado_tarea IN ('Pendiente','En progreso','Completada','Vencida')),
    CONSTRAINT CK_tarea_fecha_limite CHECK (fecha_limite IS NULL OR fecha_limite >= fecha_asignacion)
);
GO

-- 09. Tabla analisis_ia
CREATE TABLE analisis_ia (
    id_analisis INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    fecha_analisis DATETIME2(0) NOT NULL CONSTRAINT DF_analisis_ia_fecha DEFAULT SYSDATETIME(),
    periodo_inicio DATETIME2(0) NOT NULL,
    periodo_fin DATETIME2(0) NOT NULL,
    puntaje_riesgo DECIMAL(10,2) NOT NULL,
    nivel_riesgo VARCHAR(20) NOT NULL,
    patron_detectado VARCHAR(MAX) NULL,
    resumen_clinico VARCHAR(MAX) NULL,
    version_modelo VARCHAR(150) NOT NULL,
    CONSTRAINT PK_analisis_ia PRIMARY KEY (id_analisis),
    CONSTRAINT FK_analisis_ia_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT CK_analisis_ia_puntaje CHECK (puntaje_riesgo BETWEEN 0 AND 100),
    CONSTRAINT CK_analisis_ia_nivel CHECK (nivel_riesgo IN ('Bajo','Medio','Alto','Critico')),
    CONSTRAINT CK_analisis_ia_periodo CHECK (periodo_fin >= periodo_inicio)
);
GO

-- 10. Tabla alerta_riesgo
CREATE TABLE alerta_riesgo (
    id_alerta INT IDENTITY(1,1) NOT NULL,
    id_analisis INT NOT NULL,
    id_especialista INT NULL,
    tipo_alerta VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NOT NULL,
    fecha_generacion DATETIME2(0) NOT NULL CONSTRAINT DF_alerta_riesgo_fecha DEFAULT SYSDATETIME(),
    estado_alerta VARCHAR(30) NOT NULL CONSTRAINT DF_alerta_riesgo_estado DEFAULT 'Pendiente',
    fecha_atencion DATETIME2(0) NULL,
    CONSTRAINT PK_alerta_riesgo PRIMARY KEY (id_alerta),
    CONSTRAINT FK_alerta_riesgo_analisis_ia_id_analisis FOREIGN KEY (id_analisis) REFERENCES analisis_ia (id_analisis),
    CONSTRAINT FK_alerta_riesgo_especialista_id_especialista FOREIGN KEY (id_especialista) REFERENCES especialista (id_especialista),
    CONSTRAINT CK_alerta_riesgo_estado CHECK (estado_alerta IN ('Pendiente','En seguimiento','Atendida','Descartada')),
    CONSTRAINT CK_alerta_riesgo_fecha_atencion CHECK (fecha_atencion IS NULL OR fecha_atencion >= fecha_generacion)
);
GO

-- 11. Tabla recurso_apoyo
CREATE TABLE recurso_apoyo (
    id_recurso INT IDENTITY(1,1) NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    tipo_recurso VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    url_contenido VARCHAR(500) NOT NULL,
    duracion_minutos INT NULL,
    CONSTRAINT PK_recurso_apoyo PRIMARY KEY (id_recurso),
    CONSTRAINT CK_recurso_apoyo_duracion CHECK (duracion_minutos IS NULL OR duracion_minutos > 0)
);
GO

-- 12. Tabla recomendacion_recurso
CREATE TABLE recomendacion_recurso (
    id_recomendacion INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_recurso INT NOT NULL,
    id_alerta INT NULL,
    id_especialista INT NULL,
    origen VARCHAR(150) NOT NULL,
    fecha_recomendacion DATETIME2(0) NOT NULL CONSTRAINT DF_recomendacion_recurso_fecha DEFAULT SYSDATETIME(),
    CONSTRAINT PK_recomendacion_recurso PRIMARY KEY (id_recomendacion),
    CONSTRAINT FK_recomendacion_recurso_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_recomendacion_recurso_recurso_apoyo_id_recurso FOREIGN KEY (id_recurso) REFERENCES recurso_apoyo (id_recurso),
    CONSTRAINT FK_recomendacion_recurso_alerta_riesgo_id_alerta FOREIGN KEY (id_alerta) REFERENCES alerta_riesgo (id_alerta),
    CONSTRAINT FK_recomendacion_recurso_especialista_id_especialista FOREIGN KEY (id_especialista) REFERENCES especialista (id_especialista)
);
GO

-- 13. Tabla consentimiento_datos
CREATE TABLE consentimiento_datos (
    id_consentimiento INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    tipo_consentimiento VARCHAR(150) NOT NULL,
    version_politica VARCHAR(150) NOT NULL,
    fecha_aceptacion DATETIME2(0) NOT NULL CONSTRAINT DF_consentimiento_fecha_aceptacion DEFAULT SYSDATETIME(),
    fecha_revocacion DATETIME2(0) NULL,
    CONSTRAINT PK_consentimiento_datos PRIMARY KEY (id_consentimiento),
    CONSTRAINT UQ_consentimiento_usuario_tipo_version UNIQUE (id_usuario, tipo_consentimiento, version_politica),
    CONSTRAINT FK_consentimiento_datos_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario),
    CONSTRAINT CK_consentimiento_fecha_revocacion CHECK (fecha_revocacion IS NULL OR fecha_revocacion >= fecha_aceptacion)
);
GO

-- 14. Tabla plan_terapeutico
CREATE TABLE plan_terapeutico (
    id_plan INT IDENTITY(1,1) NOT NULL,
    id_vinculo INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    descripcion VARCHAR(MAX) NULL,
    estado_plan VARCHAR(30) NOT NULL,
    CONSTRAINT PK_plan_terapeutico PRIMARY KEY (id_plan),
    CONSTRAINT FK_plan_terapeutico_vinculo_terapeutico_id_vinculo FOREIGN KEY (id_vinculo) REFERENCES vinculo_terapeutico (id_vinculo),
    CONSTRAINT CK_plan_terapeutico_estado CHECK (estado_plan IN ('Borrador','Activo','Finalizado','Cancelado')),
    CONSTRAINT CK_plan_terapeutico_fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);
GO

-- 15. Tabla objetivo_terapeutico
CREATE TABLE objetivo_terapeutico (
    id_objetivo INT IDENTITY(1,1) NOT NULL,
    id_plan INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    fecha_objetivo DATE NULL,
    estado_objetivo VARCHAR(30) NOT NULL,
    CONSTRAINT PK_objetivo_terapeutico PRIMARY KEY (id_objetivo),
    CONSTRAINT FK_objetivo_terapeutico_plan_terapeutico_id_plan FOREIGN KEY (id_plan) REFERENCES plan_terapeutico (id_plan),
    CONSTRAINT CK_objetivo_terapeutico_estado CHECK (estado_objetivo IN ('Pendiente','En progreso','Completado','Descartado'))
);
GO

-- 16. Tabla contacto_emergencia (entidad adicional)
CREATE TABLE contacto_emergencia (
    id_contacto INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    nombre VARCHAR(150) NULL,
    parentesco VARCHAR(150) NULL,
    telefono VARCHAR(20) NULL,
    autorizado_contacto BIT NULL,
    CONSTRAINT PK_contacto_emergencia PRIMARY KEY (id_contacto),
    CONSTRAINT FK_contacto_emergencia_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente)
);
GO

-- 17. Tabla plan_seguridad (entidad adicional)
CREATE TABLE plan_seguridad (
    id_plan_seguridad INT IDENTITY(1,1) NOT NULL,
    id_vinculo INT NOT NULL,
    senales_alerta VARCHAR(MAX) NULL,
    acciones_recomendadas VARCHAR(MAX) NULL,
    fecha_actualizacion DATE NULL,
    CONSTRAINT PK_plan_seguridad PRIMARY KEY (id_plan_seguridad),
    CONSTRAINT FK_plan_seguridad_vinculo_terapeutico_id_vinculo FOREIGN KEY (id_vinculo) REFERENCES vinculo_terapeutico (id_vinculo)
);
GO

-- 18. Tabla evento_crisis (entidad adicional)
-- id_registro referencia (sin FK) al campo id_registro de la coleccion
-- registros_emocionales de MongoDB; la integridad entre bases la controla la aplicacion.
CREATE TABLE evento_crisis (
    id_crisis INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_registro INT NULL,
    fecha_crisis DATETIME2(0) NULL,
    intensidad INT NULL,
    descripcion VARCHAR(MAX) NULL,
    CONSTRAINT PK_evento_crisis PRIMARY KEY (id_crisis),
    CONSTRAINT FK_evento_crisis_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT CK_evento_crisis_intensidad CHECK (intensidad IS NULL OR intensidad BETWEEN 1 AND 10)
);
GO

-- 19. Tabla intervencion_alerta (entidad adicional)
CREATE TABLE intervencion_alerta (
    id_intervencion INT IDENTITY(1,1) NOT NULL,
    id_alerta INT NOT NULL,
    id_especialista INT NOT NULL,
    accion_realizada VARCHAR(MAX) NULL,
    fecha_intervencion DATETIME2(0) NULL,
    resultado VARCHAR(150) NULL,
    CONSTRAINT PK_intervencion_alerta PRIMARY KEY (id_intervencion),
    CONSTRAINT FK_intervencion_alerta_alerta_riesgo_id_alerta FOREIGN KEY (id_alerta) REFERENCES alerta_riesgo (id_alerta),
    CONSTRAINT FK_intervencion_alerta_especialista_id_especialista FOREIGN KEY (id_especialista) REFERENCES especialista (id_especialista)
);
GO

-- 20. Tabla evaluacion_clinica (entidad adicional)
CREATE TABLE evaluacion_clinica (
    id_evaluacion INT IDENTITY(1,1) NOT NULL,
    id_sesion INT NOT NULL,
    instrumento VARCHAR(150) NULL,
    puntuacion INT NULL,
    interpretacion VARCHAR(MAX) NULL,
    fecha_evaluacion DATE NULL,
    CONSTRAINT PK_evaluacion_clinica PRIMARY KEY (id_evaluacion),
    CONSTRAINT FK_evaluacion_clinica_sesion_terapeutica_id_sesion FOREIGN KEY (id_sesion) REFERENCES sesion_terapeutica (id_sesion),
    CONSTRAINT CK_evaluacion_clinica_puntuacion CHECK (puntuacion IS NULL OR puntuacion >= 0)
);
GO

-- 21. Tabla avance_objetivo (entidad adicional)
CREATE TABLE avance_objetivo (
    id_avance INT IDENTITY(1,1) NOT NULL,
    id_objetivo INT NOT NULL,
    fecha_registro DATETIME2(0) NULL CONSTRAINT DF_avance_objetivo_fecha DEFAULT SYSDATETIME(),
    porcentaje_avance DECIMAL(10,2) NULL,
    observaciones VARCHAR(MAX) NULL,
    CONSTRAINT PK_avance_objetivo PRIMARY KEY (id_avance),
    CONSTRAINT FK_avance_objetivo_objetivo_terapeutico_id_objetivo FOREIGN KEY (id_objetivo) REFERENCES objetivo_terapeutico (id_objetivo),
    CONSTRAINT CK_avance_objetivo_porcentaje CHECK (porcentaje_avance IS NULL OR porcentaje_avance BETWEEN 0 AND 100)
);
GO

-- 22. Tabla ejecucion_tarea (entidad adicional)
CREATE TABLE ejecucion_tarea (
    id_ejecucion INT IDENTITY(1,1) NOT NULL,
    id_tarea INT NOT NULL,
    fecha_ejecucion DATETIME2(0) NULL,
    duracion_minutos INT NULL,
    resultado VARCHAR(150) NULL,
    observaciones VARCHAR(MAX) NULL,
    CONSTRAINT PK_ejecucion_tarea PRIMARY KEY (id_ejecucion),
    CONSTRAINT FK_ejecucion_tarea_tarea_terapeutica_id_tarea FOREIGN KEY (id_tarea) REFERENCES tarea_terapeutica (id_tarea),
    CONSTRAINT CK_ejecucion_tarea_duracion CHECK (duracion_minutos IS NULL OR duracion_minutos >= 0)
);
GO

-- 23. Tabla uso_recurso (entidad adicional)
CREATE TABLE uso_recurso (
    id_uso INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_recurso INT NOT NULL,
    fecha_uso DATETIME2(0) NULL CONSTRAINT DF_uso_recurso_fecha DEFAULT SYSDATETIME(),
    duracion_minutos INT NULL,
    valoracion INT NULL,
    CONSTRAINT PK_uso_recurso PRIMARY KEY (id_uso),
    CONSTRAINT FK_uso_recurso_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_uso_recurso_recurso_apoyo_id_recurso FOREIGN KEY (id_recurso) REFERENCES recurso_apoyo (id_recurso),
    CONSTRAINT CK_uso_recurso_duracion CHECK (duracion_minutos IS NULL OR duracion_minutos >= 0),
    CONSTRAINT CK_uso_recurso_valoracion CHECK (valoracion IS NULL OR valoracion BETWEEN 1 AND 5)
);
GO

-- 24. Tabla preferencia_notificacion (entidad adicional)
CREATE TABLE preferencia_notificacion (
    id_preferencia INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    tipo_notificacion VARCHAR(150) NULL,
    canal VARCHAR(150) NULL,
    frecuencia VARCHAR(150) NULL,
    activo BIT NULL CONSTRAINT DF_preferencia_notificacion_activo DEFAULT 1,
    CONSTRAINT PK_preferencia_notificacion PRIMARY KEY (id_preferencia),
    CONSTRAINT UQ_preferencia_usuario_tipo_canal UNIQUE (id_usuario, tipo_notificacion, canal),
    CONSTRAINT FK_preferencia_notificacion_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);
GO

-- 2. INDICES SOBRE CLAVES FORANEAS Y CONSULTAS FRECUENTES
CREATE INDEX IX_usuario_id_rol ON usuario (id_rol);
CREATE INDEX IX_vinculo_id_paciente ON vinculo_terapeutico (id_paciente);
CREATE INDEX IX_vinculo_id_especialista ON vinculo_terapeutico (id_especialista);
CREATE INDEX IX_sesion_vinculo_fecha ON sesion_terapeutica (id_vinculo, fecha_hora_sesion);
CREATE INDEX IX_tarea_id_vinculo ON tarea_terapeutica (id_vinculo);
CREATE INDEX IX_analisis_paciente_fecha ON analisis_ia (id_paciente, fecha_analisis DESC);
CREATE INDEX IX_alerta_id_analisis ON alerta_riesgo (id_analisis);
CREATE INDEX IX_alerta_estado ON alerta_riesgo (estado_alerta) INCLUDE (id_especialista);
CREATE INDEX IX_recomendacion_id_paciente ON recomendacion_recurso (id_paciente);
CREATE INDEX IX_recomendacion_id_recurso ON recomendacion_recurso (id_recurso);
CREATE INDEX IX_plan_id_vinculo ON plan_terapeutico (id_vinculo);
CREATE INDEX IX_objetivo_id_plan ON objetivo_terapeutico (id_plan);
CREATE INDEX IX_evento_crisis_paciente ON evento_crisis (id_paciente);
GO

--------------------------------------------------------------------------------------------------------------------------

-- SERENA - CARGA DE DATOS DE PRUEBA (TEORIA DML - UPC)
-- Archivo: 02_CARGA_DATOS_SERENA_Teoria_UPC.sql
-- Datos 100% ficticios y solo para fines academicos.
-- Ejecutar UNA SOLA VEZ, DESPUES de crear las 24 tablas, sobre SERENA VACIA.
-- Los datos de registros emocionales, notificaciones y auditoria de acceso estan en
-- MongoDB (ver coleccion-mongodb.js).
-- Los identificadores IDENTITY se generan automaticamente (1, 2, 3, ...).
-- El orden de los INSERT respeta todas las relaciones FOREIGN KEY.
-- Se utiliza INSERT INTO (columnas) VALUES (...), como en la teoria DML.
-- Correos y enlaces example.com no son cuentas ni recursos reales.
-- Los textos HASH_DEMO_NO_VALIDO no son contrasenas ni hashes utilizables.
-- Los analisis y las evaluaciones son simulaciones, no resultados clinicos.

-- 01. rol (3 registros)
INSERT INTO rol (nombre_rol, descripcion)
VALUES
    ('Administrador', 'Gestiona usuarios y configuracion del sistema'),
    ('Paciente', 'Registra su seguimiento personal y recursos'),
    ('Especialista', 'Realiza sesiones y seguimiento terapeutico');
GO

-- 02. usuario (9 registros)
INSERT INTO usuario (id_rol, nombres, apellidos, correo_electronico, contrasena_hash, telefono, fecha_registro, estado_cuenta)
VALUES
    (1, 'Marina', 'Castillo', 'marina.castillo@example.com', 'HASH_DEMO_NO_VALIDO_001', '900000001', '2026-09-01 08:15:00', 'Activo'),
    (2, 'Ana', 'Salazar', 'ana.salazar@example.com', 'HASH_DEMO_NO_VALIDO_002', '900000002', '2026-09-15 09:00:00', 'Activo'),
    (2, 'Gabriel', 'Vargas', 'gabriel.vargas@example.com', 'HASH_DEMO_NO_VALIDO_003', '900000003', '2026-10-02 11:25:00', 'Activo'),
    (2, 'Lucia', 'Medina', 'lucia.medina@example.com', 'HASH_DEMO_NO_VALIDO_004', '900000004', '2026-10-06 15:10:00', 'Activo'),
    (2, 'Mateo', 'Flores', 'mateo.flores@example.com', 'HASH_DEMO_NO_VALIDO_005', '900000005', '2026-10-08 10:40:00', 'Activo'),
    (2, 'Claudia', 'Ramos', 'claudia.ramos@example.com', 'HASH_DEMO_NO_VALIDO_006', '900000006', '2026-10-12 14:30:00', 'Activo'),
    (3, 'Patricia', 'Leon', 'patricia.leon@example.com', 'HASH_DEMO_NO_VALIDO_007', '900000007', '2026-08-15 09:30:00', 'Activo'),
    (3, 'Jorge', 'Alvarado', 'jorge.alvarado@example.com', 'HASH_DEMO_NO_VALIDO_008', '900000008', '2026-08-20 13:45:00', 'Activo'),
    (3, 'Silvia', 'Paredes', 'silvia.paredes@example.com', 'HASH_DEMO_NO_VALIDO_009', '900000009', '2026-08-25 16:50:00', 'Activo');
GO

-- 03. paciente (5 registros)
INSERT INTO paciente (id_usuario, fecha_nacimiento, sexo, distrito, sistema_operativo, condicion_principal)
VALUES
    (2, '2002-03-18', 'Femenino', 'Miraflores', 'Android', 'Estres academico'),
    (3, '1999-07-09', 'Masculino', 'San Miguel', 'Windows', 'Ansiedad situacional'),
    (4, '2001-01-25', 'Femenino', 'Surco', 'iOS', 'Dificultades de sueno'),
    (5, '1997-09-12', 'Masculino', 'Pueblo Libre', 'Android', 'Estres laboral'),
    (6, '2003-05-30', 'Femenino', 'Jesus Maria', 'iOS', 'Manejo emocional');
GO

-- 04. especialista (3 registros)
INSERT INTO especialista (id_usuario, tipo_especialista, numero_colegiatura, centro_atencion, anios_experiencia)
VALUES
    (7, 'Psicologia clinica', 'DEMO-COL-001', 'Centro SERENA - Piloto', 8),
    (8, 'Psicologia educativa', 'DEMO-COL-002', 'Centro SERENA - Piloto', 6),
    (9, 'Psicologia de la salud', 'DEMO-COL-003', 'Centro SERENA - Piloto', 10);
GO

-- 05. vinculo_terapeutico (6 registros)
INSERT INTO vinculo_terapeutico (id_paciente, id_especialista, fecha_inicio, fecha_fin, estado_vinculo, frecuencia_sesion)
VALUES
    (1, 1, '2026-11-02', NULL, 'Activo', 'Semanal'),
    (2, 1, '2026-11-04', NULL, 'Activo', 'Semanal'),
    (3, 2, '2026-11-06', NULL, 'Activo', 'Quincenal'),
    (4, 2, '2026-11-07', NULL, 'Activo', 'Semanal'),
    (5, 3, '2026-11-08', NULL, 'Activo', 'Semanal'),
    (1, 3, '2026-09-20', '2026-10-15', 'Finalizado', 'Quincenal');
GO

-- 06. sesion_terapeutica (11 registros)
INSERT INTO sesion_terapeutica (id_vinculo, fecha_hora_sesion, duracion_minutos, modalidad, estado_sesion, observaciones_clinicas)
VALUES
    (1, '2026-11-05 16:00:00', 50, 'Virtual', 'Realizada', 'Se reviso el plan inicial de seguimiento'),
    (1, '2026-11-12 16:00:00', 50, 'Virtual', 'Realizada', 'Seguimiento del manejo de estres'),
    (1, '2026-11-29 16:00:00', 50, 'Virtual', 'Programada', NULL),
    (2, '2026-11-09 10:00:00', 45, 'Presencial', 'Realizada', 'Se revisaron situaciones de tension'),
    (2, '2026-11-25 10:00:00', 50, 'Virtual', 'Realizada', 'Se evaluaron avances en autocuidado'),
    (3, '2026-11-13 11:30:00', 50, 'Virtual', 'Realizada', 'Se revisaron rutinas de descanso'),
    (3, '2026-11-30 11:30:00', 50, 'Virtual', 'Programada', NULL),
    (4, '2026-11-11 17:00:00', 45, 'Presencial', 'Realizada', 'Se acordaron actividades de organizacion'),
    (5, '2026-11-14 09:00:00', 60, 'Virtual', 'Realizada', 'Seguimiento general del bienestar'),
    (5, '2026-12-02 09:00:00', 45, 'Virtual', 'Programada', NULL),
    (6, '2026-10-03 15:00:00', 50, 'Presencial', 'Realizada', 'Cierre del seguimiento anterior');
GO

-- 07. habito_diario (13 registros)
INSERT INTO habito_diario (id_paciente, fecha_habito, horas_sueno, calidad_sueno, comidas_realizadas, minutos_actividad_fisica)
VALUES
    (1, '2026-11-20', 6.50, 3, 3, 20),
    (1, '2026-11-21', 7.00, 4, 3, 30),
    (1, '2026-11-22', 5.50, 2, 2, 0),
    (2, '2026-11-20', 7.50, 4, 3, 25),
    (2, '2026-11-24', 8.00, 5, 3, 35),
    (3, '2026-11-18', 5.00, 2, 3, 10),
    (3, '2026-11-23', 7.00, 4, 3, 20),
    (4, '2026-11-19', 6.00, 3, 2, 15),
    (4, '2026-11-24', 7.00, 4, 3, 30),
    (4, '2026-11-26', 7.50, 4, 3, 40),
    (5, '2026-11-21', 6.00, 2, 2, 5),
    (5, '2026-11-25', 7.00, 4, 3, 20),
    (5, '2026-11-26', 8.00, 5, 3, 30);
GO

-- 08. tarea_terapeutica (8 registros)
INSERT INTO tarea_terapeutica (id_vinculo, titulo, descripcion, fecha_asignacion, fecha_limite, estado_tarea, fecha_completado, comentario_paciente)
VALUES
    (1, 'Registro diario', 'Registrar emociones al finalizar el dia', '2026-11-05', '2026-11-20', 'Completada', '2026-11-19', 'Me ayudo a reconocer mis emociones'),
    (1, 'Respiracion guiada', 'Practicar respiracion durante diez minutos', '2026-11-12', '2026-11-30', 'En progreso', NULL, 'La practique algunos dias'),
    (2, 'Plan semanal', 'Organizar las actividades prioritarias', '2026-11-09', '2026-11-25', 'Completada', '2026-11-24', 'Logre completar mi plan'),
    (3, 'Rutina de descanso', 'Establecer horario fijo para dormir', '2026-11-13', '2026-11-30', 'En progreso', NULL, NULL),
    (4, 'Pausas activas', 'Hacer una pausa breve durante la jornada', '2026-11-11', '2026-11-21', 'Completada', '2026-11-20', 'Realice las pausas'),
    (5, 'Diario de gratitud', 'Escribir una experiencia positiva', '2026-11-14', '2026-11-28', 'Pendiente', NULL, NULL),
    (5, 'Ejercicio de calma', 'Practicar una tecnica breve de calma', '2026-11-14', '2026-11-26', 'Completada', '2026-11-25', 'Practique con el audio de apoyo'),
    (6, 'Reflexion final', 'Escribir los aprendizajes del proceso', '2026-10-03', '2026-10-15', 'Completada', '2026-10-14', 'Complete el cierre del proceso');
GO

-- 09. analisis_ia (6 registros)
INSERT INTO analisis_ia (id_paciente, fecha_analisis, periodo_inicio, periodo_fin, puntaje_riesgo, nivel_riesgo, patron_detectado, resumen_clinico, version_modelo)
VALUES
    (1, '2026-11-23 07:00:00', '2026-11-07 00:00:00', '2026-11-22 23:59:59', 72.00, 'Alto', 'Aumento de emociones de tension', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (2, '2026-11-25 07:00:00', '2026-11-09 00:00:00', '2026-11-24 23:59:59', 28.00, 'Bajo', 'Mejora en registros positivos', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (3, '2026-11-24 07:00:00', '2026-11-12 00:00:00', '2026-11-23 23:59:59', 54.00, 'Medio', 'Variaciones en el descanso', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (4, '2026-11-27 07:00:00', '2026-11-13 00:00:00', '2026-11-26 23:59:59', 21.00, 'Bajo', 'Recuperacion progresiva del bienestar', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (5, '2026-11-22 07:00:00', '2026-11-15 00:00:00', '2026-11-21 23:59:59', 80.00, 'Alto', 'Incremento de tension reportada', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (1, '2026-11-26 07:00:00', '2026-11-23 00:00:00', '2026-11-25 23:59:59', 45.00, 'Medio', 'Seguimiento tras contacto profesional', 'Resultado simulado para pruebas academicas', 'DEMO-1.0');
GO

-- 10. alerta_riesgo (3 registros)
INSERT INTO alerta_riesgo (id_analisis, id_especialista, tipo_alerta, descripcion, fecha_generacion, estado_alerta, fecha_atencion)
VALUES
    (1, 1, 'Seguimiento prioritario', 'Revisar con el especialista los registros recientes', '2026-11-23 07:15:00', 'Atendida', '2026-11-23 11:00:00'),
    (3, 2, 'Seguimiento preventivo', 'Revisar variaciones en el patron de descanso', '2026-11-24 07:15:00', 'En seguimiento', '2026-11-24 12:30:00'),
    (5, 3, 'Seguimiento prioritario', 'Realizar evaluacion profesional de manera oportuna', '2026-11-22 07:15:00', 'Pendiente', NULL);
GO

-- 11. recurso_apoyo (6 registros)
INSERT INTO recurso_apoyo (titulo, tipo_recurso, descripcion, url_contenido, duracion_minutos)
VALUES
    ('Respiracion consciente', 'Audio', 'Ejercicio breve de respiracion', 'https://example.com/recursos/respiracion', 10),
    ('Organizacion semanal', 'Guia', 'Orientaciones para organizar actividades', 'https://example.com/recursos/organizacion', 15),
    ('Habitos de descanso', 'Articulo', 'Recomendaciones generales de higiene del sueno', 'https://example.com/recursos/descanso', 8),
    ('Pausas activas', 'Video', 'Ejercicios de pausa durante el dia', 'https://example.com/recursos/pausas', 7),
    ('Diario emocional', 'Guia', 'Plantilla para registrar emociones', 'https://example.com/recursos/diario', 12),
    ('Tecnicas de calma', 'Audio', 'Practica guiada de relajacion', 'https://example.com/recursos/calma', 10);
GO

-- 12. recomendacion_recurso (8 registros)
INSERT INTO recomendacion_recurso (id_paciente, id_recurso, id_alerta, id_especialista, origen, fecha_recomendacion)
VALUES
    (1, 1, 1, 1, 'Especialista', '2026-11-23 12:00:00'),
    (1, 5, NULL, 1, 'Especialista', '2026-11-12 17:00:00'),
    (2, 2, NULL, 1, 'Especialista', '2026-11-09 11:00:00'),
    (3, 3, 2, 2, 'Especialista', '2026-11-24 13:00:00'),
    (3, 1, NULL, NULL, 'IA', '2026-11-19 09:00:00'),
    (4, 4, NULL, 2, 'Especialista', '2026-11-11 18:00:00'),
    (5, 6, 3, 3, 'Especialista', '2026-11-22 09:30:00'),
    (5, 5, NULL, NULL, 'IA', '2026-11-16 08:00:00');
GO

-- 13. consentimiento_datos (9 registros)
INSERT INTO consentimiento_datos (id_usuario, tipo_consentimiento, version_politica, fecha_aceptacion, fecha_revocacion)
VALUES
    (1, 'Tratamiento de datos', '1.0', '2026-09-01 08:20:00', NULL),
    (2, 'Tratamiento de datos', '1.0', '2026-09-15 09:05:00', NULL),
    (3, 'Tratamiento de datos', '1.0', '2026-10-02 11:30:00', NULL),
    (4, 'Tratamiento de datos', '1.0', '2026-10-06 15:15:00', NULL),
    (5, 'Tratamiento de datos', '1.0', '2026-10-08 10:45:00', NULL),
    (6, 'Tratamiento de datos', '1.0', '2026-10-12 14:35:00', NULL),
    (7, 'Tratamiento de datos', '1.0', '2026-08-15 09:35:00', NULL),
    (8, 'Tratamiento de datos', '1.0', '2026-08-20 13:50:00', NULL),
    (9, 'Tratamiento de datos', '1.0', '2026-08-25 16:55:00', NULL);
GO

-- 14. plan_terapeutico (6 registros)
INSERT INTO plan_terapeutico (id_vinculo, fecha_inicio, fecha_fin, descripcion, estado_plan)
VALUES
    (1, '2026-11-02', NULL, 'Plan de seguimiento de estres y registro emocional', 'Activo'),
    (2, '2026-11-04', NULL, 'Plan de organizacion y autocuidado', 'Activo'),
    (3, '2026-11-06', NULL, 'Plan de habitos de descanso', 'Activo'),
    (4, '2026-11-07', NULL, 'Plan de equilibrio entre actividad y descanso', 'Activo'),
    (5, '2026-11-08', NULL, 'Plan de regulacion emocional', 'Activo'),
    (6, '2026-09-20', '2026-10-15', 'Plan previo de seguimiento', 'Finalizado');
GO

-- 15. objetivo_terapeutico (9 registros)
INSERT INTO objetivo_terapeutico (id_plan, titulo, descripcion, fecha_objetivo, estado_objetivo)
VALUES
    (1, 'Identificar disparadores', 'Registrar situaciones relacionadas con tension', '2026-12-01', 'En progreso'),
    (1, 'Practicar respiracion', 'Realizar una practica de respiracion diaria', '2026-12-10', 'En progreso'),
    (2, 'Organizar actividades', 'Definir prioridades semanales', '2026-11-25', 'Completado'),
    (2, 'Mantener autocuidado', 'Reservar tiempo para descanso personal', '2026-12-10', 'En progreso'),
    (3, 'Mejorar descanso', 'Mantener una rutina de sueno', '2026-12-15', 'En progreso'),
    (4, 'Incorporar pausas', 'Realizar pausas durante la jornada', '2026-11-21', 'Completado'),
    (5, 'Reconocer emociones', 'Identificar y describir emociones', '2026-12-05', 'En progreso'),
    (5, 'Usar apoyos', 'Utilizar recursos de calma cuando se necesite', '2026-12-15', 'Pendiente'),
    (6, 'Reflexionar sobre avances', 'Cerrar el proceso anterior', '2026-10-15', 'Completado');
GO

-- 16. contacto_emergencia (5 registros)
INSERT INTO contacto_emergencia (id_paciente, nombre, parentesco, telefono, autorizado_contacto)
VALUES
    (1, 'Elena Salazar', 'Madre', '911000001', 1),
    (2, 'Miguel Vargas', 'Padre', '911000002', 1),
    (3, 'Rosa Medina', 'Madre', '911000003', 1),
    (4, 'Daniel Flores', 'Hermano', '911000004', 1),
    (5, 'Laura Ramos', 'Hermana', '911000005', 0);
GO

-- 17. plan_seguridad (3 registros)
INSERT INTO plan_seguridad (id_vinculo, senales_alerta, acciones_recomendadas, fecha_actualizacion)
VALUES
    (1, 'Tension persistente y dificultad para descansar', 'Solicitar apoyo al profesional y contactar a persona de confianza', '2026-11-23'),
    (3, 'Cambios importantes en la rutina de descanso', 'Contactar al especialista y revisar el plan de seguimiento', '2026-11-24'),
    (5, 'Aumento de malestar reportado', 'Buscar apoyo profesional oportuno y utilizar contactos autorizados', '2026-11-22');
GO

-- 18. evento_crisis (3 registros)
-- id_registro hace referencia al id_registro de la coleccion registros_emocionales (MongoDB).
INSERT INTO evento_crisis (id_paciente, id_registro, fecha_crisis, intensidad, descripcion)
VALUES
    (1, 4, '2026-11-22 20:30:00', 7, 'Evento de prueba con solicitud de apoyo profesional'),
    (3, 9, '2026-11-18 22:30:00', 5, 'Evento simulado de malestar emocional'),
    (5, 15, '2026-11-21 18:00:00', 8, 'Evento de prueba que requiere seguimiento');
GO

-- 19. intervencion_alerta (3 registros)
INSERT INTO intervencion_alerta (id_alerta, id_especialista, accion_realizada, fecha_intervencion, resultado)
VALUES
    (1, 1, 'Contacto de seguimiento y orientacion inicial', '2026-11-23 11:00:00', 'Atendido'),
    (2, 2, 'Revision de habitos y plan de descanso', '2026-11-24 12:30:00', 'En seguimiento'),
    (3, 3, 'Revision inicial y preparacion de contacto', '2026-11-22 08:00:00', 'Pendiente de contacto');
GO

-- 20. evaluacion_clinica (6 registros)
INSERT INTO evaluacion_clinica (id_sesion, instrumento, puntuacion, interpretacion, fecha_evaluacion)
VALUES
    (1, 'Cuestionario interno de bienestar', 18, 'Resultado simulado de linea base', '2026-11-05'),
    (2, 'Cuestionario interno de bienestar', 15, 'Resultado simulado de seguimiento', '2026-11-12'),
    (4, 'Cuestionario interno de autocuidado', 20, 'Resultado simulado inicial', '2026-11-09'),
    (6, 'Cuestionario interno de descanso', 14, 'Resultado simulado inicial', '2026-11-13'),
    (8, 'Cuestionario interno de bienestar', 19, 'Resultado simulado inicial', '2026-11-11'),
    (9, 'Cuestionario interno de bienestar', 16, 'Resultado simulado inicial', '2026-11-14');
GO

-- 21. avance_objetivo (10 registros)
INSERT INTO avance_objetivo (id_objetivo, fecha_registro, porcentaje_avance, observaciones)
VALUES
    (1, '2026-11-15 18:00:00', 35.00, 'Inicio del reconocimiento de disparadores'),
    (1, '2026-11-24 18:00:00', 65.00, 'Mayor frecuencia de registros'),
    (2, '2026-11-24 18:10:00', 40.00, 'Practicas de respiracion parciales'),
    (3, '2026-11-24 19:00:00', 100.00, 'Actividad alcanzada'),
    (4, '2026-11-25 19:15:00', 50.00, 'En progreso'),
    (5, '2026-11-23 20:00:00', 45.00, 'Se implemento una rutina inicial'),
    (6, '2026-11-20 18:30:00', 100.00, 'Pausas incorporadas'),
    (7, '2026-11-25 17:30:00', 55.00, 'Registro emocional frecuente'),
    (8, '2026-11-26 17:45:00', 20.00, 'Se compartieron recursos de apoyo'),
    (9, '2026-10-14 14:30:00', 100.00, 'Cierre del objetivo');
GO

-- 22. ejecucion_tarea (7 registros)
INSERT INTO ejecucion_tarea (id_tarea, fecha_ejecucion, duracion_minutos, resultado, observaciones)
VALUES
    (1, '2026-11-19 21:00:00', 15, 'Completada', 'Se registro la actividad'),
    (2, '2026-11-24 19:30:00', 10, 'Parcial', 'Se practico respiracion guiada'),
    (3, '2026-11-24 18:30:00', 20, 'Completada', 'Se preparo la organizacion semanal'),
    (4, '2026-11-23 21:30:00', 15, 'Parcial', 'Se revisaron horarios de descanso'),
    (5, '2026-11-20 17:30:00', 10, 'Completada', 'Se realizaron pausas'),
    (7, '2026-11-25 18:45:00', 10, 'Completada', 'Se utilizo el audio de apoyo'),
    (8, '2026-10-14 18:00:00', 20, 'Completada', 'Reflexion final registrada');
GO

-- 23. uso_recurso (10 registros)
INSERT INTO uso_recurso (id_paciente, id_recurso, fecha_uso, duracion_minutos, valoracion)
VALUES
    (1, 5, '2026-11-15 18:40:00', 12, 4),
    (1, 1, '2026-11-24 20:00:00', 10, 5),
    (2, 2, '2026-11-20 20:00:00', 15, 4),
    (2, 2, '2026-11-25 20:00:00', 10, 5),
    (3, 1, '2026-11-20 21:30:00', 10, 4),
    (3, 3, '2026-11-25 21:00:00', 8, 5),
    (4, 4, '2026-11-19 12:00:00', 7, 4),
    (4, 4, '2026-11-26 12:00:00', 7, 5),
    (5, 5, '2026-11-20 19:00:00', 12, 3),
    (5, 6, '2026-11-25 19:30:00', 10, 4);
GO

-- 24. preferencia_notificacion (9 registros)
INSERT INTO preferencia_notificacion (id_usuario, tipo_notificacion, canal, frecuencia, activo)
VALUES
    (1, 'Sistema', 'Correo', 'Semanal', 1),
    (2, 'Recordatorio', 'App', 'Diaria', 1),
    (3, 'Tarea', 'App', 'Semanal', 1),
    (4, 'Recordatorio', 'Correo', 'Semanal', 1),
    (5, 'Recurso', 'App', 'Semanal', 1),
    (6, 'Recurso', 'App', 'Diaria', 1),
    (7, 'Alerta', 'App', 'Inmediata', 1),
    (8, 'Alerta', 'Correo', 'Inmediata', 1),
    (9, 'Alerta', 'App', 'Inmediata', 1);
GO

-- FIN DE LA CARGA DE DATOS (SQL Server). Para MongoDB ejecutar coleccion-mongodb.js.