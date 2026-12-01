USE SERENA;
GO

-- =====================================================================
-- CONSULTA 01
-- Descripción: Obtiene el resumen de los pacientes que tiene asignados 
-- un especialista (ID 1) y cuándo fue su última sesión, para agilizar 
-- la recapitulación previa a la consulta.
-- UH asociada: UH-01: Panel de resumen del paciente
-- =====================================================================
SELECT 
    e.id_especialista,
    ue.nombres AS especialista_nombre,
    up.nombres AS paciente_nombre,
    up.apellidos AS paciente_apellido,
    p.condicion_principal,
    MAX(s.fecha_hora_sesion) AS ultima_sesion
FROM especialista e
INNER JOIN usuario ue ON e.id_usuario = ue.id_usuario
INNER JOIN vinculo_terapeutico v ON e.id_especialista = v.id_especialista
INNER JOIN paciente p ON v.id_paciente = p.id_paciente
INNER JOIN usuario up ON p.id_usuario = up.id_usuario
LEFT JOIN sesion_terapeutica s ON v.id_vinculo = s.id_vinculo AND s.estado_sesion = 'Realizada'
WHERE e.id_especialista = 1 
GROUP BY e.id_especialista, ue.nombres, up.nombres, up.apellidos, p.condicion_principal
ORDER BY ultima_sesion DESC;
GO

-- =====================================================================
-- CONSULTA 02
-- Descripción: Muestra las alertas generadas por el sistema de IA que 
-- aún no han sido atendidas por el especialista logueado (ID 1), para 
-- que pueda intervenir oportunamente.
-- UH asociada: UH-02: Alertas de riesgo temprano
-- =====================================================================
SELECT 
    al.id_alerta,
    up.nombres AS paciente_nombre,
    up.apellidos AS paciente_apellido,
    a.nivel_riesgo,
    al.tipo_alerta,
    al.descripcion,
    al.fecha_generacion
FROM alerta_riesgo al
INNER JOIN analisis_ia a ON al.id_analisis = a.id_analisis
INNER JOIN paciente p ON a.id_paciente = p.id_paciente
INNER JOIN usuario up ON p.id_usuario = up.id_usuario
WHERE al.id_especialista = 1 
  AND al.estado_alerta IN ('Pendiente', 'En seguimiento')
ORDER BY a.nivel_riesgo DESC, al.fecha_generacion DESC;
GO

-- =====================================================================
-- CONSULTA 03
-- Descripción: Permite al especialista ver el progreso de las tareas 
-- y el porcentaje de avance de los objetivos de sus pacientes.
-- UH asociada: UH-03: Gestión de tareas terapéuticas
-- =====================================================================
SELECT 
    u.nombres AS paciente_nombre,
    t.titulo AS tarea,
    t.estado_tarea,
    t.fecha_limite,
    o.titulo AS objetivo,
    AVG(av.porcentaje_avance) AS avance_promedio_objetivo
FROM tarea_terapeutica t
INNER JOIN vinculo_terapeutico v ON t.id_vinculo = v.id_vinculo
INNER JOIN paciente p ON v.id_paciente = p.id_paciente
INNER JOIN usuario u ON p.id_usuario = u.id_usuario
LEFT JOIN plan_terapeutico pt ON v.id_vinculo = pt.id_vinculo
LEFT JOIN objetivo_terapeutico o ON pt.id_plan = o.id_plan
LEFT JOIN avance_objetivo av ON o.id_objetivo = av.id_objetivo
WHERE v.id_especialista = 1
GROUP BY u.nombres, t.titulo, t.estado_tarea, t.fecha_limite, o.titulo
ORDER BY t.fecha_limite ASC;
GO

-- =====================================================================
-- CONSULTA 04
-- Descripción: Lista únicamente los pacientes vinculados al especialista 
-- logueado (ID 2) que se encuentran activos, para gestionar su carga.
-- UH asociada: UH-04: Gestión de carga de pacientes
-- =====================================================================

