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
-- Datos 100% ficticios y solo para fines academicos.
-- Ejecutar UNA SOLA VEZ, DESPUES de crear las 30 tablas, sobre SERENA VACIA.


-- FIN DE LA CARGA DE DATOS. Utilizar 03_VERIFICACION_DATOS_SERENA.sql para comprobarla.

-- @sql-erd-layout: {"rol":{"x":60,"y":60},"usuario":{"x":440,"y":60},"paciente":{"x":820,"y":60},"especialista":{"x":60,"y":340},"vinculo_terapeutico":{"x":440,"y":340},"sesion_terapeutica":{"x":820,"y":340},"emocion":{"x":60,"y":620},"registro_emocional":{"x":440,"y":620},"disparador":{"x":820,"y":620},"registro_disparador":{"x":60,"y":900},"habito_diario":{"x":440,"y":900},"tarea_terapeutica":{"x":820,"y":900},"analisis_ia":{"x":60,"y":1180},"alerta_riesgo":{"x":440,"y":1180},"notificacion":{"x":820,"y":1180},"recurso_apoyo":{"x":60,"y":1460},"recomendacion_recurso":{"x":440,"y":1460},"consentimiento_datos":{"x":820,"y":1460},"plan_terapeutico":{"x":60,"y":1740},"objetivo_terapeutico":{"x":440,"y":1740},"contacto_emergencia":{"x":820,"y":1740},"plan_seguridad":{"x":60,"y":2020},"evento_crisis":{"x":440,"y":2020},"intervencion_alerta":{"x":820,"y":2020},"evaluacion_clinica":{"x":60,"y":2300},"avance_objetivo":{"x":440,"y":2300},"ejecucion_tarea":{"x":820,"y":2300},"uso_recurso":{"x":60,"y":2580},"preferencia_notificacion":{"x":440,"y":2580},"auditoria_acceso":{"x":820,"y":2580}}
