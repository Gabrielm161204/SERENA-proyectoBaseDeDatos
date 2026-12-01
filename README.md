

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

| ID | Historia de usuario | Prioridad | Evidencia |
|---|---|---|---|
| UH-01 | **Nombre:** Panel de resumen del paciente<br><br>**Como** especialista, **quiero** visualizar un panel con el resumen del estado emocional de mis pacientes antes de la sesión, **para** reducir el tiempo que dedico a la recapitulación inicial.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Panel con resumen antes de la sesión<br>**Dado** un especialista autenticado con pacientes asignados<br>**Cuando** abre el panel previo a la sesión<br>**Entonces** visualiza el resumen del estado emocional de cada paciente<br>**Y** el resumen incluye los registros emocionales y hábitos más recientes.<br>**Escenario 2:** Paciente sin registros recientes<br>**Dado** un paciente asignado sin registros en el período consultado<br>**Cuando** el especialista abre el panel<br>**Entonces** el sistema indica que no hay datos suficientes para ese paciente. | Alta | E1, E4 |
| UH-02 | **Nombre:** Alertas de riesgo temprano<br><br>**Como** especialista, **quiero** recibir alertas cuando el sistema detecte un patrón de riesgo en un paciente, **para** intervenir de manera oportuna.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Alerta generada por patrón de riesgo<br>**Dado** un paciente cuyos registros emocionales evidencian un patrón de riesgo<br>**Cuando** el sistema ejecuta el análisis periódico<br>**Entonces** se genera una alerta asociada al paciente y al especialista responsable.<br>**Escenario 2:** Sin patrón de riesgo no hay alerta<br>**Dado** un paciente cuyos registros no evidencian patrón de riesgo<br>**Cuando** el sistema ejecuta el análisis periódico<br>**Entonces** no se genera ninguna alerta. | Alta | E2, E3, E4 |
| UH-03 | **Nombre:** Gestión de tareas terapéuticas<br><br>**Como** especialista, **quiero** asignar tareas terapéuticas a mis pacientes y dar seguimiento a su cumplimiento, **para** reforzar el tratamiento entre sesiones.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Asignación de tarea terapéutica<br>**Dado** un especialista con un paciente vinculado<br>**Cuando** asigna una tarea con descripción y fecha límite<br>**Entonces** la tarea queda asociada al paciente<br>**Y** el paciente puede visualizarla en su aplicación.<br>**Escenario 2:** Seguimiento de cumplimiento<br>**Dado** un paciente con una tarea asignada<br>**Cuando** el paciente marca la tarea como completada<br>**Entonces** el especialista visualiza el estado de cumplimiento actualizado. | Media | E2, E4 |
| UH-04 | **Nombre:** Gestión de carga de pacientes<br><br>**Como** especialista, **quiero** gestionar el seguimiento de varios pacientes desde una sola cuenta, **para** atender de forma eficiente mi carga de trabajo.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Listado de pacientes asignados<br>**Dado** un especialista autenticado con varios pacientes vinculados<br>**Cuando** accede a la vista de gestión de pacientes<br>**Entonces** visualiza el listado completo de sus pacientes con su estado de seguimiento.<br>**Escenario 2:** Filtrado de pacientes<br>**Dado** un especialista con múltiples pacientes<br>**Cuando** aplica un filtro por nombre o estado<br>**Entonces** el sistema muestra solo los pacientes que cumplen el criterio. | Media | E3 |
| UH-05 | **Nombre:** Recordatorios automáticos para pacientes<br><br>**Como** especialista, **quiero** que el sistema envíe recordatorios automáticos a mis pacientes, **para** fomentar su adherencia al tratamiento.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Programación de recordatorio<br>**Dado** un especialista con un paciente vinculado<br>**Cuando** configura un recordatorio automático con frecuencia definida<br>**Entonces** el sistema programa el envío al paciente según la configuración.<br>**Escenario 2:** Cancelación de recordatorio<br>**Dado** un recordatorio activo<br>**Cuando** el especialista lo cancela<br>**Entonces** el sistema deja de enviar recordatorios a ese paciente. | Media | E3 |
| UH-06 | **Nombre:** Registro de observaciones clínicas<br><br>**Como** especialista, **quiero** registrar observaciones clínicas al finalizar cada sesión, **para** mantener un historial clínico completo del paciente.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Registro de observación clínica<br>**Dado** un especialista al finalizar una sesión con un paciente<br>**Cuando** registra una observación clínica<br>**Entonces** la observación queda asociada al paciente con fecha y autor.<br>**Escenario 2:** Consulta de historial de observaciones<br>**Dado** un paciente con observaciones previas<br>**Cuando** el especialista consulta el historial clínico<br>**Entonces** visualiza todas las observaciones ordenadas cronológicamente. | Media | E1 |
| UH-07 | **Nombre:** Validación de resumen clínico IA<br><br>**Como** especialista, **quiero** poder revisar y validar el resumen generado por la inteligencia artificial antes de tomar una decisión clínica, **para** conservar mi criterio profesional sobre el diagnóstico.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Validación del resumen IA<br>**Dado** un resumen clínico generado por IA para un paciente<br>**Cuando** el especialista lo revisa y lo valida<br>**Entonces** el sistema marca el resumen como validado por el especialista.<br>**Escenario 2:** Rechazo o edición del resumen IA<br>**Dado** un resumen clínico generado por IA<br>**Cuando** el especialista lo rechaza o lo edita<br>**Entonces** el sistema conserva la versión del especialista como versión oficial del resumen. | Alta | E1 |
| UH-08 | **Nombre:** Registro rápido de emociones<br><br>**Como** paciente, **quiero** registrar mi estado emocional de forma rápida, mediante selección, texto o voz, **para** no sentir que el registro es una carga.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Registro por selección<br>**Dado** un paciente autenticado que inicia un nuevo registro emocional<br>**Cuando** selecciona una emoción e indica su intensidad<br>**Entonces** el sistema guarda el registro en pocos pasos.<br>**Escenario 2:** Registro por texto o voz<br>**Dado** un paciente que prefiere registrar por voz o texto breve<br>**Cuando** ingresa su estado emocional por ese canal<br>**Entonces** el sistema almacena el registro con el canal correspondiente. | Alta | P1, P4 |
| UH-09 | **Nombre:** Asociación de disparadores emocionales<br><br>**Como** paciente, **quiero** indicar los disparadores asociados a mi estado emocional, **para** que mi especialista identifique qué situaciones afectan mi bienestar.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Registro con disparador asociado<br>**Dado** un paciente que registra un estado emocional<br>**Cuando** indica uno o más disparadores asociados<br>**Entonces** el sistema guarda los disparadores junto con el registro emocional.<br>**Escenario 2:** Registro sin disparador<br>**Dado** un paciente que registra un estado emocional<br>**Cuando** no indica disparadores<br>**Entonces** el sistema guarda el registro sin disparadores asociados. | Media | P1 |
| UH-10 | **Nombre:** Acceso a recursos de apoyo inmediato<br><br>**Como** paciente, **quiero** recibir un recurso de apoyo inmediato cuando el sistema detecte una posible situación de malestar, **para** sentirme acompañado entre sesiones.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Recurso de apoyo ante posible malestar<br>**Dado** un paciente que registra un estado emocional que sugiere malestar<br>**Cuando** el sistema detecta la situación<br>**Entonces** muestra un recurso de apoyo inmediato al paciente.<br>**Escenario 2:** Sin recurso ante registro sin malestar<br>**Dado** un paciente que registra un estado emocional sin indicios de malestar<br>**Cuando** el sistema procesa el registro<br>**Entonces** no muestra recursos de apoyo inmediato. | Alta | P2, P3 |
| UH-11 | **Nombre:** Visualización de patrones de bienestar<br><br>**Como** paciente, **quiero** visualizar mis propios patrones de sueño, alimentación y estado de ánimo, **para** entender qué factores influyen en mi bienestar emocional.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Visualización de patrones propios<br>**Dado** un paciente con registros emocionales y hábitos suficientes<br>**Cuando** accede a la vista de patrones<br>**Entonces** visualiza la relación entre sueño, alimentación y estado de ánimo.<br>**Escenario 2:** Datos insuficientes<br>**Dado** un paciente con registros insuficientes<br>**Cuando** accede a la vista de patrones<br>**Entonces** el sistema indica que aún no hay datos suficientes para mostrar patrones. | Media | P2 |
| UH-12 | **Nombre:** Cumplimiento de tareas terapéuticas<br><br>**Como** paciente, **quiero** completar desde la aplicación las tareas terapéuticas asignadas por mi especialista, **para** dar seguimiento a mi progreso.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Completar tarea asignada<br>**Dado** un paciente con una tarea terapéutica asignada<br>**Cuando** marca la tarea como completada desde la aplicación<br>**Entonces** el sistema actualiza el estado de la tarea y notifica al especialista.<br>**Escenario 2:** Tarea no asignada<br>**Dado** un paciente que intenta acceder a una tarea que no le fue asignada<br>**Cuando** intenta completarla<br>**Entonces** el sistema rechaza la operación por falta de autorización. | Alta | E2, E4, P4 |
| UH-13 | **Nombre:** Notificaciones de registro no invasivas<br><br>**Como** paciente, **quiero** recibir notificaciones no invasivas que me recuerden registrar mi estado emocional, **para** mantener la constancia sin sentirme presionado.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Notificación en horario configurado<br>**Dado** un paciente con recordatorios activos<br>**Cuando** llega el horario configurado<br>**Entonces** el sistema envía una notificación no invasiva para registrar el estado emocional.<br>**Escenario 2:** Respeto al modo no molestar<br>**Dado** un paciente con modo "no molestar" activo<br>**Cuando** llega el horario del recordatorio<br>**Entonces** el sistema no envía la notificación. | Media | P4 |
| UH-14 | **Nombre:** Gestión de consentimiento de datos<br><br>**Como** paciente, **quiero** otorgar o revocar mi consentimiento sobre el uso de mis datos de salud mental, **para** mantener control sobre mi información sensible.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Otorgamiento de consentimiento<br>**Dado** un paciente que accede a la sección de consentimiento<br>**Cuando** otorga su consentimiento sobre el uso de sus datos<br>**Entonces** el sistema registra la fecha y el alcance del consentimiento.<br>**Escenario 2:** Revocación de consentimiento<br>**Dado** un paciente con consentimiento otorgado<br>**Cuando** revoca su consentimiento<br>**Entonces** el sistema actualiza el estado y bloquea los usos no permitidos. | Alta | P2 |
| UH-15 | **Nombre:** Historial de registros emocionales<br><br>**Como** paciente, **quiero** acceder a un historial de mis registros emocionales pasados, **para** visualizar mi progreso a lo largo del tiempo.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Historial cronológico<br>**Dado** un paciente con registros emocionales previos<br>**Cuando** accede a su historial<br>**Entonces** visualiza sus registros ordenados cronológicamente.<br>**Escenario 2:** Filtrado por fecha<br>**Dado** un paciente con historial de registros<br>**Cuando** aplica un filtro por rango de fechas<br>**Entonces** el sistema muestra solo los registros del período seleccionado. | Media | P3, P4 |
| UH-16 | **Nombre:** Análisis periódico y puntaje de riesgo<br><br>**Como** sistema, **quiero** analizar periódicamente los registros emocionales y los hábitos diarios de cada paciente, **para** generar un puntaje de riesgo y un resumen clínico para el especialista.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Generación de puntaje y resumen<br>**Dado** un paciente con registros emocionales y hábitos suficientes<br>**Cuando** el sistema ejecuta el análisis periódico<br>**Entonces** genera un puntaje de riesgo y un resumen clínico disponible para el especialista.<br>**Escenario 2:** Datos insuficientes para el análisis<br>**Dado** un paciente sin registros suficientes<br>**Cuando** el sistema ejecuta el análisis periódico<br>**Entonces** no genera puntaje de riesgo y lo reporta como dato no disponible. | Alta | E2, E3, E4 |
| UH-17 | **Nombre:** Confidencialidad y auditoría de acceso<br><br>**Como** paciente y como especialista, **quiero** que toda la información compartida entre ambos esté protegida bajo altos estándares de confidencialidad, **para** proteger mi privacidad y la de mis datos clínicos.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Acceso autorizado a información clínica<br>**Dado** un especialista vinculado a un paciente<br>**Cuando** accede a la información clínica del paciente<br>**Entonces** el sistema permite el acceso y registra la auditoría correspondiente.<br>**Escenario 2:** Acceso no autorizado<br>**Dado** un usuario sin vínculo terapéutico con el paciente<br>**Cuando** intenta acceder a la información clínica<br>**Entonces** el sistema deniega el acceso y registra el intento. | Alta | P2, E4 |
| UH-18 | **Nombre:** Registro del vínculo terapéutico<br><br>**Como** sistema, **quiero** registrar el vínculo terapéutico entre un paciente y un especialista, con su fecha de inicio y de fin, **para** mantener la trazabilidad del seguimiento clínico.<br><br>**Criterio de aceptación:**<br>**Escenario 1:** Registro del vínculo terapéutico<br>**Dado** un especialista y un paciente<br>**Cuando** se establece el vínculo terapéutico<br>**Entonces** el sistema registra la fecha de inicio y deja la fecha de fin vacía hasta su cierre.<br>**Escenario 2:** Cierre del vínculo terapéutico<br>**Dado** un vínculo terapéutico activo<br>**Cuando** se cierra el vínculo<br>**Entonces** el sistema registra la fecha de fin y conserva el historial del vínculo. | Media | E3 |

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