CREATE FUNCTION fn_pacientes_por_especialista (@id_especialista INT)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        p.id_paciente,
        u.nombres, 
        u.apellidos, 
        u.correo_electronico,
        v.frecuencia_sesion,
        v.estado_vinculo
    FROM paciente p
    INNER JOIN usuario u ON p.id_usuario = u.id_usuario
    INNER JOIN vinculo_terapeutico v ON p.id_paciente = v.id_paciente
    WHERE v.id_especialista = @id_especialista 
      AND v.estado_vinculo = 'Activo'
);
GO

SELECT * 
FROM dbo.fn_pacientes_por_especialista(1) -- Le pasas el ID del especialista
ORDER BY apellidos ASC;


-- =====================================================================
-- CONSULTA 05
-- Descripción: Muestra las preferencias de notificación (recordatorios) 
-- que los pacientes tienen activas para fomentar su adherencia.
-- UH asociada: UH-05: Recordatorios automáticos para pacientes
-- =====================================================================
SELECT 
    u.nombres, 
    u.apellidos, 
    pn.tipo_notificacion, 
    pn.canal, 
    pn.frecuencia
FROM preferencia_notificacion pn
INNER JOIN usuario u ON pn.id_usuario = u.id_usuario
WHERE pn.activo = 1 
  AND pn.tipo_notificacion = 'Recordatorio';
GO

-- =====================================================================
-- CONSULTA 06
-- Descripción: Extrae el historial de observaciones clínicas registradas 
-- al finalizar las sesiones de un paciente específico (ID 1), ordenadas 
-- cronológicamente para revisar su evolución.
-- UH asociada: UH-06: Registro de observaciones clínicas
-- =====================================================================
SELECT 
    s.fecha_hora_sesion,
    ue.nombres AS especialista,
    s.observaciones_clinicas
FROM sesion_terapeutica s
INNER JOIN vinculo_terapeutico v ON s.id_vinculo = v.id_vinculo
INNER JOIN especialista e ON v.id_especialista = e.id_especialista
INNER JOIN usuario ue ON e.id_usuario = ue.id_usuario
WHERE v.id_paciente = 1 
  AND s.observaciones_clinicas IS NOT NULL
ORDER BY s.fecha_hora_sesion DESC;
GO

-- =====================================================================
-- CONSULTA 07
-- Descripción: Muestra los análisis de IA generados recientemente que 
-- el especialista debe revisar antes de tomar una decisión clínica.
-- UH asociada: UH-07: Validación de resumen clínico IA
-- =====================================================================
SELECT 
    a.id_analisis,
    u.nombres AS paciente,
    a.fecha_analisis,
    a.nivel_riesgo,
    a.patron_detectado,
    a.resumen_clinico,
    a.version_modelo
FROM analisis_ia a
INNER JOIN paciente p ON a.id_paciente = p.id_paciente
INNER JOIN usuario u ON p.id_usuario = u.id_usuario
WHERE a.fecha_analisis >= '2026-11-20' -- Simulando análisis no validados aún
ORDER BY a.fecha_analisis DESC;
GO

-- =====================================================================
-- CONSULTA 08
-- Descripción: Cuenta cuántos registros emocionales se han hecho por 
-- cada canal (Texto, Audio) para evaluar si la función de registro 
-- rápido está siendo utilizada.
-- UH asociada: UH-08: Registro rápido de emociones
-- =====================================================================
SELECT 
    canal_registro,
    COUNT(id_registro) AS total_registros
FROM registro_emocional
GROUP BY canal_registro
ORDER BY total_registros DESC;
GO

-- =====================================================================
-- CONSULTA 09
-- Descripción: Identifica qué situaciones (disparadores) afectan más 
-- al paciente (ID 1) al registrar sus emociones.
-- UH asociada: UH-09: Asociación de disparadores emocionales
-- =====================================================================
SELECT 
    d.nombre_disparador,
    COUNT(rd.id_registro) AS frecuencia
