# JobTrace — Fase 4: Implementación física y validación

## 1. Objetivo

Implementar el modelo lógico de JobTrace en MySQL y verificar su funcionamiento mediante pruebas de integridad, manipulación de datos, transacciones y separación de registros entre usuarios.

Durante esta fase se comprobará que la estructura implementada responde a los requisitos establecidos en las fases anteriores.

## 2. Entorno de desarrollo

| Herramienta | Descripción |
|---|---|
| MySQL Server | Motor de base de datos |
| MySQL 8.0.46 | Versión utilizada |
| MySQL Workbench | Administración y ejecución de consultas SQL |
| InnoDB | Motor de almacenamiento |
| Git | Control de versiones |
| GitHub | Repositorio y documentación del proyecto |

## 3. Implementación de la base de datos

Se ha creado la base de datos `jobtrace` siguiendo el modelo lógico definido en la fase 3.

La estructura está compuesta por tres tablas:

- USUARIO
- EMPRESA
- CANDIDATURA

Las tablas se han implementado respetando las claves primarias, claves foráneas, tipos de datos, valores predeterminados y restricciones de integridad establecidos durante el diseño.

La implementación completa se encuentra en el archivo `schema.sql`.

## 4. Pruebas básicas de funcionamiento

Se han realizado pruebas de manipulación y consulta de datos mediante las principales instrucciones SQL.

| Instrucción | Finalidad |
|---|---|
| INSERT INTO | Inserción de registros |
| SELECT | Consulta de registros |
| UPDATE | Modificación de registros |
| DELETE | Eliminación de registros |
| WHERE | Filtrado de resultados |
| INNER JOIN | Consulta de tablas relacionadas |
| LIKE | Búsqueda mediante coincidencias |
| ORDER BY | Ordenación de resultados |
| COUNT | Recuento de registros |
| GROUP BY | Agrupación de resultados |
| HAVING | Filtrado de resultados agrupados |

Estas pruebas han permitido verificar las operaciones básicas que posteriormente utilizará la aplicación.

Las consultas realizadas se encuentran documentadas en `01_pruebas_basicas.sql`.

## 5. Validación de restricciones de integridad

### 5.1. Integridad referencial

Se ha comprobado el funcionamiento de las claves foráneas entre las tablas relacionadas.

Las relaciones implementadas son:

    USUARIO → EMPRESA → CANDIDATURA

La base de datos impide la creación de registros que hagan referencia a claves foráneas inexistentes.

### 5.2. Valores predeterminados

Se ha comprobado la asignación automática de los valores predeterminados definidos en el esquema.

- fechaRegistro: fecha actual.
- estadoCandidatura: En proceso.
- estadoOferta: Activa.

### 5.3. Coherencia de entrevistas

Se ha validado la restricción CHECK correspondiente a los campos fechaEntrevista y horaEntrevista.

| Fecha | Hora | Resultado |
|---|---|---|
| NULL | NULL | Permitido |
| Especificada | NULL | Permitido |
| Especificada | Especificada | Permitido |
| NULL | Especificada | Rechazado |

La inserción o modificación de una hora de entrevista sin una fecha asociada provoca el rechazo de la operación.

## 6. Implementación y pruebas de transacciones

Se han realizado pruebas de transacciones para garantizar que las operaciones relacionadas puedan confirmarse o revertirse conjuntamente.

Las instrucciones utilizadas han sido:

- START TRANSACTION.
- COMMIT.
- ROLLBACK.

### 6.1. Reversión de operaciones

Se ha comprobado que la creación de una empresa puede revertirse mediante ROLLBACK.

La empresa insertada durante la transacción deja de existir una vez revertida la operación.

### 6.2. Reversión ante errores

Se ha simulado un error durante el registro de una candidatura asociada a una empresa nueva.

La candidatura incumple la restricción CHECK correspondiente a la coherencia de entrevistas.

Tras detectar el error, se ejecuta ROLLBACK para revertir la creación de la empresa y evitar que permanezca sin candidaturas asociadas.

