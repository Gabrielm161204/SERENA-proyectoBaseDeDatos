

Link del informe:

"quite el link porsica"


checklist
- Por el momento esta el diagrama logico (modelo logico) que consta de 30 entidades

- Esta el modelo fisico donde consta de 24 tablas y 3 colecciones (que engloban 6 entidades) -> ya esta el ddl

- El lado de las consultas ya casi esta 

- El informe falta actualizar los ultimos pasos ya -> dml


# SERENA - Requisitos funcionales y criterios de aceptación

## 1. Contexto

Documento de requisitos funcionales de **SERENA**, elaborado a partir del análisis de entrevistas a los dos segmentos objetivo:

- **Segmento 1: Especialistas en salud mental** 
- **Segmento 2: Pacientes en tratamiento terapéutico**

Hallazgos que sustentan los requisitos:

- 75 % de especialistas pierde visibilidad del estado emocional del paciente entre sesiones (E1, E3, E4).
- 50 % dedica 20–30 min a recapitular el estado del paciente al inicio de la sesión (E1, E4).
- 75 % requiere detección temprana de patrones de riesgo (E2, E3, E4).
- 75 % de pacientes presenta sesgo de memoria al recordar emociones pasadas (P1, P3, P4).
- 50 % percibe el registro manual como tedioso (P1, P4).
- 50 % prefiere registro rápido por selección, texto breve o voz (P1, P4).
- 25 % manifiesta preocupación por privacidad de datos emocionales (P2).
- 50 % desea contención o retroalimentación inmediata (P2, P3).

Los requisitos se expresan como User Stories bajo el formato **"Como \<actor\>, quiero \<acción\>, para \<beneficio\>"** e incluyen prioridad, evidencia y criterios de aceptación en formato Gherkin.

## 2. Requisitos orientados al especialista

