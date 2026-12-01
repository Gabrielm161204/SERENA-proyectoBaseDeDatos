CREATE DATABASE SERENA;
GO

USE SERENA;
GO

-- 1. CREACION DE TABLAS Y DEFINICION DE RESTRICCIONES
-- Primero se crean las tablas padre, luego las tablas dependientes.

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
    telefono VARCHAR(150) NULL,
    fecha_registro DATETIME2(0) NOT NULL,
    estado_cuenta VARCHAR(150) NOT NULL,
    CONSTRAINT PK_usuario PRIMARY KEY (id_usuario),
    CONSTRAINT UQ_usuario_correo_electronico UNIQUE (correo_electronico),
    CONSTRAINT FK_usuario_rol_id_rol FOREIGN KEY (id_rol) REFERENCES rol (id_rol)
);
GO

-- 03. Tabla paciente
CREATE TABLE paciente (
    id_paciente INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    fecha_nacimiento DATE NULL,
    sexo VARCHAR(150) NULL,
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
    CONSTRAINT FK_especialista_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);
GO

-- 05. Tabla vinculo_terapeutico
CREATE TABLE vinculo_terapeutico (
    id_vinculo INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_especialista INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    estado_vinculo VARCHAR(150) NOT NULL,
    frecuencia_sesion VARCHAR(150) NULL,
    CONSTRAINT PK_vinculo_terapeutico PRIMARY KEY (id_vinculo),
    CONSTRAINT FK_vinculo_terapeutico_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_vinculo_terapeutico_especialista_id_especialista FOREIGN KEY (id_especialista) REFERENCES especialista (id_especialista)
);
GO

-- 06. Tabla sesion_terapeutica
CREATE TABLE sesion_terapeutica (
    id_sesion INT IDENTITY(1,1) NOT NULL,
    id_vinculo INT NOT NULL,
    fecha_hora_sesion DATETIME2(0) NOT NULL,
    duracion_minutos INT NULL,
    modalidad VARCHAR(150) NULL,
    estado_sesion VARCHAR(150) NOT NULL,
    observaciones_clinicas VARCHAR(MAX) NULL,
    CONSTRAINT PK_sesion_terapeutica PRIMARY KEY (id_sesion),
    CONSTRAINT FK_sesion_terapeutica_vinculo_terapeutico_id_vinculo FOREIGN KEY (id_vinculo) REFERENCES vinculo_terapeutico (id_vinculo)
);
GO

-- 07. Tabla emocion
CREATE TABLE emocion (
    id_emocion INT IDENTITY(1,1) NOT NULL,
    nombre_emocion VARCHAR(150) NOT NULL,
    categoria VARCHAR(150) NULL,
    descripcion VARCHAR(MAX) NULL,
    CONSTRAINT PK_emocion PRIMARY KEY (id_emocion),
    CONSTRAINT UQ_emocion_nombre_emocion UNIQUE (nombre_emocion)
);
GO

-- 08. Tabla registro_emocional
CREATE TABLE registro_emocional (
    id_registro INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_emocion INT NOT NULL,
    intensidad INT NOT NULL,
    nota_texto VARCHAR(MAX) NULL,
    url_audio VARCHAR(500) NULL,
    canal_registro VARCHAR(150) NOT NULL,
    fecha_hora_registro DATETIME2(0) NOT NULL,
    CONSTRAINT PK_registro_emocional PRIMARY KEY (id_registro),
    CONSTRAINT FK_registro_emocional_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_registro_emocional_emocion_id_emocion FOREIGN KEY (id_emocion) REFERENCES emocion (id_emocion)
);
GO

-- 09. Tabla disparador
CREATE TABLE disparador (
    id_disparador INT IDENTITY(1,1) NOT NULL,
    nombre_disparador VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    CONSTRAINT PK_disparador PRIMARY KEY (id_disparador),
    CONSTRAINT UQ_disparador_nombre_disparador UNIQUE (nombre_disparador)
);
GO

-- 10. Tabla registro_disparador
CREATE TABLE registro_disparador (
    id_registro INT NOT NULL,
    id_disparador INT NOT NULL,
    CONSTRAINT PK_registro_disparador PRIMARY KEY (id_registro, id_disparador),
    CONSTRAINT FK_registro_disparador_registro_emocional_id_registro FOREIGN KEY (id_registro) REFERENCES registro_emocional (id_registro),
    CONSTRAINT FK_registro_disparador_disparador_id_disparador FOREIGN KEY (id_disparador) REFERENCES disparador (id_disparador)
);
GO