La gestión automática de errores y la ejecución de ROLLBACK deberán implementarse posteriormente desde la lógica de la aplicación.

### 6.3. Confirmación de operaciones

Se ha comprobado la creación de una empresa y su correspondiente candidatura dentro de una misma transacción.

Una vez completadas correctamente ambas inserciones, se ejecuta COMMIT para confirmar los cambios.

### 6.4. Obtención dinámica de identificadores

Se ha utilizado LAST_INSERT_ID() para obtener el identificador generado automáticamente durante una inserción.

También se han utilizado variables de sesión para conservar dicho identificador y reutilizarlo en operaciones posteriores.

    SET @idEmpresa = LAST_INSERT_ID();

Esto permite asociar varias candidaturas a una empresa recién creada sin introducir manualmente su clave primaria.

### 6.5. Inserción de múltiples candidaturas

Se ha comprobado la creación de una empresa y tres candidaturas asociadas dentro de una misma transacción.

Todas las candidaturas utilizan el identificador de empresa almacenado previamente en una variable de sesión.

La operación se ha completado correctamente mediante COMMIT.

## 7. Algoritmo de eliminación de empresas sin candidaturas

Se ha diseñado y probado un algoritmo para cumplir la regla de negocio que establece que una empresa no debe permanecer registrada sin candidaturas asociadas.

### 7.1. Funcionamiento del algoritmo

1. Iniciar una transacción.
2. Obtener el identificador de la empresa asociada a la candidatura.
3. Almacenar el identificador en una variable de sesión.
4. Eliminar la candidatura seleccionada.
5. Contar las candidaturas restantes de la empresa.
6. Almacenar el resultado del recuento en una variable.
7. Eliminar la empresa únicamente si el recuento es igual a cero.
8. Confirmar o revertir la transacción.

La eliminación condicional se realiza mediante la siguiente instrucción:

    DELETE FROM empresa
    WHERE codEmpresa = @idEmpresa AND @cantidad = 0;

### 7.2. Casos de prueba

| Caso | Resultado esperado | Resultado obtenido |
|---|---|---|
| Eliminar la única candidatura de una empresa | Eliminar también la empresa | Correcto |
| Eliminar una candidatura de una empresa con varias | Conservar la empresa | Correcto |
| Revertir la operación mediante ROLLBACK | Restaurar los registros eliminados | Correcto |

Las pruebas se han realizado utilizando ROLLBACK para conservar los datos de prueba.

El algoritmo deberá integrarse posteriormente en la lógica de la aplicación, incluyendo la autorización del usuario, el tratamiento de registros inexistentes y el control de concurrencia.

Las pruebas de transacciones y eliminación condicional se encuentran documentadas en `02_pruebas_transacciones.sql`.

## 8. Validación del modelo multiusuario

Se ha creado un segundo usuario de prueba con su propio catálogo de empresas y candidaturas.

El objetivo es comprobar que diferentes usuarios pueden registrar una misma empresa sin compartir sus datos.

### 8.1. Detección de empresas duplicadas

Durante las pruebas se detectó que el esquema original permitía registrar varias veces una misma empresa dentro del catálogo de un usuario.

Este comportamiento incumplía los requisitos establecidos durante el análisis inicial.

Para resolverlo, se añadió una restricción UNIQUE compuesta sobre los atributos codUsuario y nombre.

    CONSTRAINT uq_empresa_usuario_nombre
    UNIQUE (codUsuario, nombre)

La restricción se incorporó a la base de datos existente mediante ALTER TABLE.

Posteriormente se actualizaron el archivo `schema.sql` y la documentación del modelo lógico correspondiente a la fase 3.

### 8.2. Validación de la restricción compuesta

| Caso | Resultado esperado | Resultado obtenido |
|---|---|---|
| Registrar una empresa nueva | Permitido | Correcto |
| Registrar nuevamente la misma empresa para el mismo usuario | Rechazado | Correcto |
| Registrar la misma empresa para otro usuario | Permitido | Correcto |