| ID | Historia de usuario | Prioridad | Evidencia | Criterios de aceptación en Gherkin |
|---|---|---|---|---|
| RF-01 | Como especialista, quiero visualizar un panel con el resumen del estado emocional de mis pacientes antes de la sesión, para reducir el tiempo que dedico a la recapitulación inicial. | Alta | E1, E4 | **Escenario 1: Panel con resumen antes de la sesión**<br>Dado un especialista autenticado con pacientes asignados<br>Cuando abre el panel previo a la sesión<br>Entonces visualiza el resumen del estado emocional de cada paciente<br>Y el resumen incluye los registros emocionales y hábitos más recientes.<br><br>**Escenario 2: Paciente sin registros recientes**<br>Dado un paciente asignado sin registros en el período consultado<br>Cuando el especialista abre el panel<br>Entonces el sistema indica que no hay datos suficientes para ese paciente. |
| RF-02 | Como especialista, quiero recibir alertas cuando el sistema detecte un patrón de riesgo en un paciente, para intervenir de manera oportuna. | Alta | E2, E3, E4 | **Escenario 1: Alerta generada por patrón de riesgo**<br>Dado un paciente cuyos registros emocionales evidencian un patrón de riesgo<br>Cuando el sistema ejecuta el análisis periódico<br>Entonces se genera una alerta asociada al paciente y al especialista responsable.<br><br>**Escenario 2: Sin patrón de riesgo no hay alerta**<br>Dado un paciente cuyos registros no evidencian patrón de riesgo<br>Cuando el sistema ejecuta el análisis periódico<br>Entonces no se genera ninguna alerta. |
| RF-03 | Como especialista, quiero asignar tareas terapéuticas a mis pacientes y dar seguimiento a su cumplimiento, para reforzar el tratamiento entre sesiones. | Media | E2, E4 | **Escenario 1: Asignación de tarea terapéutica**<br>Dado un especialista con un paciente vinculado<br>Cuando asigna una tarea con descripción y fecha límite<br>Entonces la tarea queda asociada al paciente<br>Y el paciente puede visualizarla en su aplicación.<br><br>**Escenario 2: Seguimiento de cumplimiento**<br>Dado un paciente con una tarea asignada<br>Cuando el paciente marca la tarea como completada<br>Entonces el especialista visualiza el estado de cumplimiento actualizado. |
| RF-04 | Como especialista, quiero gestionar el seguimiento de varios pacientes desde una sola cuenta, para atender de forma eficiente mi carga de trabajo. | Media | E3 | **Escenario 1: Listado de pacientes asignados**<br>Dado un especialista autenticado con varios pacientes vinculados<br>Cuando accede a la vista de gestión de pacientes<br>Entonces visualiza el listado completo de sus pacientes con su estado de seguimiento.<br><br>**Escenario 2: Filtrado de pacientes**<br>Dado un especialista con múltiples pacientes<br>Cuando aplica un filtro por nombre o estado<br>Entonces el sistema muestra solo los pacientes que cumplen el criterio. |
| RF-05 | Como especialista, quiero que el sistema envíe recordatorios automáticos a mis pacientes, para fomentar su adherencia al tratamiento. | Media | E3 | **Escenario 1: Programación de recordatorio**<br>Dado un especialista con un paciente vinculado<br>Cuando configura un recordatorio automático con frecuencia definida<br>Entonces el sistema programa el envío al paciente según la configuración.<br><br>**Escenario 2: Cancelación de recordatorio**<br>Dado un recordatorio activo<br>Cuando el especialista lo cancela<br>Entonces el sistema deja de enviar recordatorios a ese paciente. |
| RF-06 | Como especialista, quiero registrar observaciones clínicas al finalizar cada sesión, para mantener un historial clínico completo del paciente. | Media | E1 | **Escenario 1: Registro de observación clínica**<br>Dado un especialista al finalizar una sesión con un paciente<br>Cuando registra una observación clínica<br>Entonces la observación queda asociada al paciente con fecha y autor.<br><br>**Escenario 2: Consulta de historial de observaciones**<br>Dado un paciente con observaciones previas<br>Cuando el especialista consulta el historial clínico<br>Entonces visualiza todas las observaciones ordenadas cronológicamente. |
| RF-07 | Como especialista, quiero poder revisar y validar el resumen generado por la inteligencia artificial antes de tomar una decisión clínica, para conservar mi criterio profesional sobre el diagnóstico. | Alta | E1 | **Escenario 1: Validación del resumen IA**<br>Dado un resumen clínico generado por IA para un paciente<br>Cuando el especialista lo revisa y lo valida<br>Entonces el sistema marca el resumen como validado por el especialista.<br><br>**Escenario 2: Rechazo o edición del resumen IA**<br>Dado un resumen clínico generado por IA<br>Cuando el especialista lo rechaza o lo edita<br>Entonces el sistema conserva la versión del especialista como versión oficial del resumen. |

## 3. Requisitos orientados al paciente