FROM disparador d
INNER JOIN registro_disparador rd ON d.id_disparador = rd.id_disparador
INNER JOIN registro_emocional re ON rd.id_registro = re.id_registro
WHERE re.id_paciente = 1
GROUP BY d.nombre_disparador
ORDER BY frecuencia DESC;
GO

-- =====================================================================
-- CONSULTA 10
-- Descripción: Muestra qué recursos ha usado un paciente y cuáles le 
-- fueron recomendados, para medir la efectividad del apoyo inmediato.
-- UH asociada: UH-10: Acceso a recursos de apoyo inmediato
-- =====================================================================
SELECT 
    r.titulo, 
    r.tipo_recurso, 
    ur.fecha_uso, 
    ur.valoracion
FROM recurso_apoyo r
INNER JOIN uso_recurso ur ON r.id_recurso = ur.id_recurso
WHERE ur.id_paciente = 1
ORDER BY ur.fecha_uso DESC;
GO

-- =====================================================================
-- CONSULTA 11
-- Descripción: Compara los días con menos de 7 horas de sueño con la 
-- intensidad emocional registrada, para mostrarle al paciente sus patrones.
-- UH asociada: UH-11: Visualización de patrones de bienestar
-- =====================================================================
SELECT 
    h.fecha_habito,
    h.horas_sueno,
    re.intensidad AS intensidad_emocional,
    em.nombre_emocion
FROM habito_diario h
LEFT JOIN registro_emocional re ON h.id_paciente = re.id_paciente 
    AND CAST(h.fecha_habito AS DATE) = CAST(re.fecha_hora_registro AS DATE)
LEFT JOIN emocion em ON re.id_emocion = em.id_emocion
WHERE h.id_paciente = 1 
  AND h.horas_sueno < 7
ORDER BY h.fecha_habito DESC;
GO

-- =====================================================================
-- CONSULTA 12
-- Descripción: Muestra las tareas que le asignaron al paciente logueado 
-- (ID 1) para que pueda ver qué le falta completar en su aplicación.
-- UH asociada: UH-12: Cumplimiento de tareas terapéuticas
-- =====================================================================
SELECT 
    t.titulo,
    t.descripcion,
    t.fecha_limite,
    t.estado_tarea,
    t.comentario_paciente
FROM tarea_terapeutica t
INNER JOIN vinculo_terapeutico v ON t.id_vinculo = v.id_vinculo
INNER JOIN paciente p ON v.id_paciente = p.id_paciente
WHERE p.id_paciente = 1 
ORDER BY 
    CASE WHEN t.estado_tarea = 'Pendiente' THEN 1 ELSE 2 END, 
    t.fecha_limite ASC;
GO

-- =====================================================================
-- CONSULTA 13
-- Descripción: Lista las notificaciones no invasivas (recordatorios de 
-- registro) enviadas al usuario, para saber si está cumpliendo su rutina.
-- UH asociada: UH-13: Notificaciones de registro no invasivas
-- =====================================================================
SELECT 
    n.titulo,
    n.mensaje,
    n.fecha_envio,
    n.tipo_notificacion
FROM notificacion n
WHERE n.id_usuario = 2 -- Simulando al usuario del paciente 1
ORDER BY n.fecha_envio DESC;
GO

-- =====================================================================
-- CONSULTA 14
-- Descripción: Verifica si un paciente (ID 2) ha aceptado los términos 
-- y si los ha revocado, para proteger su privacidad (Ley de datos).
-- UH asociada: UH-14: Gestión de consentimiento de datos
-- =====================================================================
SELECT 
    u.nombres,
    u.apellidos,
    c.tipo_consentimiento,
    c.fecha_aceptacion,
    c.fecha_revocacion,
    CASE 
        WHEN c.fecha_revocacion IS NULL THEN 'Vigente'
        ELSE 'Revocado'
    END AS estado_consentimiento