La duplicación de una empresa dentro del catálogo de un mismo usuario provoca el error 1062 de MySQL.

La restricción garantiza la unicidad de la combinación codUsuario y nombre, sin impedir que diferentes usuarios registren empresas con el mismo nombre.

### 8.3. Separación de registros entre usuarios

Se han realizado consultas utilizando INNER JOIN entre las tablas EMPRESA y CANDIDATURA.

Mediante el filtrado por codUsuario se han obtenido exclusivamente las candidaturas correspondientes a cada usuario.

| Usuario | Candidaturas obtenidas |
|---|---|
| Usuario de prueba 01 | 9 |
| Usuario de prueba 02 | 2 |

Las pruebas confirman que el modelo permite identificar correctamente los registros pertenecientes a cada usuario.

La separación de resultados mediante consultas no constituye por sí misma un mecanismo de autorización.

La aplicación deberá verificar la identidad del usuario autenticado y limitar todas las operaciones a los registros de su propiedad.

## 9. Validación de eliminaciones en cascada

### 9.1. Eliminación de empresas

Se ha comprobado que la eliminación de una empresa provoca la eliminación automática de sus candidaturas mediante ON DELETE CASCADE.

Los registros pertenecientes a otras empresas permanecen intactos.

### 9.2. Eliminación de usuarios

Se ha comprobado que la eliminación de un usuario provoca la eliminación automática de sus empresas y, consecuentemente, de sus candidaturas.

La operación se ha realizado dentro de una transacción.

| Tabla | Antes de eliminar | Después de eliminar | Después de ROLLBACK |
|---|---:|---:|---:|
| USUARIO | 2 | 1 | 2 |
| EMPRESA | 4 | 3 | 4 |
| CANDIDATURA | 11 | 9 | 11 |

Los registros pertenecientes al otro usuario no se han visto afectados.

La ejecución de ROLLBACK ha permitido recuperar los registros eliminados durante la transacción.

Las pruebas multiusuario y de eliminación en cascada se encuentran documentadas en `03_pruebas_multiusuario.sql`.

## 10. Archivos de implementación y pruebas

| Archivo | Contenido |
|---|---|
| schema.sql | Estructura definitiva de la base de datos para esta fase |
| 01_pruebas_basicas.sql | Consultas y operaciones básicas |
| 02_pruebas_transacciones.sql | Transacciones y algoritmo de eliminación condicional |
| 03_pruebas_multiusuario.sql | Separación de registros, restricciones y eliminaciones en cascada |

Los archivos de pruebas documentan las operaciones realizadas durante el desarrollo.

Algunas instrucciones dependen de los identificadores y registros existentes durante las pruebas, por lo que no constituyen una suite de pruebas automatizadas ni están destinadas a ejecutarse íntegramente sobre una base de datos en producción.

## 11. Consideraciones pendientes

- Implementar la conexión entre C# y MySQL.
- Implementar la autenticación y autorización de usuarios.
- Implementar el almacenamiento seguro de contraseñas mediante hash.
- Utilizar consultas parametrizadas.
- Integrar las transacciones en la lógica de la aplicación.
- Implementar el control de concurrencia.
- Gestionar los errores y excepciones de la base de datos.
- Validar los campos de texto obligatorios.
- Validar las horas de entrevista.
- Garantizar la integridad al modificar la empresa asociada a una candidatura.
- Implementar la reutilización de empresas existentes dentro del catálogo de cada usuario.
- Automatizar las pruebas de funcionamiento e integridad.

## 12. Estado de la fase

Implementación física completada y validada mediante pruebas manuales en MySQL.

El modelo lógico ha sido actualizado para incorporar las mejoras identificadas durante las pruebas.

La base de datos se encuentra preparada para iniciar su integración con la aplicación, quedando pendientes los mecanismos de seguridad, concurrencia y lógica de negocio correspondientes a las siguientes fases del desarrollo.