| ID | Historia de usuario | Prioridad | Evidencia | Criterios de aceptación en Gherkin |
|---|---|---|---|---|
| RF-08 | Como paciente, quiero registrar mi estado emocional de forma rápida, mediante selección, texto o voz, para no sentir que el registro es una carga. | Alta | P1, P4 | **Escenario 1: Registro por selección**<br>Dado un paciente autenticado que inicia un nuevo registro emocional<br>Cuando selecciona una emoción e indica su intensidad<br>Entonces el sistema guarda el registro en pocos pasos.<br><br>**Escenario 2: Registro por texto o voz**<br>Dado un paciente que prefiere registrar por voz o texto breve<br>Cuando ingresa su estado emocional por ese canal<br>Entonces el sistema almacena el registro con el canal correspondiente. |
| RF-09 | Como paciente, quiero indicar los disparadores asociados a mi estado emocional, para que mi especialista identifique qué situaciones afectan mi bienestar. | Media | P1 | **Escenario 1: Registro con disparador asociado**<br>Dado un paciente que registra un estado emocional<br>Cuando indica uno o más disparadores asociados<br>Entonces el sistema guarda los disparadores junto con el registro emocional.<br><br>**Escenario 2: Registro sin disparador**<br>Dado un paciente que registra un estado emocional<br>Cuando no indica disparadores<br>Entonces el sistema guarda el registro sin disparadores asociados. |
| RF-10 | Como paciente, quiero recibir un recurso de apoyo inmediato cuando el sistema detecte una posible situación de malestar, para sentirme acompañado entre sesiones. | Alta | P2, P3 | **Escenario 1: Recurso de apoyo ante posible malestar**<br>Dado un paciente que registra un estado emocional que sugiere malestar<br>Cuando el sistema detecta la situación<br>Entonces muestra un recurso de apoyo inmediato al paciente.<br><br>**Escenario 2: Sin recurso ante registro sin malestar**<br>Dado un paciente que registra un estado emocional sin indicios de malestar<br>Cuando el sistema procesa el registro<br>Entonces no muestra recursos de apoyo inmediato. |
| RF-11 | Como paciente, quiero visualizar mis propios patrones de sueño, alimentación y estado de ánimo, para entender qué factores influyen en mi bienestar emocional. | Media | P2 | **Escenario 1: Visualización de patrones propios**<br>Dado un paciente con registros emocionales y hábitos suficientes<br>Cuando accede a la vista de patrones<br>Entonces visualiza la relación entre sueño, alimentación y estado de ánimo.<br><br>**Escenario 2: Datos insuficientes**<br>Dado un paciente con registros insuficientes<br>Cuando accede a la vista de patrones<br>Entonces el sistema indica que aún no hay datos suficientes para mostrar patrones. |
| RF-12 | Como paciente, quiero completar desde la aplicación las tareas terapéuticas asignadas por mi especialista, para dar seguimiento a mi progreso. | Alta | E2, E4, P4 | **Escenario 1: Completar tarea asignada**<br>Dado un paciente con una tarea terapéutica asignada<br>Cuando marca la tarea como completada desde la aplicación<br>Entonces el sistema actualiza el estado de la tarea y notifica al especialista.<br><br>**Escenario 2: Tarea no asignada**<br>Dado un paciente que intenta acceder a una tarea que no le fue asignada<br>Cuando intenta completarla<br>Entonces el sistema rechaza la operación por falta de autorización. |
| RF-13 | Como paciente, quiero recibir notificaciones no invasivas que me recuerden registrar mi estado emocional, para mantener la constancia sin sentirme presionado. | Media | P4 | **Escenario 1: Notificación en horario configurado**<br>Dado un paciente con recordatorios activos<br>Cuando llega el horario configurado<br>Entonces el sistema envía una notificación no invasiva para registrar el estado emocional.<br><br>**Escenario 2: Respeto al modo no molestar**<br>Dado un paciente con modo "no molestar" activo<br>Cuando llega el horario del recordatorio<br>Entonces el sistema no envía la notificación. |
| RF-14 | Como paciente, quiero otorgar o revocar mi consentimiento sobre el uso de mis datos de salud mental, para mantener control sobre mi información sensible. | Alta | P2 | **Escenario 1: Otorgamiento de consentimiento**<br>Dado un paciente que accede a la sección de consentimiento<br>Cuando otorga su consentimiento sobre el uso de sus datos<br>Entonces el sistema registra la fecha y el alcance del consentimiento.<br><br>**Escenario 2: Revocación de consentimiento**<br>Dado un paciente con consentimiento otorgado<br>Cuando revoca su consentimiento<br>Entonces el sistema actualiza el estado y bloquea los usos no permitidos. |
| RF-15 | Como paciente, quiero acceder a un historial de mis registros emocionales pasados, para visualizar mi progreso a lo largo del tiempo. | Media | P3, P4 | **Escenario 1: Historial cronológico**<br>Dado un paciente con registros emocionales previos<br>Cuando accede a su historial<br>Entonces visualiza sus registros ordenados cronológicamente.<br><br>**Escenario 2: Filtrado por fecha**<br>Dado un paciente con historial de registros<br>Cuando aplica un filtro por rango de fechas<br>Entonces el sistema muestra solo los registros del período seleccionado. |

## 4. Requisitos transversales y de sistema

