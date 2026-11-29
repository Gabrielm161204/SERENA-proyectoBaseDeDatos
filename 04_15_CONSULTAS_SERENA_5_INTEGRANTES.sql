USE SERENA;
GO

-- INTEGRANTE 1: USUARIOS, ROLES Y CONSENTIMIENTOS

-- CONSULTA 01: Lista de usuarios con su rol y estado.
-- Teoria: SELECT, INNER JOIN, ORDER BY.
SELECT
    u.id_usuario,
    u.nombres,
    u.apellidos,
    u.correo_electronico,
    r.nombre_rol,
    u.estado_cuenta
FROM usuario u
INNER JOIN rol r ON r.id_rol = u.id_rol
ORDER BY r.nombre_rol, u.apellidos;
GO

-- CONSULTA 02: Roles que tienen por lo menos dos usuarios.
-- Teoria: LEFT JOIN, COUNT, GROUP BY, HAVING.
SELECT
    r.nombre_rol,
    COUNT(u.id_usuario) AS total_usuarios
FROM rol r
LEFT JOIN usuario u ON u.id_rol = r.id_rol
GROUP BY r.id_rol, r.nombre_rol
HAVING COUNT(u.id_usuario) >= 2
ORDER BY total_usuarios DESC;
GO

-- CONSULTA 03: Usuarios activos con algun consentimiento no revocado.
-- Teoria: subconsulta correlacionada con EXISTS e IS NULL.
SELECT
    u.id_usuario,
    u.nombres,
    u.apellidos,
    u.correo_electronico
FROM usuario u
WHERE u.estado_cuenta = 'Activo'
  AND EXISTS (
      SELECT 1
      FROM consentimiento_datos c
      WHERE c.id_usuario = u.id_usuario
        AND c.fecha_revocacion IS NULL
  )
ORDER BY u.apellidos;
GO

-- INTEGRANTE 2: ATENCION Y SESIONES TERAPEUTICAS

-- CONSULTA 04: Sesiones realizadas con paciente y especialista.
-- Teoria: INNER JOIN de tablas relacionadas, WHERE y ORDER BY.
SELECT
    s.id_sesion,
    up.nombres AS paciente_nombres,
    up.apellidos AS paciente_apellidos,
    ue.nombres AS especialista_nombres,
    ue.apellidos AS especialista_apellidos,
    s.fecha_hora_sesion,
    s.duracion_minutos,
    s.modalidad
FROM sesion_terapeutica s
INNER JOIN vinculo_terapeutico v ON v.id_vinculo = s.id_vinculo
INNER JOIN paciente p ON p.id_paciente = v.id_paciente
INNER JOIN usuario up ON up.id_usuario = p.id_usuario
INNER JOIN especialista e ON e.id_especialista = v.id_especialista
INNER JOIN usuario ue ON ue.id_usuario = e.id_usuario
WHERE s.estado_sesion = 'Realizada'
ORDER BY s.fecha_hora_sesion DESC;
GO

-- CONSULTA 05: Especialistas con al menos dos sesiones realizadas.
-- Teoria: COUNT, GROUP BY, HAVING, INNER JOIN.
SELECT
    e.id_especialista,
    u.nombres,
    u.apellidos,
    COUNT(s.id_sesion) AS sesiones_realizadas
FROM especialista e
INNER JOIN usuario u ON u.id_usuario = e.id_usuario
INNER JOIN vinculo_terapeutico v ON v.id_especialista = e.id_especialista
INNER JOIN sesion_terapeutica s ON s.id_vinculo = v.id_vinculo
WHERE s.estado_sesion = 'Realizada'
GROUP BY e.id_especialista, u.nombres, u.apellidos
HAVING COUNT(s.id_sesion) >= 2
ORDER BY sesiones_realizadas DESC;
GO

-- CONSULTA 06: Sesiones programadas desde el 27 de noviembre de 2026.
-- Teoria: WHERE con AND, comparacion de fechas y ORDER BY.
-- Fecha fija para reproducir el mismo resultado en la sustentacion.
SELECT
    s.id_sesion,
    u.nombres AS paciente_nombres,
    u.apellidos AS paciente_apellidos,
    s.fecha_hora_sesion,
    s.modalidad,
    s.estado_sesion
