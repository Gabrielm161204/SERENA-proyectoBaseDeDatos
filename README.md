

Link del informe:

"quite el link porsica"


checklist
- Por el momento esta el diagrama logico (modelo logico) que consta de 30 entidades

- Esta el modelo fisico donde consta de 24 tablas y 3 colecciones (que engloban 6 entidades) -> ya esta el ddl

- El lado de las consultas ya casi esta 

- El informe falta actualizar los ultimos pasos ya -> dml


# SERENA - Requisitos de capa de datos MongoDB

## 1. Propósito

Documentar las historias de usuario y criterios de aceptación en formato Gherkin para implementar la capa de datos del modelo documental **SERENA**, derivado del archivo Hackolade `SERENA_4_colecciones_Hackolade.hck.json`.

## 2. Alcance

Colecciones incluidas:

- `pacientes`
- `registros_emocionales`
- `habitos_diarios`
- `planes_terapeuticos`

Patrones y decisiones incluidas:

- Documentos embebidos: `emocion`, `disparadores`, `objetivos`, `avances`.
- Patrón Subset: `pacientes.registros_recientes` con máximo 2 elementos.
- Integridad referencial lógica hacia `pacientes.id_paciente`.
- Validación de esquema MongoDB con `validationLevel: Moderate` y `validationAction: Error`.
- Índice base `_id_` por colección.

## 3. Supuestos

- MongoDB no implementa claves foráneas nativas; la integridad referencial se valida en la capa de aplicación/API o mediante procesos transaccionales.
- Los campos marcados como `required: true` en el modelo son obligatorios.
- Los campos con `minimum` y `maximum` deben validarse según el rango indicado.
- El modelo permite `additionalProperties: true`; por tanto, no se rechazan campos adicionales salvo decisión contraria.
- El modelo no define enumeraciones para campos como `sexo`, `estado_cuenta`, `canal_registro`, `estado_plan` o `estado_objetivo`; su validación queda como decisión pendiente.

## 4. Historias de usuario y criterios de aceptación