| ID | Historia de usuario | Prioridad | Evidencia | Criterios de aceptación en Gherkin |
|---|---|---|---|---|
| RF-16 | Como sistema, quiero analizar periódicamente los registros emocionales y los hábitos diarios de cada paciente, para generar un puntaje de riesgo y un resumen clínico para el especialista. | Alta | E2, E3, E4 | **Escenario 1: Generación de puntaje y resumen**<br>Dado un paciente con registros emocionales y hábitos suficientes<br>Cuando el sistema ejecuta el análisis periódico<br>Entonces genera un puntaje de riesgo y un resumen clínico disponible para el especialista.<br><br>**Escenario 2: Datos insuficientes para el análisis**<br>Dado un paciente sin registros suficientes<br>Cuando el sistema ejecuta el análisis periódico<br>Entonces no genera puntaje de riesgo y lo reporta como dato no disponible. |
| RF-17 | Como paciente y como especialista, quiero que toda la información compartida entre ambos esté protegida bajo altos estándares de confidencialidad, para proteger mi privacidad y la de mis datos clínicos. | Alta | P2, E4 | **Escenario 1: Acceso autorizado a información clínica**<br>Dado un especialista vinculado a un paciente<br>Cuando accede a la información clínica del paciente<br>Entonces el sistema permite el acceso y registra la auditoría correspondiente.<br><br>**Escenario 2: Acceso no autorizado**<br>Dado un usuario sin vínculo terapéutico con el paciente<br>Cuando intenta acceder a la información clínica<br>Entonces el sistema deniega el acceso y registra el intento. |
| RF-18 | Como sistema, quiero registrar el vínculo terapéutico entre un paciente y un especialista, con su fecha de inicio y de fin, para mantener la trazabilidad del seguimiento clínico. | Media | E3 | **Escenario 1: Registro del vínculo terapéutico**<br>Dado un especialista y un paciente<br>Cuando se establece el vínculo terapéutico<br>Entonces el sistema registra la fecha de inicio y deja la fecha de fin vacía hasta su cierre.<br><br>**Escenario 2: Cierre del vínculo terapéutico**<br>Dado un vínculo terapéutico activo<br>Cuando se cierra el vínculo<br>Entonces el sistema registra la fecha de fin y conserva el historial del vínculo. |

## 5. Resumen de prioridades

| Prioridad | Requisitos |
|---|---|
| Alta | RF-01, RF-02, RF-07, RF-08, RF-10, RF-12, RF-14, RF-16, RF-17 |
| Media | RF-03, RF-04, RF-05, RF-06, RF-09, RF-11, RF-13, RF-15, RF-18 |

## 6. Trazabilidad con entrevistas

| Requisito | Evidencia |
|---|---|
| RF-01 | E1, E4 |
| RF-02 | E2, E3, E4 |
| RF-03 | E2, E4 |
| RF-04 | E3 |
| RF-05 | E3 |
| RF-06 | E1 |
| RF-07 | E1 |
| RF-08 | P1, P4 |
| RF-09 | P1 |
| RF-10 | P2, P3 |
| RF-11 | P2 |
| RF-12 | E2, E4, P4 |
| RF-13 | P4 |
| RF-14 | P2 |
| RF-15 | P3, P4 |
| RF-16 | E2, E3, E4 |
| RF-17 | P2, E4 |
| RF-18 | E3 |

## 7. Observaciones

- Los requisitos RF-02, RF-07, RF-14, RF-16 y RF-17 son de prioridad alta por su impacto en seguridad clínica, confidencialidad y adopción por parte del especialista.
- RF-07 responde a la condición del especialista E1 de que la IA no reemplace su criterio clínico.
- RF-14 responde a la preocupación de privacidad manifestada por el paciente P2.
- RF-08 responde a la preferencia de registro rápido (selección, texto, voz) de P1 y P4.
- La detección de patrones de riesgo (RF-02, RF-16) sustenta la propuesta de valor de monitoreo proactivo de SERENA.


# SERENA - Proyecto de Base de Datos (Relacional y No Relacional)

Link del informe:
*(Aquí va el link de tu informe en Word/PDF)*