FROM usuario u
INNER JOIN paciente p ON u.id_usuario = p.id_usuario
INNER JOIN consentimiento_datos c ON u.id_usuario = c.id_usuario
WHERE p.id_paciente = 2; 
GO

-- =====================================================================
-- CONSULTA 15
-- Descripción: Muestra los registros emocionales pasados del paciente 
-- (ID 1) ordenados por fecha para que pueda visualizar su progreso.
-- UH asociada: UH-15: Historial de registros emocionales
-- =====================================================================
SELECT 
    re.fecha_hora_registro,
    em.nombre_emocion,
    re.intensidad,
    re.canal_registro
FROM registro_emocional re
INNER JOIN emocion em ON re.id_emocion = em.id_emocion
WHERE re.id_paciente = 1
ORDER BY re.fecha_hora_registro DESC;
GO

-- =====================================================================
-- CONSULTA 16
-- Descripción: Agrupa los registros emocionales de la última semana de 
-- cada paciente para generar el puntaje promedio que alimenta a la IA.
-- UH asociada: UH-16: Análisis periódico y puntaje de riesgo
-- =====================================================================

CREATE FUNCTION fn_clasificar_riesgo (@puntaje DECIMAL(10,2))
RETURNS VARCHAR(20)
AS
BEGIN
    DECLARE @nivel VARCHAR(20);
    IF @puntaje >= 70 SET @nivel = 'Riesgo Alto';
    ELSE IF @puntaje >= 40 SET @nivel = 'Riesgo Medio';
    ELSE SET @nivel = 'Riesgo Bajo';
    RETURN @nivel;
END;
GO

SELECT 
    a.id_analisis,
    u.nombres AS paciente,
    a.puntaje_riesgo,
    dbo.fn_clasificar_riesgo(a.puntaje_riesgo) AS clasificacion -- ¡Aquí usas la función!
FROM analisis_ia a
INNER JOIN paciente p ON a.id_paciente = p.id_paciente
INNER JOIN usuario u ON p.id_usuario = u.id_usuario;


-- =====================================================================
-- CONSULTA 17
-- Descripción: Muestra quién ha accedido a datos clínicos y qué acción 
-- realizó, para garantizar la confidencialidad de los datos.
-- UH asociada: UH-17: Confidencialidad y auditoría de acceso
-- =====================================================================
SELECT 
    a.fecha_hora,
    u.nombres + ' ' + u.apellidos AS usuario_responsable,
    r.nombre_rol,
    a.accion,
    a.entidad_afectada,
    a.resultado
FROM auditoria_acceso a
INNER JOIN usuario u ON a.id_usuario = u.id_usuario
INNER JOIN rol r ON u.id_rol = r.id_rol
ORDER BY a.fecha_hora DESC;
GO

-- =====================================================================
-- CONSULTA 18
-- Descripción: Muestra la relación entre especialistas y pacientes, 
-- incluyendo las fechas de inicio y fin para mantener la trazabilidad.
-- UH asociada: UH-18: Registro del vínculo terapéutico
-- =====================================================================
SELECT 
    v.id_vinculo,
    ue.nombres AS especialista,
    ue.apellidos AS especialista_apellido,
    up.nombres AS paciente,
    up.apellidos AS paciente_apellido,
    v.fecha_inicio,
    v.fecha_fin,
    v.estado_vinculo
FROM vinculo_terapeutico v
INNER JOIN especialista e ON v.id_especialista = e.id_especialista
INNER JOIN usuario ue ON e.id_usuario = ue.id_usuario
INNER JOIN paciente p ON v.id_paciente = p.id_paciente
INNER JOIN usuario up ON p.id_usuario = up.id_usuario
ORDER BY v.estado_vinculo ASC, v.fecha_inicio DESC;
GO