FROM sesion_terapeutica s
INNER JOIN vinculo_terapeutico v ON v.id_vinculo = s.id_vinculo
INNER JOIN paciente p ON p.id_paciente = v.id_paciente
INNER JOIN usuario u ON u.id_usuario = p.id_usuario
WHERE s.estado_sesion = 'Programada'
  AND s.fecha_hora_sesion >= '2026-11-27'
ORDER BY s.fecha_hora_sesion ASC;
GO

-- INTEGRANTE 3: EVENTOS DE CRISIS Y HABITOS
-- Nota: las consultas sobre registros emocionales (intensidad >= 7 y
-- intensidad sobre el promedio del paciente) se resuelven en MongoDB,
-- ver coleccion-mongodb.js.

-- CONSULTA 07: Eventos de crisis con intensidad alta (>= 7).
-- Teoria: WHERE, INNER JOIN y ORDER BY.
-- La intensidad es solo un dato registrado, no un diagnostico.
SELECT
    ec.id_crisis,
    u.nombres,
    u.apellidos,
    ec.intensidad,
    ec.fecha_crisis,
    ec.descripcion
FROM evento_crisis ec
INNER JOIN paciente p ON p.id_paciente = ec.id_paciente
INNER JOIN usuario u ON u.id_usuario = p.id_usuario
WHERE ec.intensidad >= 7
ORDER BY ec.intensidad DESC, ec.fecha_crisis DESC;
GO

-- CONSULTA 08: Pacientes con promedio de sueno menor de siete horas.
-- Teoria: AVG, GROUP BY y HAVING sobre valores decimales.
SELECT
    p.id_paciente,
    u.nombres,
    u.apellidos,
    AVG(h.horas_sueno) AS promedio_horas_sueno
FROM paciente p
INNER JOIN usuario u ON u.id_usuario = p.id_usuario
INNER JOIN habito_diario h ON h.id_paciente = p.id_paciente
GROUP BY p.id_paciente, u.nombres, u.apellidos
HAVING AVG(h.horas_sueno) < 7
ORDER BY promedio_horas_sueno ASC;
GO

-- CONSULTA 09: Habitos cuya calidad de sueno esta bajo el promedio de su paciente.
-- Teoria: subconsulta escalar correlacionada y AVG.
SELECT
    h.id_habito,
    u.nombres,
    u.apellidos,
    h.fecha_habito,
    h.calidad_sueno
FROM habito_diario h
INNER JOIN paciente p ON p.id_paciente = h.id_paciente
INNER JOIN usuario u ON u.id_usuario = p.id_usuario
WHERE h.calidad_sueno < (
    SELECT AVG(CAST(h2.calidad_sueno AS DECIMAL(5,2)))
    FROM habito_diario h2
    WHERE h2.id_paciente = h.id_paciente
)
ORDER BY h.calidad_sueno ASC, h.fecha_habito DESC;
GO

-- INTEGRANTE 4: PLANES, OBJETIVOS Y TAREAS

-- CONSULTA 10: Planes terapeuticos activos con paciente y especialista.
-- Teoria: INNER JOIN, WHERE y ORDER BY.
SELECT
    pt.id_plan,
    up.nombres AS paciente_nombres,
    up.apellidos AS paciente_apellidos,
    ue.nombres AS especialista_nombres,
    ue.apellidos AS especialista_apellidos,
    pt.fecha_inicio,
    pt.estado_plan
FROM plan_terapeutico pt
INNER JOIN vinculo_terapeutico v ON v.id_vinculo = pt.id_vinculo
INNER JOIN paciente p ON p.id_paciente = v.id_paciente
INNER JOIN usuario up ON up.id_usuario = p.id_usuario
INNER JOIN especialista e ON e.id_especialista = v.id_especialista
INNER JOIN usuario ue ON ue.id_usuario = e.id_usuario
WHERE pt.estado_plan = 'Activo'
ORDER BY pt.fecha_inicio DESC;
GO