## Checklist del Proyecto
- [x] Diagrama lógico (modelo lógico) que consta de 30 entidades.
- [x] Modelo físico relacional (SQL Server): consta de 30 tablas con sus respectivos PK, FK y CHECK.
- [x] Modelo físico documental (MongoDB): consta de 4 colecciones.
- [x] DDL (Creación) y DML (Carga de datos) implementados para ambos motores.
- [x] Scripts de consultas SQL y NoSQL finalizados.
- [x] Implementación de 8 índices en SQL Server y 11 índices en MongoDB.
- [ ] Actualizar informe final con los scripts definitivos.

---

## 1. Estructura de la Base de Datos

### 1.1. Modelo Relacional (SQL Server)
El modelo relacional se compone de **30 tablas** organizadas para garantizar la integridad y normalización (3FN):
1. `rol`
2. `usuario`
3. `paciente`
4. `especialista`
5. `vinculo_terapeutico`
6. `sesion_terapeutica`
7. `emocion`
8. `registro_emocional`
9. `disparador`
10. `registro_disparador`
11. `habito_diario`
12. `tarea_terapeutica`
13. `analisis_ia`
14. `alerta_riesgo`
15. `notificacion`
16. `recurso_apoyo`
17. `recomendacion_recurso`
18. `consentimiento_datos`
19. `plan_terapeutico`
20. `objetivo_terapeutico`
21. `contacto_emergencia`
22. `plan_seguridad`
23. `evento_crisis`
24. `intervencion_alerta`
25. `evaluacion_clinica`
26. `avance_objetivo`
27. `ejecucion_tarea`
28. `uso_recurso`
29. `preferencia_notificacion`
30. `auditoria_acceso`

### 1.2. Modelo Documental (MongoDB)
El modelo NoSQL utiliza **4 colecciones** diseñadas aplicando los patrones Embedded Document, Subset y Extended Reference:
1. `pacientes` (Aplica patrón Subset en `registros_recientes`).
2. `registros_emocionales` (Embebe `emocion` y `disparadores`).
3. `habitos_diarios` (Documentos diarios con campos opcionales).
4. `planes_terapeuticos` (Embebe `objetivos` y `avances` anidados).

---

# 🤖 INSTRUCCIONES PARA LA IA (Prompt de Comentado)

**Atención IA:** A continuación, se presenta un diccionario con el propósito de cada consulta. Tu tarea es leer los archivos `consultas_sql.sql` y `consultas_nosql.js`, y **agregar un bloque de comentarios antes de cada consulta** utilizando el formato especificado.

