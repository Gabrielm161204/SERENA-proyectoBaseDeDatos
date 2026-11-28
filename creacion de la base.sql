CREATE DATABASE SERENA;
GO

USE SERENA;
GO

-- 1. CREACION DE TABLAS Y DEFINICION DE RESTRICCIONES
-- Primero se crean las tablas padre, luego las tablas dependientes.
-- Los valores permitidos en los CHECK coinciden con los usados en 'carga de datos.sql'.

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
    canal_registro VARCHAR(30) NOT NULL,
    fecha_hora_registro DATETIME2(0) NOT NULL CONSTRAINT DF_registro_emocional_fecha DEFAULT SYSDATETIME(),
    CONSTRAINT PK_registro_emocional PRIMARY KEY (id_registro),
    CONSTRAINT FK_registro_emocional_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT FK_registro_emocional_emocion_id_emocion FOREIGN KEY (id_emocion) REFERENCES emocion (id_emocion),
    CONSTRAINT CK_registro_emocional_intensidad CHECK (intensidad BETWEEN 1 AND 10),
    CONSTRAINT CK_registro_emocional_canal CHECK (canal_registro IN ('Texto','Audio','Formulario'))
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
    CONSTRAINT UQ_habito_diario_paciente_fecha UNIQUE (id_paciente, fecha_habito),
    CONSTRAINT FK_habito_diario_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
    CONSTRAINT CK_habito_diario_horas_sueno CHECK (horas_sueno IS NULL OR horas_sueno BETWEEN 0 AND 24),
    CONSTRAINT CK_habito_diario_calidad_sueno CHECK (calidad_sueno IS NULL OR calidad_sueno BETWEEN 1 AND 5),
    CONSTRAINT CK_habito_diario_comidas CHECK (comidas_realizadas IS NULL OR comidas_realizadas BETWEEN 0 AND 10),
    CONSTRAINT CK_habito_diario_actividad CHECK (minutos_actividad_fisica IS NULL OR minutos_actividad_fisica >= 0)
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
    estado_tarea VARCHAR(30) NOT NULL CONSTRAINT DF_tarea_estado_tarea DEFAULT 'Pendiente',
    fecha_completado DATE NULL,
    comentario_paciente VARCHAR(MAX) NULL,
    CONSTRAINT PK_tarea_terapeutica PRIMARY KEY (id_tarea),
    CONSTRAINT FK_tarea_terapeutica_vinculo_terapeutico_id_vinculo FOREIGN KEY (id_vinculo) REFERENCES vinculo_terapeutico (id_vinculo),
    CONSTRAINT CK_tarea_estado_tarea CHECK (estado_tarea IN ('Pendiente','En progreso','Completada','Vencida')),
    CONSTRAINT CK_tarea_fecha_limite CHECK (fecha_limite IS NULL OR fecha_limite >= fecha_asignacion)
);
GO

-- 13. Tabla analisis_ia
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

-- 14. Tabla alerta_riesgo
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

-- 15. Tabla notificacion
CREATE TABLE notificacion (
    id_notificacion INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    tipo_notificacion VARCHAR(150) NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    mensaje VARCHAR(MAX) NOT NULL,
    fecha_envio DATETIME2(0) NOT NULL CONSTRAINT DF_notificacion_fecha_envio DEFAULT SYSDATETIME(),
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
    CONSTRAINT PK_recurso_apoyo PRIMARY KEY (id_recurso),
    CONSTRAINT CK_recurso_apoyo_duracion CHECK (duracion_minutos IS NULL OR duracion_minutos > 0)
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
    fecha_recomendacion DATETIME2(0) NOT NULL CONSTRAINT DF_recomendacion_recurso_fecha DEFAULT SYSDATETIME(),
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
    fecha_aceptacion DATETIME2(0) NOT NULL CONSTRAINT DF_consentimiento_fecha_aceptacion DEFAULT SYSDATETIME(),
    fecha_revocacion DATETIME2(0) NULL,
    CONSTRAINT PK_consentimiento_datos PRIMARY KEY (id_consentimiento),
    CONSTRAINT UQ_consentimiento_usuario_tipo_version UNIQUE (id_usuario, tipo_consentimiento, version_politica),
    CONSTRAINT FK_consentimiento_datos_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario),
    CONSTRAINT CK_consentimiento_fecha_revocacion CHECK (fecha_revocacion IS NULL OR fecha_revocacion >= fecha_aceptacion)
);
GO