| ID | Historia de usuario | Criterios de aceptación en Gherkin | Trazabilidad |
|---|---|---|---|
| UH-DAT-01 | Como capa de datos, quiero persistir y validar documentos de `pacientes` para conservar la información base del paciente. | **Escenario 1: Alta válida de paciente**<br>Dado un paciente con `id_paciente`, `id_usuario`, `nombres`, `apellidos`, `correo_electronico` y `estado_cuenta`<br>Cuando se inserta en la colección `pacientes`<br>Entonces se genera un `_id` de tipo ObjectId<br>Y el documento se guarda con los campos requeridos.<br><br>**Escenario 2: Paciente sin campo obligatorio**<br>Dado un paciente sin `correo_electronico`<br>Cuando se intenta insertar en `pacientes`<br>Entonces la validación rechaza la operación con error. | Colección `pacientes`; campos `required`; `_id` ObjectId. |
| UH-DAT-02 | Como capa de datos, quiero registrar emociones con intensidad, canal y fecha para almacenar los registros emocionales del paciente. | **Escenario 1: Registro emocional válido**<br>Dado un registro con `id_registro`, `id_paciente`, `emocion` embebida con `id_emocion` y `nombre_emocion`, `intensidad` entre 1 y 10, `canal_registro` y `fecha_hora_registro`<br>Cuando se inserta en `registros_emocionales`<br>Entonces el documento se guarda correctamente.<br><br>**Escenario 2: Intensidad fuera de rango**<br>Dado un registro emocional con `intensidad` igual a 11<br>Cuando se intenta insertar en `registros_emocionales`<br>Entonces la validación rechaza la operación por rango inválido. | Colección `registros_emocionales`; campo `intensidad` mínimo 1 y máximo 10; documento embebido `emocion`. |
| UH-DAT-03 | Como capa de datos, quiero registrar hábitos diarios del paciente para almacenar sueño, comidas y actividad física. | **Escenario 1: Hábito diario válido**<br>Dado un hábito con `id_habito`, `id_paciente`, `fecha_habito`, `horas_sueno` entre 0 y 24, `calidad_sueno` entre 1 y 5 y `minutos_actividad_fisica` entre 0 y 1440<br>Cuando se inserta en `habitos_diarios`<br>Entonces el documento se guarda correctamente.<br><br>**Escenario 2: Horas de sueño inválidas**<br>Dado un hábito con `horas_sueno` igual a 25<br>Cuando se intenta insertar en `habitos_diarios`<br>Entonces la validación rechaza la operación por rango inválido. | Colección `habitos_diarios`; rangos de `horas_sueno`, `calidad_sueno`, `comidas_realizadas`, `minutos_actividad_fisica`. |
| UH-DAT-04 | Como capa de datos, quiero almacenar planes terapéuticos con objetivos y avances embebidos para conservar la evolución del paciente. | **Escenario 1: Plan con objetivos y avances válido**<br>Dado un plan con `id_plan`, `id_vinculo`, `id_paciente`, `fecha_inicio`, `estado_plan` y un arreglo `objetivos` con `id_objetivo`, `titulo`, `estado_objetivo` y `avances`<br>Cuando se inserta en `planes_terapeuticos`<br>Entonces el documento se guarda con sus documentos embebidos y arreglos.<br><br>**Escenario 2: Porcentaje de avance inválido**<br>Dado un avance con `porcentaje_avance` igual a 101<br>Cuando se intenta insertar en `planes_terapeuticos`<br>Entonces la validación rechaza la operación por rango inválido. | Colección `planes_terapeuticos`; documentos embebidos `objetivo` y `avance`; rango 0 a 100 en `porcentaje_avance`. |
| UH-DAT-05 | Como capa de datos, quiero validar que los registros hijos referencien un paciente existente para mantener integridad referencial lógica. | **Escenario 1: Registro hijo con paciente existente**<br>Dado un paciente existente con `id_paciente` 100<br>Cuando se inserta un registro en `registros_emocionales`, `habitos_diarios` o `planes_terapeuticos` con `id_paciente` 100<br>Entonces la operación se acepta.<br><br>**Escenario 2: Registro hijo huérfano**<br>Dado que no existe un paciente con `id_paciente` 999<br>Cuando se inserta un registro hijo con `id_paciente` 999<br>Entonces la capa de aplicación rechaza la operación por integridad referencial. | Relaciones `registros_emocionales.id_paciente`, `habitos_diarios.id_paciente` y `planes_terapeuticos.id_paciente` hacia `pacientes.id_paciente`. |
| UH-DAT-06 | Como capa de datos, quiero aplicar validación de esquema y campos obligatorios para evitar documentos incompletos. | **Escenario 1: Documento inválido rechazado**<br>Dado un documento de `habitos_diarios` sin `fecha_habito`<br>Cuando se intenta insertar<br>Entonces la validación rechaza la operación con error.<br><br>**Escenario 2: Campos opcionales omitidos aceptados**<br>Dado un documento de `pacientes` válido que omite `telefono`, `fecha_nacimiento`, `sexo`, `distrito`, `sistema_operativo` y `condicion_principal`<br>Cuando se inserta en `pacientes`<br>Entonces el documento se guarda correctamente. | `validationLevel: Moderate`; `validationAction: Error`; campos `required` del modelo. |
| UH-DAT-07 | Como capa de datos, quiero mantener máximo dos registros recientes en `pacientes.registros_recientes` para aplicar el patrón Subset. | **Escenario 1: Recorte a dos registros recientes**<br>Dado un paciente con dos elementos en `registros_recientes`<br>Cuando se agrega un nuevo registro reciente<br>Entonces el arreglo queda con máximo 2 elementos<br>Y se conservan los registros más recientes.<br><br>**Escenario 2: Arreglo con más de dos elementos rechazado**<br>Dado un documento de paciente con tres elementos en `registros_recientes`<br>Cuando se intenta insertar directamente en `pacientes`<br>Entonces la validación rechaza la operación por `maxItems: 2`. | `pacientes.registros_recientes`; `maxItems: 2`; patrón Subset. |
| UH-DAT-08 | Como capa de datos, quiero validar documentos embebidos y arreglos para asegurar la estructura de emociones, disparadores, objetivos y avances. | **Escenario 1: Documento embebido completo**<br>Dado un registro emocional con `emocion.id_emocion` y `emocion.nombre_emocion`<br>Cuando se inserta en `registros_emocionales`<br>Entonces el documento embebido `emocion` se guarda correctamente.<br><br>**Escenario 2: Documento embebido incompleto**<br>Dado un registro emocional con `emocion` sin `nombre_emocion`<br>Cuando se intenta insertar<br>Entonces la validación rechaza la operación. | Documentos embebidos `emocion`, `disparador`, `objetivo`, `avance`; arreglos `disparadores`, `objetivos`, `avances`. |
| UH-DAT-09 | Como capa de datos, quiero asegurar los índices base `_id_` para permitir consultas eficientes por identificador. | **Escenario 1: Índice `_id_` existente**<br>Dada cada colección `pacientes`, `registros_emocionales`, `habitos_diarios` y `planes_terapeuticos`<br>Cuando se revisan sus índices<br>Entonces existe el índice `_id_` en orden ascendente.<br><br>**Escenario 2: Consulta por `_id`**<br>Dado un documento existente con un `_id` conocido<br>Cuando se consulta por `_id`<br>Entonces la consulta utiliza el índice `_id_`. | Índices `_id_` definidos en las cuatro colecciones. |
| UH-DAT-10 | Como capa de datos, quiero conservar los identificadores heredados de SQL Server para mantener trazabilidad durante la migración. | **Escenario 1: Conservación de `id_paciente`**<br>Dado un paciente migrado desde SQL Server con `id_paciente` 100<br>Cuando se inserta en MongoDB<br>Entonces el documento conserva `id_paciente` 100.<br><br>**Escenario 2: Referencia consistente en hijos**<br>Dado un paciente migrado con `id_paciente` 100<br>Cuando se migran sus registros emocionales, hábitos y planes<br>Entonces los documentos hijos conservan `id_paciente` 100 como referencia. | Campos `id_paciente`, `id_registro`, `id_habito`, `id_plan`, `id_objetivo`, `id_avance`, `id_emocion`, `id_disparador`. |