-- 11. Tabla habito_diario
CREATE TABLE habito_diario (
    id_habito INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    fecha_habito DATE NOT NULL,
    horas_sueno DECIMAL(10,2) NULL,
    calidad_sueno INT NULL,
    comidas_realizadas INT NULL,
    minutos_actividad_fisica INT NULL,
    CONSTRAINT PK_habito_diario PRIMARY KEY (id_habito),
    CONSTRAINT FK_habito_diario_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente)
);
GO

-- 12. Tabla tarea_terapeutica
CREATE TABLE tarea_terapeutica (
    id_tarea INT IDENTITY(1,1) NOT NULL,
    id_vinculo INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    fecha_asignacion DATE NOT NULL,
    fecha_limite DATE NULL,
    estado_tarea VARCHAR(150) NOT NULL,
    fecha_completado DATE NULL,
    comentario_paciente VARCHAR(MAX) NULL,
    CONSTRAINT PK_tarea_terapeutica PRIMARY KEY (id_tarea),
    CONSTRAINT FK_tarea_terapeutica_vinculo_terapeutico_id_vinculo FOREIGN KEY (id_vinculo) REFERENCES vinculo_terapeutico (id_vinculo)
);
GO

-- 13. Tabla analisis_ia
CREATE TABLE analisis_ia (
    id_analisis INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    fecha_analisis DATETIME2(0) NOT NULL,
    periodo_inicio DATETIME2(0) NOT NULL,
    periodo_fin DATETIME2(0) NOT NULL,
    puntaje_riesgo DECIMAL(10,2) NOT NULL,
    nivel_riesgo VARCHAR(150) NOT NULL,
    patron_detectado VARCHAR(MAX) NULL,
    resumen_clinico VARCHAR(MAX) NULL,
    version_modelo VARCHAR(150) NOT NULL,
    CONSTRAINT PK_analisis_ia PRIMARY KEY (id_analisis),
    CONSTRAINT FK_analisis_ia_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente)
);
GO

-- 14. Tabla alerta_riesgo
CREATE TABLE alerta_riesgo (
    id_alerta INT IDENTITY(1,1) NOT NULL,
    id_analisis INT NOT NULL,
    id_especialista INT NULL,
    tipo_alerta VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NOT NULL,
    fecha_generacion DATETIME2(0) NOT NULL,
    estado_alerta VARCHAR(150) NOT NULL,
    fecha_atencion DATETIME2(0) NULL,
    CONSTRAINT PK_alerta_riesgo PRIMARY KEY (id_alerta),
    CONSTRAINT FK_alerta_riesgo_analisis_ia_id_analisis FOREIGN KEY (id_analisis) REFERENCES analisis_ia (id_analisis),
    CONSTRAINT FK_alerta_riesgo_especialista_id_especialista FOREIGN KEY (id_especialista) REFERENCES especialista (id_especialista)
);
GO

-- 15. Tabla notificacion
CREATE TABLE notificacion (
    id_notificacion INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    tipo_notificacion VARCHAR(150) NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    mensaje VARCHAR(MAX) NOT NULL,
    fecha_envio DATETIME2(0) NOT NULL,
    CONSTRAINT PK_notificacion PRIMARY KEY (id_notificacion),
    CONSTRAINT FK_notificacion_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);
GO

-- 16. Tabla recurso_apoyo
CREATE TABLE recurso_apoyo (
    id_recurso INT IDENTITY(1,1) NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    tipo_recurso VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    url_contenido VARCHAR(500) NOT NULL,
    duracion_minutos INT NULL,
    CONSTRAINT PK_recurso_apoyo PRIMARY KEY (id_recurso)
);
GO

-- 17. Tabla recomendacion_recurso
CREATE TABLE recomendacion_recurso (
    id_recomendacion INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_recurso INT NOT NULL,
    id_alerta INT NULL,
    id_especialista INT NULL,
    origen VARCHAR(150) NOT NULL,
    fecha_recomendacion DATETIME2(0) NOT NULL,
    CONSTRAINT PK_recomendacion_recurso PRIMARY KEY (id_recomendacion),
    CONSTRAINT FK_recomendacion_recurso_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_recomendacion_recurso_recurso_apoyo_id_recurso FOREIGN KEY (id_recurso) REFERENCES recurso_apoyo (id_recurso),
    CONSTRAINT FK_recomendacion_recurso_alerta_riesgo_id_alerta FOREIGN KEY (id_alerta) REFERENCES alerta_riesgo (id_alerta),
    CONSTRAINT FK_recomendacion_recurso_especialista_id_especialista FOREIGN KEY (id_especialista) REFERENCES especialista (id_especialista)
);
GO