-- CONSULTA 11: Tareas pendientes o en progreso, ordenadas por fecha limite.
-- Teoria: IN, JOIN, WHERE y ORDER BY.
SELECT
    t.id_tarea,
    u.nombres,
    u.apellidos,
    t.titulo,
    t.fecha_limite,
    t.estado_tarea
FROM tarea_terapeutica t
INNER JOIN vinculo_terapeutico v ON v.id_vinculo = t.id_vinculo
INNER JOIN paciente p ON p.id_paciente = v.id_paciente
INNER JOIN usuario u ON u.id_usuario = p.id_usuario
WHERE t.estado_tarea IN ('Pendiente', 'En progreso')
ORDER BY t.fecha_limite ASC;
GO

-- CONSULTA 12: Objetivos con seguimiento cuyo avance promedio es menor al 100%.
-- Teoria: INNER JOIN, AVG, GROUP BY y HAVING.
SELECT
    o.id_objetivo,
    o.titulo,
    o.estado_objetivo,
    AVG(a.porcentaje_avance) AS promedio_avance
FROM objetivo_terapeutico o
INNER JOIN avance_objetivo a ON a.id_objetivo = o.id_objetivo
GROUP BY o.id_objetivo, o.titulo, o.estado_objetivo
HAVING AVG(a.porcentaje_avance) < 100
ORDER BY promedio_avance ASC;
GO

-- INTEGRANTE 5: ANALISIS, ALERTAS Y RECURSOS

-- CONSULTA 13: Analisis IA con puntaje mayor que el promedio global.
-- Teoria: subconsulta escalar (AVG) y WHERE.
-- Puntajes simulados para el trabajo, no evaluacion clinica real.
SELECT
    a.id_analisis,
    u.nombres,
    u.apellidos,
    a.fecha_analisis,
    a.puntaje_riesgo,
    a.nivel_riesgo
FROM analisis_ia a
INNER JOIN paciente p ON p.id_paciente = a.id_paciente
INNER JOIN usuario u ON u.id_usuario = p.id_usuario
WHERE a.puntaje_riesgo > (
    SELECT AVG(a2.puntaje_riesgo)
    FROM analisis_ia a2
)
ORDER BY a.puntaje_riesgo DESC;
GO

-- CONSULTA 14: Alertas pendientes o en seguimiento y especialista asignado.
-- Teoria: IN, WHERE e INNER JOIN.
SELECT
    al.id_alerta,
    up.nombres AS paciente_nombres,
    up.apellidos AS paciente_apellidos,
    ue.nombres AS especialista_nombres,
    ue.apellidos AS especialista_apellidos,
    al.tipo_alerta,
    al.estado_alerta,
    al.fecha_generacion
FROM alerta_riesgo al
INNER JOIN analisis_ia a ON a.id_analisis = al.id_analisis
INNER JOIN paciente p ON p.id_paciente = a.id_paciente
INNER JOIN usuario up ON up.id_usuario = p.id_usuario
INNER JOIN especialista e ON e.id_especialista = al.id_especialista
INNER JOIN usuario ue ON ue.id_usuario = e.id_usuario
WHERE al.estado_alerta IN ('Pendiente', 'En seguimiento')
ORDER BY al.fecha_generacion DESC;
GO

-- CONSULTA 15: Recursos de apoyo utilizados por lo menos dos veces.
-- Teoria: COUNT, GROUP BY, HAVING y ORDER BY.
SELECT
    r.id_recurso,
    r.titulo,
    r.tipo_recurso,
    COUNT(ur.id_uso) AS veces_utilizado
FROM recurso_apoyo r
INNER JOIN uso_recurso ur ON ur.id_recurso = r.id_recurso
GROUP BY r.id_recurso, r.titulo, r.tipo_recurso
HAVING COUNT(ur.id_uso) >= 2
ORDER BY veces_utilizado DESC, r.titulo ASC;
GO