## 5. Criterios transversales de aceptación

- Todas las fechas deben almacenarse como tipo `date` de MongoDB.
- Los campos `integer32` deben almacenarse como enteros de 32 bits.
- Los campos `double` deben almacenarse como números decimales.
- Los documentos con campos requeridos ausentes deben ser rechazados por la validación configurada.
- Los valores fuera de `minimum` y `maximum` deben ser rechazados.
- Los arreglos con `maxItems` deben respetar el límite definido.
- La integridad referencial hacia `pacientes.id_paciente` debe validarse en la capa de aplicación/API.
- Los documentos adicionales no definidos en el esquema se permiten mientras `additionalProperties` sea `true`.

## 6. Brechas y decisiones pendientes

1. El modelo no define índices únicos para `id_paciente`, `id_registro`, `id_habito`, `id_plan`, `id_objetivo` ni `id_avance`; se debe confirmar si requieren unicidad.
2. El modelo no define catálogos ni enumeraciones para `sexo`, `estado_cuenta`, `canal_registro`, `estado_plan`, `estado_objetivo` o `categoria`; se recomienda validarlos en la capa de aplicación.
3. MongoDB no valida claves foráneas de forma nativa; la integridad referencial debe implementarse en API/servicio o mediante transacciones.
4. El modelo solo define índices `_id_`; si existen consultas frecuentes por `id_paciente` o rangos de fechas, se deben evaluar índices secundarios.
5. `additionalProperties: true` permite campos no modelados; si se requiere un esquema cerrado, debe cambiarse a `false` y actualizar los criterios de aceptación.
6. `validationLevel: Moderate` no corrige documentos previamente inválidos; se debe definir un proceso de saneamiento si existen datos heredados inconsistentes.