-- 19. Tabla plan_terapeutico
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

-- 20. Tabla objetivo_terapeutico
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

-- 21. Tabla contacto_emergencia (entidad adicional)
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
    CONSTRAINT FK_evento_crisis_registro_emocional_id_registro FOREIGN KEY (id_registro) REFERENCES registro_emocional (id_registro),
    CONSTRAINT CK_evento_crisis_intensidad CHECK (intensidad IS NULL OR intensidad BETWEEN 1 AND 10)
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
    CONSTRAINT FK_evaluacion_clinica_sesion_terapeutica_id_sesion FOREIGN KEY (id_sesion) REFERENCES sesion_terapeutica (id_sesion),
    CONSTRAINT CK_evaluacion_clinica_puntuacion CHECK (puntuacion IS NULL OR puntuacion >= 0)
);
GO

-- 26. Tabla avance_objetivo (entidad adicional)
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

-- 27. Tabla ejecucion_tarea (entidad adicional)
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

-- 28. Tabla uso_recurso (entidad adicional)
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

-- 29. Tabla preferencia_notificacion (entidad adicional)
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

-- 30. Tabla auditoria_acceso (entidad adicional)
CREATE TABLE auditoria_acceso (
    id_auditoria INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    accion VARCHAR(150) NULL,
    entidad_afectada VARCHAR(150) NULL,
    fecha_hora DATETIME2(0) NULL CONSTRAINT DF_auditoria_acceso_fecha DEFAULT SYSDATETIME(),
    resultado VARCHAR(150) NULL,
    CONSTRAINT PK_auditoria_acceso PRIMARY KEY (id_auditoria),
    CONSTRAINT FK_auditoria_acceso_usuario_id_usuario FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);
GO

-- 2. INDICES SOBRE CLAVES FORANEAS Y CONSULTAS FRECUENTES
CREATE INDEX IX_usuario_id_rol ON usuario (id_rol);
CREATE INDEX IX_vinculo_id_paciente ON vinculo_terapeutico (id_paciente);
CREATE INDEX IX_vinculo_id_especialista ON vinculo_terapeutico (id_especialista);
CREATE INDEX IX_sesion_vinculo_fecha ON sesion_terapeutica (id_vinculo, fecha_hora_sesion);
CREATE INDEX IX_registro_paciente_fecha ON registro_emocional (id_paciente, fecha_hora_registro DESC);
CREATE INDEX IX_registro_id_emocion ON registro_emocional (id_emocion);
CREATE INDEX IX_registro_disparador_id_disparador ON registro_disparador (id_disparador);
CREATE INDEX IX_tarea_id_vinculo ON tarea_terapeutica (id_vinculo);
CREATE INDEX IX_analisis_paciente_fecha ON analisis_ia (id_paciente, fecha_analisis DESC);
CREATE INDEX IX_alerta_id_analisis ON alerta_riesgo (id_analisis);
CREATE INDEX IX_alerta_estado ON alerta_riesgo (estado_alerta) INCLUDE (id_especialista);
CREATE INDEX IX_notificacion_usuario_fecha ON notificacion (id_usuario, fecha_envio DESC);
CREATE INDEX IX_recomendacion_id_paciente ON recomendacion_recurso (id_paciente);
CREATE INDEX IX_recomendacion_id_recurso ON recomendacion_recurso (id_recurso);
CREATE INDEX IX_plan_id_vinculo ON plan_terapeutico (id_vinculo);
CREATE INDEX IX_objetivo_id_plan ON objetivo_terapeutico (id_plan);
CREATE INDEX IX_auditoria_usuario_fecha ON auditoria_acceso (id_usuario, fecha_hora DESC);
GO