-- 18. Tabla consentimiento_datos
CREATE TABLE consentimiento_datos (
    id_consentimiento INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    tipo_consentimiento VARCHAR(150) NOT NULL,
    version_politica VARCHAR(150) NOT NULL,
    fecha_aceptacion DATETIME2(0) NOT NULL,
    fecha_revocacion DATETIME2(0) NULL,
    CONSTRAINT PK_consentimiento_datos PRIMARY KEY (id_consentimiento),
    CONSTRAINT FK_consentimiento_datos_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);
GO

-- 19. Tabla plan_terapeutico
CREATE TABLE plan_terapeutico (
    id_plan INT IDENTITY(1,1) NOT NULL,
    id_vinculo INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    descripcion VARCHAR(MAX) NULL,
    estado_plan VARCHAR(150) NOT NULL,
    CONSTRAINT PK_plan_terapeutico PRIMARY KEY (id_plan),
    CONSTRAINT FK_plan_terapeutico_vinculo_terapeutico_id_vinculo FOREIGN KEY (id_vinculo) REFERENCES vinculo_terapeutico (id_vinculo)
);
GO

-- 20. Tabla objetivo_terapeutico
CREATE TABLE objetivo_terapeutico (
    id_objetivo INT IDENTITY(1,1) NOT NULL,
    id_plan INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NULL,
    fecha_objetivo DATE NULL,
    estado_objetivo VARCHAR(150) NOT NULL,
    CONSTRAINT PK_objetivo_terapeutico PRIMARY KEY (id_objetivo),
    CONSTRAINT FK_objetivo_terapeutico_plan_terapeutico_id_plan FOREIGN KEY (id_plan) REFERENCES plan_terapeutico (id_plan)
);
GO

-- 21. Tabla contacto_emergencia (entidad adicional)
CREATE TABLE contacto_emergencia (
    id_contacto INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    nombre VARCHAR(150) NULL,
    parentesco VARCHAR(150) NULL,
    telefono VARCHAR(150) NULL,
    autorizado_contacto BIT NULL,
    CONSTRAINT PK_contacto_emergencia PRIMARY KEY (id_contacto),
    CONSTRAINT FK_contacto_emergencia_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente)
);
GO

-- 22. Tabla plan_seguridad (entidad adicional)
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

-- 23. Tabla evento_crisis (entidad adicional)
CREATE TABLE evento_crisis (
    id_crisis INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_registro INT NULL,
    fecha_crisis DATETIME2(0) NULL,
    intensidad INT NULL,
    descripcion VARCHAR(MAX) NULL,
    CONSTRAINT PK_evento_crisis PRIMARY KEY (id_crisis),
    CONSTRAINT FK_evento_crisis_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_evento_crisis_registro_emocional_id_registro FOREIGN KEY (id_registro) REFERENCES registro_emocional (id_registro)
);
GO

-- 24. Tabla intervencion_alerta (entidad adicional)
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

-- 25. Tabla evaluacion_clinica (entidad adicional)
CREATE TABLE evaluacion_clinica (
    id_evaluacion INT IDENTITY(1,1) NOT NULL,
    id_sesion INT NOT NULL,
    instrumento VARCHAR(150) NULL,
    puntuacion INT NULL,
    interpretacion VARCHAR(MAX) NULL,
    fecha_evaluacion DATE NULL,
    CONSTRAINT PK_evaluacion_clinica PRIMARY KEY (id_evaluacion),
    CONSTRAINT FK_evaluacion_clinica_sesion_terapeutica_id_sesion FOREIGN KEY (id_sesion) REFERENCES sesion_terapeutica (id_sesion)
);
GO

-- 26. Tabla avance_objetivo (entidad adicional)
CREATE TABLE avance_objetivo (
    id_avance INT IDENTITY(1,1) NOT NULL,
    id_objetivo INT NOT NULL,
    fecha_registro DATETIME2(0) NULL,
    porcentaje_avance DECIMAL(10,2) NULL,
    observaciones VARCHAR(MAX) NULL,
    CONSTRAINT PK_avance_objetivo PRIMARY KEY (id_avance),
    CONSTRAINT FK_avance_objetivo_objetivo_terapeutico_id_objetivo FOREIGN KEY (id_objetivo) REFERENCES objetivo_terapeutico (id_objetivo)
);
GO