**Formato requerido para SQL (`--`):**
```sql
-- =====================================================================
-- CONSULTA [Número]: [Título de la consulta]
-- Descripción: [Qué hace la consulta y qué datos busca]
-- Requisito Asociado: [UH/RF correspondiente]
-- =====================================================================

// =====================================================================
// CONSULTA [Número]: [Título de la consulta]
// Descripción: [Qué hace la consulta y qué datos busca]
// Requisito Asociado: [UH/RF correspondiente]
// =====================================================================

Diccionario de Consultas SQL (15)
CONSULTA 01: Lista de usuarios con su rol y estado. Busca unir las tablas usuario y rol para ver qué rol tiene cada usuario y si está activo. (UH: RF-04)

CONSULTA 02: Roles que tienen por lo menos dos usuarios. Busca agrupar por rol y contar cuántos usuarios hay, filtrando solo los que tienen 2 o más. (UH: Administración)

CONSULTA 03: Usuarios activos con algún consentimiento no revocado. Busca encontrar usuarios que tengan cuenta activa y que su consentimiento en la tabla consentimiento_datos no tenga fecha de revocación. (UH: RF-14)

CONSULTA 04: Sesiones realizadas con paciente y especialista. Busca unir las tablas de sesiones, vínculos, pacientes, especialistas y usuarios para mostrar el nombre del paciente y del especialista en cada sesión. (UH: RF-18)

CONSULTA 05: Especialistas con al menos dos sesiones realizadas. Busca contar las sesiones realizadas agrupadas por especialista, mostrando solo los que tienen 2 o más. (UH: RF-01)

CONSULTA 06: Sesiones programadas desde el 27 de noviembre de 2026. Busca filtrar las sesiones con estado 'Programada' que ocurran a partir de la fecha indicada. (UH: RF-18)

CONSULTA 07: Registros con intensidad emocional alta (>= 7). Busca mostrar los registros emocionales del paciente junto con su emoción, filtrando solo los que tienen intensidad 7 o mayor. (UH: RF-02)

CONSULTA 08: Pacientes con promedio de sueño menor de siete horas. Busca calcular el promedio de horas de sueño por paciente y filtrar solo los que duermen menos de 7 horas en promedio. (UH: RF-11)

CONSULTA 09: Registros cuya intensidad supera el promedio de su paciente. Busca usar una subconsulta para comparar cada registro con el promedio de intensidad del paciente al que pertenece. (UH: RF-16)

CONSULTA 10: Planes terapéuticos activos con paciente y especialista. Busca mostrar el plan, junto al nombre del paciente y especialista, filtrando por estado 'Activo'. (UH: RF-03)

CONSULTA 11: Tareas pendientes o en progreso, ordenadas por fecha límite. Busca listar las tareas con estado 'Pendiente' o 'En progreso' para saber qué falta hacer, ordenado por urgencia. (UH: RF-12)

CONSULTA 12: Objetivos con seguimiento cuyo avance promedio es menor al 100%. Busca calcular el porcentaje promedio de avance de los objetivos y mostrar los que aún no llegan al 100%. (UH: RF-03)

CONSULTA 13: Análisis IA con puntaje mayor que el promedio global. Busca comparar el puntaje de riesgo de cada análisis contra un promedio general de todos los análisis. (UH: RF-16)

CONSULTA 14: Alertas pendientes o en seguimiento y especialista asignado. Busca listar las alertas activas y mostrar qué especialista está a cargo de atenderlas. (UH: RF-02)

CONSULTA 15: Recursos de apoyo utilizados por lo menos dos veces. Busca contar cuántas veces se ha usado cada recurso de la tabla uso_recurso y filtrar los más populares. (UH: RF-10)

Diccionario de Consultas NoSQL (10)
CONSULTA 01: Panel: últimos 5 registros del paciente 1. Busca los documentos de un paciente específico, ordenados por fecha descendente y limitando a 5, para mostrar en el panel del especialista. (UH: RF-01)

CONSULTA 02: Hábitos del paciente 1 en noviembre 2026. Busca los hábitos de un paciente filtrando por un rango de fechas ($gte y $lt) y ordenándolos. (UH: RF-11)

CONSULTA 03: Planes activos del paciente 1. Busca los planes de un paciente filtrando por estado_plan: "Activo". (UH: RF-03)

CONSULTA 04: Registros con emoción "Ansiedad". Busca documentos consultando un subdocumento (emocion.nombre_emocion) para hacer reportes por tipo de emoción. (UH: RF-16)

CONSULTA 05: Registros con disparador "Examenes". Busca dentro de un arreglo (disparadores.nombre_disparador) para contar y listar cuántas veces afecta ese disparador. (UH: RF-09)

CONSULTA 06: Búsqueda de pacientes por apellido. Busca pacientes usando el operador $in para buscar en una lista de apellidos específicos. (UH: RF-04)

CONSULTA 07: Promedio de sueño por paciente < 7h. Busca usar el Aggregation Framework ($group, $avg, $match) para calcular el promedio de sueño y filtrar a los que duermen poco. (UH: RF-11)

CONSULTA 08: Registros con intensidad >= 7. Busca registros emocionales usando el operador $gte para encontrar intensidades altas. (UH: RF-02)

CONSULTA 09: Conteo de registros por canal. Busca agrupar los registros por el campo canal_registro (Texto, Audio, Formulario) y contar cuántos hay de cada uno. (UH: RF-08)

CONSULTA 10: Pacientes activos con condición registrada. Busca pacientes usando el operador $and para combinar que estén activos y que su condición principal no sea nula. (UH: RF-04)