# FASE 5 — Diseño de aplicación

**Proyecto:** JobTrace  
**Fecha:** 08/12/2026  
**Estado:** Diseño funcional definido

## 1. Objetivo

La presente fase tiene como objetivo definir la estructura funcional de JobTrace, estableciendo los modelos de información, las interfaces, la navegación, las operaciones disponibles y las reglas de negocio necesarias para su posterior implementación.

Durante esta fase también se incorporan nuevos requisitos funcionales identificados a partir del análisis de posibles escenarios de uso.

## 2. Modelos de información

La aplicación mantiene las tres entidades principales establecidas durante las fases anteriores.

### 2.1. Usuario

Representa al propietario de la información registrada en la aplicación.

| Atributo funcional | Descripción |
|---|---|
| Nombre | Nombre o alias del usuario. |
| Correo | Dirección de correo electrónico. |
| Fecha de registro | Fecha de creación de la cuenta. |

### 2.2. Empresa

Representa una empresa perteneciente al catálogo particular de un usuario.

| Atributo | Tipo en C# |
|---|---|
| CodEmpresa | int |
| CodUsuario | int |
| Nombre | string |
| Sector | string? |
| Enlace | string? |

### 2.3. Candidatura

Representa una solicitud de empleo registrada por el usuario y asociada a una empresa.

| Atributo | Tipo en C# |
|---|---|
| CodCandidatura | int |
| CodEmpresa | int |
| Titulo | string |
| FechaAplicacion | DateOnly |
| EstadoCandidatura | EstadoCandidatura |
| EstadoOferta | EstadoOferta |
| Enlace | string? |
| Notas | string? |
| FechaEntrevista | DateOnly? |
| HoraEntrevista | TimeOnly? |
| PortalEmpleo | string? |
| Ubicacion | string? |
| Modalidad | Modalidad? |

Los atributos opcionales podrán permanecer sin valor cuando el usuario no disponga de dicha información.

## 3. Enumeraciones

Se establecen enumeraciones para aquellos atributos cuyos valores pertenecen a un conjunto previamente definido.

### 3.1. Estado de candidatura

- EnProceso
- Descartada
- Entrevista
- Contratado

Valor predeterminado: EnProceso.

### 3.2. Estado de oferta

- Activa
- Retirada

Valor predeterminado: Activa.

El estado de la oferta será independiente del estado de la candidatura. La retirada de una oferta no implicará la eliminación de la candidatura registrada.

### 3.3. Modalidad

- Presencial
- Remoto
- Hibrido

Este atributo será opcional.

Los identificadores utilizados en el código seguirán las convenciones de nomenclatura de C#, mientras que los textos presentados al usuario respetarán la ortografía del idioma español.

## 4. Diseño de navegación

La aplicación dispondrá de las siguientes interfaces:

| Interfaz | Ruta prevista |
|---|---|
| Inicio de sesión | /login |
| Registro | /registro |
| Panel principal | / |
| Listado de candidaturas | /candidaturas |
| Nueva candidatura | /candidaturas/nueva |
| Detalles de candidatura | /candidaturas/{id} |
| Edición de candidatura | /candidaturas/{id}/editar |
| Listado de empresas | /empresas |
| Detalles de empresa | /empresas/{id} |
| Cuenta de usuario | /cuenta |

### 4.1. Menú lateral

El menú principal permitirá acceder a las siguientes funcionalidades:

- Panel principal.
- Candidaturas.
- Nueva candidatura.
- Empresas.
- Mi cuenta.
- Cerrar sesión.

### 4.2. Búsqueda y filtrado

El listado de candidaturas permitirá realizar búsquedas por nombre de empresa o título del puesto.

También se dispondrá de filtros basados en los atributos de las candidaturas, permitiendo al usuario localizar y organizar sus solicitudes de empleo.

## 5. Panel principal

El panel principal proporcionará una visión general de la actividad del usuario.

Se prevé incorporar los siguientes elementos:

- Número total de candidaturas.
- Número de empresas registradas.
- Número de candidaturas por estado.
- Representación gráfica de la distribución de candidaturas.
- Próximas entrevistas.
- Cinco candidaturas registradas más recientemente.

El objetivo será facilitar el seguimiento de las solicitudes de empleo sin necesidad de consultar individualmente cada registro.

## 6. Operaciones CRUD

### 6.1. Usuario

| Operación | Comportamiento |
|---|---|
| Create | Registro de una cuenta. |
| Read | Consulta de los datos propios. |
| Update | Modificación de los datos permitidos. |
| Delete | Eliminación de la cuenta y sus registros asociados. |

### 6.2. Empresa

| Operación | Comportamiento |
|---|---|
| Create | Automática al registrar una candidatura de una empresa inexistente en el catálogo del usuario. |
| Read | Consulta de empresas y candidaturas asociadas. |
| Update | Modificación del nombre, sector y enlace. |
| Delete | Automática cuando la empresa deja de tener candidaturas asociadas. |