-- 27. Tabla ejecucion_tarea (entidad adicional)
CREATE TABLE ejecucion_tarea (
    id_ejecucion INT IDENTITY(1,1) NOT NULL,
    id_tarea INT NOT NULL,
    fecha_ejecucion DATETIME2(0) NULL,
    duracion_minutos INT NULL,
    resultado VARCHAR(150) NULL,
    observaciones VARCHAR(MAX) NULL,
    CONSTRAINT PK_ejecucion_tarea PRIMARY KEY (id_ejecucion),
    CONSTRAINT FK_ejecucion_tarea_tarea_terapeutica_id_tarea FOREIGN KEY (id_tarea) REFERENCES tarea_terapeutica (id_tarea)
);
GO

-- 28. Tabla uso_recurso (entidad adicional)
CREATE TABLE uso_recurso (
    id_uso INT IDENTITY(1,1) NOT NULL,
    id_paciente INT NOT NULL,
    id_recurso INT NOT NULL,
    fecha_uso DATETIME2(0) NULL,
    duracion_minutos INT NULL,
    valoracion INT NULL,
    CONSTRAINT PK_uso_recurso PRIMARY KEY (id_uso),
    CONSTRAINT FK_uso_recurso_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_uso_recurso_recurso_apoyo_id_recurso FOREIGN KEY (id_recurso) REFERENCES recurso_apoyo (id_recurso)
);
GO

-- 29. Tabla preferencia_notificacion (entidad adicional)
CREATE TABLE preferencia_notificacion (
    id_preferencia INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    tipo_notificacion VARCHAR(150) NULL,
    canal VARCHAR(150) NULL,
    frecuencia VARCHAR(150) NULL,
    activo BIT NULL,
    CONSTRAINT PK_preferencia_notificacion PRIMARY KEY (id_preferencia),
    CONSTRAINT FK_preferencia_notificacion_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);
GO

-- 30. Tabla auditoria_acceso (entidad adicional)
CREATE TABLE auditoria_acceso (
    id_auditoria INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    accion VARCHAR(150) NULL,
    entidad_afectada VARCHAR(150) NULL,
    fecha_hora DATETIME2(0) NULL,
    resultado VARCHAR(150) NULL,
    CONSTRAINT PK_auditoria_acceso PRIMARY KEY (id_auditoria),
    CONSTRAINT FK_auditoria_acceso_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);
GO


USE SERENA;
GO

-- ─── TIER 1: Críticos ───

-- 1. Q09 (subconsulta correlacionada O(n²) → O(n log n))
CREATE NONCLUSTERED INDEX IX_registro_paciente_intensidad
  ON registro_emocional (id_paciente ASC, intensidad ASC);

-- 2. Q04, Q06 (filtro estado + orden fecha)
CREATE NONCLUSTERED INDEX IX_sesion_estado_fecha
  ON sesion_terapeutica (estado_sesion ASC, fecha_hora_sesion DESC)
  INCLUDE (id_vinculo, duracion_minutos, modalidad);

-- 3. Q04, Q06, Q10, Q11 (JOIN más transitado)
CREATE NONCLUSTERED INDEX IX_vinculo_paciente
  ON vinculo_terapeutico (id_paciente ASC)
  INCLUDE (id_especialista, estado_vinculo);

-- 4. Q08 (AVG sueño por paciente)
CREATE NONCLUSTERED INDEX IX_habito_paciente
  ON habito_diario (id_paciente ASC)
  INCLUDE (horas_sueno);

-- 5. Q12 (AVG avance por objetivo)
CREATE NONCLUSTERED INDEX IX_avance_objetivo
  ON avance_objetivo (id_objetivo ASC)
  INCLUDE (porcentaje_avance);

-- 6. Q15 (COUNT uso por recurso)
CREATE NONCLUSTERED INDEX IX_uso_recurso_recurso
  ON uso_recurso (id_recurso ASC);

-- ─── TIER 2: Alto impacto ───

-- 7. Q05, Q10 (JOIN inverso por especialista)
CREATE NONCLUSTERED INDEX IX_vinculo_especialista
  ON vinculo_terapeutico (id_especialista ASC)
  INCLUDE (id_paciente, estado_vinculo);