### 6.3. Candidatura

| Operación | Comportamiento |
|---|---|
| Create | Registro de una nueva solicitud de empleo. |
| Read | Consulta individual o mediante listados. |
| Update | Modificación de la información registrada. |
| Delete | Eliminación voluntaria de una candidatura. |

## 7. Comportamiento funcional

### 7.1. Registro de candidaturas

Al registrar una candidatura, la aplicación comprobará si la empresa ya existe en el catálogo del usuario.

Si existe, la candidatura quedará asociada a dicha empresa.

En caso contrario, se registrará una nueva empresa junto con su correspondiente candidatura.

Ambas operaciones deberán mantener la consistencia de la información.

### 7.2. Eliminación de candidaturas

Cuando el usuario elimine una candidatura, se comprobará si existen otras candidaturas asociadas a la misma empresa.

Si existen, la empresa permanecerá registrada.

Si no existen, la empresa será eliminada automáticamente.

### 7.3. Gestión de entrevistas

El usuario podrá registrar la fecha y, opcionalmente, la hora de una entrevista.

No se permitirá registrar una hora sin una fecha asociada.

Se contempla la generación de un enlace que permita trasladar los datos de la entrevista a Google Calendar.

### 7.4. Gestión de ofertas retiradas

El usuario podrá marcar una oferta como retirada sin eliminar la candidatura.

Esto permitirá conservar el historial de solicitudes y consultar posteriormente la información registrada.

## 8. Ampliación de requisitos funcionales

Durante el diseño de la aplicación se identificaron nuevos escenarios de uso que no habían sido contemplados expresamente durante el análisis inicial de requisitos.

Como resultado, se incorporan las siguientes funcionalidades.

### 8.1. Fusión de empresas

#### Justificación

La posibilidad de modificar el nombre de una empresa puede provocar que el nuevo nombre coincida con el de otra empresa previamente registrada por el mismo usuario.

Este escenario requiere un procedimiento que permita corregir duplicidades sin perder las candidaturas existentes.

#### Comportamiento

Cuando el usuario intente modificar el nombre de una empresa y este coincida con otra empresa de su catálogo:

1. La aplicación detectará la coincidencia.
2. Se informará al usuario de la existencia de la otra empresa.
3. Se ofrecerá la posibilidad de fusionar ambas empresas.
4. Se solicitará confirmación expresa.
5. Las candidaturas de la empresa de origen pasarán a estar asociadas a la empresa de destino.
6. La empresa de origen será eliminada una vez completada correctamente la transferencia.

Si el usuario cancela la operación o esta no puede completarse, se conservará la información original.

La fusión deberá realizarse como una operación indivisible.

### 8.2. Exportación de información

#### Justificación

Se considera necesario proporcionar al usuario una forma de conservar y consultar su información fuera de JobTrace, facilitando su portabilidad y reduciendo su dependencia de la aplicación.

#### Comportamiento

Desde el apartado Mi cuenta, el usuario podrá exportar sus empresas y candidaturas mediante un único archivo CSV compatible con aplicaciones de hojas de cálculo.

El archivo contendrá:

- Información de las empresas.
- Candidaturas asociadas.
- Estados de las candidaturas y ofertas.
- Fechas registradas.
- Información de entrevistas.
- Enlaces.
- Notas.
- Resto de atributos funcionales registrados.

Cada fila representará una candidatura junto con la información de su empresa correspondiente.

La información se ordenará alfabéticamente por empresa y cronológicamente, de forma descendente, por fecha de aplicación dentro de cada empresa.

No se incluirán identificadores internos ni información de autenticación.

El nombre previsto del archivo seguirá el formato:

`JobTrace_Empresas_AAAA-MM-DD.csv`

La estructura del archivo estará orientada a facilitar su consulta, ordenación y filtrado, independientemente de la estructura interna de almacenamiento de la aplicación.

## 9. Alcance de la versión 1.0

La primera versión pública de JobTrace contemplará:

- Registro y acceso mediante cuentas de usuario.
- Gestión individual de candidaturas.
- Gestión de empresas asociadas.
- Búsqueda y filtrado.
- Seguimiento de estados.
- Gestión de entrevistas.
- Panel principal de estadísticas.
- Fusión de empresas.
- Exportación de información mediante CSV.

Las funcionalidades que requieran integraciones adicionales o ampliaciones del propósito original podrán evaluarse en versiones posteriores.

## 10. Conclusión

La fase 5 establece el diseño funcional de JobTrace y define el comportamiento esperado de sus principales componentes.

La incorporación de nuevas reglas de negocio responde a situaciones identificadas durante el proceso de diseño, permitiendo anticipar escenarios que podrían afectar a la consistencia de la información y a la experiencia del usuario.

Una vez completada la documentación correspondiente, se procederá a la implementación de la aplicación y a la validación práctica de las funcionalidades definidas.