-- 8. Q14 (filtro estado + orden fecha)
CREATE NONCLUSTERED INDEX IX_alerta_estado_fecha
  ON alerta_riesgo (estado_alerta ASC, fecha_generacion DESC)
  INCLUDE (id_analisis, id_especialista, tipo_alerta);
GO


-- SERENA - CARGA DE DATOS DE PRUEBA SQL (TEORIA DML - UPC)
-- Archivo: 02_CARGA_DATOS_SERENA_Teoria_UPC.sql
-- Datos 100% ficticios y solo para fines academicos.
-- Ejecutar UNA SOLA VEZ, DESPUES de crear las 30 tablas, sobre SERENA VACIA.
-- Los identificadores IDENTITY se generan automaticamente (1, 2, 3, ...).
-- El orden de los INSERT respeta todas las relaciones FOREIGN KEY.
-- Se utiliza INSERT INTO (columnas) VALUES (...), como en la teoria DML.
-- Correos y enlaces example.com no son cuentas ni recursos reales.
-- Los textos HASH_DEMO_NO_VALIDO no son contrasenas ni hashes utilizables.
-- Los analisis y las evaluaciones son simulaciones, no resultados clinicos.

USE SERENA;
GO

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

-- 07. emocion (7 registros)
INSERT INTO emocion (nombre_emocion, categoria, descripcion)
VALUES
    ('Alegria', 'Positiva', 'Sensacion de bienestar'),
    ('Tristeza', 'Negativa', 'Estado de animo de decaimiento'),
    ('Ansiedad', 'Negativa', 'Sensacion de inquietud'),
    ('Calma', 'Positiva', 'Sensacion de tranquilidad'),
    ('Frustracion', 'Negativa', 'Reaccion ante una dificultad'),
    ('Miedo', 'Negativa', 'Respuesta ante una amenaza percibida'),
    ('Esperanza', 'Positiva', 'Expectativa favorable');
GO

-- 08. registro_emocional (17 registros)
INSERT INTO registro_emocional (id_paciente, id_emocion, intensidad, nota_texto, url_audio, canal_registro, fecha_hora_registro)
VALUES
    (1, 3, 7, 'Preocupacion por evaluaciones de clase', NULL, 'Texto', '2026-11-07 19:20:00'),
    (1, 5, 6, 'Dificultad para organizar actividades', NULL, 'Texto', '2026-11-10 21:00:00'),
    (1, 4, 4, 'Me senti mas tranquilo despues de descansar', NULL, 'Texto', '2026-11-15 18:40:00'),
    (1, 3, 8, 'Tuve un dia de tension y pedi apoyo', NULL, 'Texto', '2026-11-22 20:15:00'),
    (2, 6, 6, 'Inseguridad antes de una presentacion', NULL, 'Texto', '2026-11-09 08:05:00'),
    (2, 7, 5, 'Confianza al finalizar la actividad', NULL, 'Texto', '2026-11-16 20:05:00'),
    (2, 1, 7, 'Disfrute la reunion con mis amistades', NULL, 'Texto', '2026-11-24 19:00:00'),
    (3, 2, 5, 'Me costo conciliar el sueno', NULL, 'Texto', '2026-11-12 07:40:00'),
    (3, 3, 6, 'Preocupacion por una semana ocupada', NULL, 'Texto', '2026-11-18 22:10:00'),
    (3, 4, 5, 'Practique un ejercicio de respiracion', 'https://example.com/audio/registro10.mp3', 'Audio', '2026-11-23 21:20:00'),
    (4, 5, 7, 'Muchos pendientes del trabajo', NULL, 'Texto', '2026-11-13 18:30:00'),
    (4, 3, 6, 'Tension despues de una reunion', NULL, 'Texto', '2026-11-19 20:45:00'),
    (4, 7, 5, 'La organizacion semanal me ayudo', NULL, 'Texto', '2026-11-26 19:20:00'),
    (5, 2, 6, 'Hoy me senti desanimada', NULL, 'Texto', '2026-11-15 13:10:00'),
    (5, 3, 8, 'Busque apoyo luego de una situacion dificil', NULL, 'Texto', '2026-11-21 17:30:00'),
    (5, 4, 5, 'Pude descansar y recuperar calma', NULL, 'Texto', '2026-11-25 18:00:00'),
    (5, 1, 6, 'Tuve una experiencia positiva hoy', NULL, 'Texto', '2026-11-26 21:00:00');
GO

-- 09. disparador (5 registros)
INSERT INTO disparador (nombre_disparador, descripcion)
VALUES
    ('Examenes', 'Evaluaciones academicas o pruebas'),
    ('Carga laboral', 'Exceso de actividades de trabajo'),
    ('Conflictos familiares', 'Desacuerdos en el entorno familiar'),
    ('Falta de descanso', 'Horas de sueno insuficientes'),
    ('Relaciones sociales', 'Interacciones con otras personas');
GO

-- 10. registro_disparador (13 registros)
INSERT INTO registro_disparador (id_registro, id_disparador)
VALUES
    (1, 1),
    (2, 1),
    (4, 1),
    (5, 5),
    (6, 5),
    (8, 4),
    (9, 4),
    (10, 4),
    (11, 2),
    (12, 2),
    (14, 3),
    (15, 3),
    (16, 4);
GO

-- 11. habito_diario (13 registros)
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

-- 12. tarea_terapeutica (8 registros)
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

-- 13. analisis_ia (6 registros)
INSERT INTO analisis_ia (id_paciente, fecha_analisis, periodo_inicio, periodo_fin, puntaje_riesgo, nivel_riesgo, patron_detectado, resumen_clinico, version_modelo)
VALUES
    (1, '2026-11-23 07:00:00', '2026-11-07 00:00:00', '2026-11-22 23:59:59', 72.00, 'Alto', 'Aumento de emociones de tension', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (2, '2026-11-25 07:00:00', '2026-11-09 00:00:00', '2026-11-24 23:59:59', 28.00, 'Bajo', 'Mejora en registros positivos', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (3, '2026-11-24 07:00:00', '2026-11-12 00:00:00', '2026-11-23 23:59:59', 54.00, 'Medio', 'Variaciones en el descanso', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (4, '2026-11-27 07:00:00', '2026-11-13 00:00:00', '2026-11-26 23:59:59', 21.00, 'Bajo', 'Recuperacion progresiva del bienestar', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (5, '2026-11-22 07:00:00', '2026-11-15 00:00:00', '2026-11-21 23:59:59', 80.00, 'Alto', 'Incremento de tension reportada', 'Resultado simulado para pruebas academicas', 'DEMO-1.0'),
    (1, '2026-11-26 07:00:00', '2026-11-23 00:00:00', '2026-11-25 23:59:59', 45.00, 'Medio', 'Seguimiento tras contacto profesional', 'Resultado simulado para pruebas academicas', 'DEMO-1.0');
GO

-- 14. alerta_riesgo (3 registros)
INSERT INTO alerta_riesgo (id_analisis, id_especialista, tipo_alerta, descripcion, fecha_generacion, estado_alerta, fecha_atencion)
VALUES
    (1, 1, 'Seguimiento prioritario', 'Revisar con el especialista los registros recientes', '2026-11-23 07:15:00', 'Atendida', '2026-11-23 11:00:00'),
    (3, 2, 'Seguimiento preventivo', 'Revisar variaciones en el patron de descanso', '2026-11-24 07:15:00', 'En seguimiento', '2026-11-24 12:30:00'),
    (5, 3, 'Seguimiento prioritario', 'Realizar evaluacion profesional de manera oportuna', '2026-11-22 07:15:00', 'Pendiente', NULL);
GO

-- 15. notificacion (9 registros)
INSERT INTO notificacion (id_usuario, tipo_notificacion, titulo, mensaje, fecha_envio)
VALUES
    (2, 'Recordatorio', 'Sesion programada', 'Recuerda tu proxima sesion', '2026-11-26 09:00:00'),
    (3, 'Tarea', 'Actividad completada', 'Se registro el cierre de una actividad', '2026-11-24 09:30:00'),
    (4, 'Recordatorio', 'Sesion programada', 'Tu proxima sesion se acerca', '2026-11-27 08:00:00'),
    (5, 'Recurso', 'Recurso recomendado', 'Tienes un recurso nuevo disponible', '2026-11-25 14:00:00'),
    (6, 'Recurso', 'Ejercicio de apoyo', 'Se compartio un ejercicio de bienestar', '2026-11-23 13:00:00'),
    (7, 'Alerta', 'Seguimiento pendiente', 'Revisa el caso asignado en el panel', '2026-11-23 07:20:00'),
    (8, 'Alerta', 'Seguimiento preventivo', 'Tienes una alerta para evaluar', '2026-11-24 07:20:00'),
    (9, 'Alerta', 'Atencion requerida', 'Revisa la alerta pendiente', '2026-11-22 07:20:00'),
    (1, 'Sistema', 'Carga de prueba', 'Se preparo el entorno academico', '2026-11-26 08:30:00');
GO

-- 16. recurso_apoyo (6 registros)
INSERT INTO recurso_apoyo (titulo, tipo_recurso, descripcion, url_contenido, duracion_minutos)
VALUES
    ('Respiracion consciente', 'Audio', 'Ejercicio breve de respiracion', 'https://example.com/recursos/respiracion', 10),
    ('Organizacion semanal', 'Guia', 'Orientaciones para organizar actividades', 'https://example.com/recursos/organizacion', 15),
    ('Habitos de descanso', 'Articulo', 'Recomendaciones generales de higiene del sueno', 'https://example.com/recursos/descanso', 8),
    ('Pausas activas', 'Video', 'Ejercicios de pausa durante el dia', 'https://example.com/recursos/pausas', 7),
    ('Diario emocional', 'Guia', 'Plantilla para registrar emociones', 'https://example.com/recursos/diario', 12),
    ('Tecnicas de calma', 'Audio', 'Practica guiada de relajacion', 'https://example.com/recursos/calma', 10);
GO

-- 17. recomendacion_recurso (8 registros)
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

-- 18. consentimiento_datos (9 registros)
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

-- 19. plan_terapeutico (6 registros)
INSERT INTO plan_terapeutico (id_vinculo, fecha_inicio, fecha_fin, descripcion, estado_plan)
VALUES
    (1, '2026-11-02', NULL, 'Plan de seguimiento de estres y registro emocional', 'Activo'),
    (2, '2026-11-04', NULL, 'Plan de organizacion y autocuidado', 'Activo'),
    (3, '2026-11-06', NULL, 'Plan de habitos de descanso', 'Activo'),
    (4, '2026-11-07', NULL, 'Plan de equilibrio entre actividad y descanso', 'Activo'),
    (5, '2026-11-08', NULL, 'Plan de regulacion emocional', 'Activo'),
    (6, '2026-09-20', '2026-10-15', 'Plan previo de seguimiento', 'Finalizado');
GO

-- 20. objetivo_terapeutico (9 registros)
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

-- 21. contacto_emergencia (5 registros)
INSERT INTO contacto_emergencia (id_paciente, nombre, parentesco, telefono, autorizado_contacto)
VALUES
    (1, 'Elena Salazar', 'Madre', '911000001', 1),
    (2, 'Miguel Vargas', 'Padre', '911000002', 1),
    (3, 'Rosa Medina', 'Madre', '911000003', 1),
    (4, 'Daniel Flores', 'Hermano', '911000004', 1),
    (5, 'Laura Ramos', 'Hermana', '911000005', 0);
GO

-- 22. plan_seguridad (3 registros)
INSERT INTO plan_seguridad (id_vinculo, senales_alerta, acciones_recomendadas, fecha_actualizacion)
VALUES
    (1, 'Tension persistente y dificultad para descansar', 'Solicitar apoyo al profesional y contactar a persona de confianza', '2026-11-23'),
    (3, 'Cambios importantes en la rutina de descanso', 'Contactar al especialista y revisar el plan de seguimiento', '2026-11-24'),
    (5, 'Aumento de malestar reportado', 'Buscar apoyo profesional oportuno y utilizar contactos autorizados', '2026-11-22');
GO

-- 23. evento_crisis (3 registros)
INSERT INTO evento_crisis (id_paciente, id_registro, fecha_crisis, intensidad, descripcion)
VALUES
    (1, 4, '2026-11-22 20:30:00', 7, 'Evento de prueba con solicitud de apoyo profesional'),
    (3, 9, '2026-11-18 22:30:00', 5, 'Evento simulado de malestar emocional'),
    (5, 15, '2026-11-21 18:00:00', 8, 'Evento de prueba que requiere seguimiento');
GO

-- 24. intervencion_alerta (3 registros)
INSERT INTO intervencion_alerta (id_alerta, id_especialista, accion_realizada, fecha_intervencion, resultado)
VALUES
    (1, 1, 'Contacto de seguimiento y orientacion inicial', '2026-11-23 11:00:00', 'Atendido'),
    (2, 2, 'Revision de habitos y plan de descanso', '2026-11-24 12:30:00', 'En seguimiento'),
    (3, 3, 'Revision inicial y preparacion de contacto', '2026-11-22 08:00:00', 'Pendiente de contacto');
GO

-- 25. evaluacion_clinica (6 registros)
INSERT INTO evaluacion_clinica (id_sesion, instrumento, puntuacion, interpretacion, fecha_evaluacion)
VALUES
    (1, 'Cuestionario interno de bienestar', 18, 'Resultado simulado de linea base', '2026-11-05'),
    (2, 'Cuestionario interno de bienestar', 15, 'Resultado simulado de seguimiento', '2026-11-12'),
    (4, 'Cuestionario interno de autocuidado', 20, 'Resultado simulado inicial', '2026-11-09'),
    (6, 'Cuestionario interno de descanso', 14, 'Resultado simulado inicial', '2026-11-13'),
    (8, 'Cuestionario interno de bienestar', 19, 'Resultado simulado inicial', '2026-11-11'),
    (9, 'Cuestionario interno de bienestar', 16, 'Resultado simulado inicial', '2026-11-14');
GO

-- 26. avance_objetivo (10 registros)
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

-- 27. ejecucion_tarea (7 registros)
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

-- 28. uso_recurso (10 registros)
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

-- 29. preferencia_notificacion (9 registros)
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

-- 30. auditoria_acceso (12 registros)
INSERT INTO auditoria_acceso (id_usuario, accion, entidad_afectada, fecha_hora, resultado)
VALUES
    (1, 'Inicio de sesion', 'usuario', '2026-11-26 08:10:00', 'Exito'),
    (1, 'Consulta de reportes', 'analisis_ia', '2026-11-26 08:20:00', 'Exito'),
    (2, 'Inicio de sesion', 'usuario', '2026-11-22 19:50:00', 'Exito'),
    (2, 'Crear registro', 'registro_emocional', '2026-11-22 20:15:00', 'Exito'),
    (3, 'Inicio de sesion', 'usuario', '2026-11-24 18:50:00', 'Exito'),
    (4, 'Consultar recurso', 'recurso_apoyo', '2026-11-25 20:50:00', 'Exito'),
    (5, 'Actualizar tarea', 'tarea_terapeutica', '2026-11-20 17:35:00', 'Exito'),
    (6, 'Crear registro', 'registro_emocional', '2026-11-26 21:00:00', 'Exito'),
    (7, 'Consultar alerta', 'alerta_riesgo', '2026-11-23 10:45:00', 'Exito'),
    (8, 'Consultar alerta', 'alerta_riesgo', '2026-11-24 12:00:00', 'Exito'),
    (9, 'Consultar alerta', 'alerta_riesgo', '2026-11-22 08:00:00', 'Exito'),
    (3, 'Inicio de sesion', 'usuario', '2026-11-26 23:00:00', 'Error');
GO

-- FIN DE LA CARGA DE DATOS. Utilizar 03_VERIFICACION_DATOS_SERENA.sql para comprobarla.

-- @sql-erd-layout: {"rol":{"x":60,"y":60},"usuario":{"x":440,"y":60},"paciente":{"x":820,"y":60},"especialista":{"x":60,"y":340},"vinculo_terapeutico":{"x":440,"y":340},"sesion_terapeutica":{"x":820,"y":340},"emocion":{"x":60,"y":620},"registro_emocional":{"x":440,"y":620},"disparador":{"x":820,"y":620},"registro_disparador":{"x":60,"y":900},"habito_diario":{"x":440,"y":900},"tarea_terapeutica":{"x":820,"y":900},"analisis_ia":{"x":60,"y":1180},"alerta_riesgo":{"x":440,"y":1180},"notificacion":{"x":820,"y":1180},"recurso_apoyo":{"x":60,"y":1460},"recomendacion_recurso":{"x":440,"y":1460},"consentimiento_datos":{"x":820,"y":1460},"plan_terapeutico":{"x":60,"y":1740},"objetivo_terapeutico":{"x":440,"y":1740},"contacto_emergencia":{"x":820,"y":1740},"plan_seguridad":{"x":60,"y":2020},"evento_crisis":{"x":440,"y":2020},"intervencion_alerta":{"x":820,"y":2020},"evaluacion_clinica":{"x":60,"y":2300},"avance_objetivo":{"x":440,"y":2300},"ejecucion_tarea":{"x":820,"y":2300},"uso_recurso":{"x":60,"y":2580},"preferencia_notificacion":{"x":440,"y":2580},"auditoria_acceso":{"x":820,"y":2580}}
