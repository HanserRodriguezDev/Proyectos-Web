# JobTrace — Fase 3: Modelo lógico

## 1. Objetivo

Transformar el modelo conceptual de JobTrace en un modelo
relacional, definiendo las tablas, claves primarias, claves
foráneas, tipos de datos y restricciones de integridad.

El diseño estará orientado a su futura implementación en MySQL.

## 2. Modelo relacional

### USUARIO

| Atributo | Tipo de dato | Restricciones |
|---|---|---|
| codUsuario | INT | PK, AUTO_INCREMENT |
| nombre | VARCHAR(100) | NOT NULL |
| correo | VARCHAR(254) | NOT NULL, UNIQUE |
| contraseña | VARCHAR(255) | NOT NULL |
| fechaRegistro | DATE | NOT NULL, DEFAULT (CURRENT_DATE) |

La contraseña se almacenará mediante un hash seguro,
nunca como texto plano.

### EMPRESA

| Atributo | Tipo de dato | Restricciones |
|---|---|---|
| codEmpresa | INT | PK, AUTO_INCREMENT |
| codUsuario | INT | FK, NOT NULL |
| nombre | VARCHAR(150) | NOT NULL |
| sector | VARCHAR(100) | NULL |
| enlace | VARCHAR(2048) | NULL |

La clave foránea codUsuario identifica al propietario
del registro de empresa.

Cada usuario dispone de su propio catálogo de empresas.

### CANDIDATURA

| Atributo | Tipo de dato | Restricciones |
|---|---|---|
| codCandidatura | INT | PK, AUTO_INCREMENT |
| codEmpresa | INT | FK, NOT NULL |
| titulo | VARCHAR(400) | NOT NULL |
| fechaAplicacion | DATE | NOT NULL |
| estadoCandidatura | ENUM | NOT NULL, DEFAULT 'En proceso' |
| estadoOferta | ENUM | NOT NULL, DEFAULT 'Activa' |
| enlace | VARCHAR(2048) | NULL |
| notas | TEXT | NULL |
| fechaEntrevista | DATE | NULL |
| horaEntrevista | TIME | NULL |
| portalEmpleo | VARCHAR(100) | NULL |
| ubicacion | VARCHAR(100) | NULL |
| modalidad | ENUM | NULL |

La propiedad de cada candidatura se determina mediante
la empresa a la que pertenece.

## 3. Dominios de valores

### estadoCandidatura

- En proceso
- Descartada
- Entrevista
- Contratado

Valor predeterminado: En proceso.

### estadoOferta

- Activa
- Retirada

Valor predeterminado: Activa.

### modalidad

- Presencial
- Remoto
- Híbrido

Se permite NULL cuando el usuario desconoce la modalidad
de trabajo o decide no especificarla.

## 4. Integridad referencial

| Tabla | Clave foránea | Referencia | Eliminación |
|---|---|---|---|
| EMPRESA | codUsuario | USUARIO(codUsuario) | ON DELETE CASCADE |
| CANDIDATURA | codEmpresa | EMPRESA(codEmpresa) | ON DELETE CASCADE |

Las eliminaciones en cascada permiten mantener la
integridad referencial entre las tablas relacionadas.

## 5. Restricciones de integridad

### 5.1. Identificación de registros

Cada tabla dispone de una clave primaria de tipo INT
con AUTO_INCREMENT.

El correo electrónico del usuario será obligatorio
y único.

### 5.2. Catálogos individuales

Cada empresa pertenece exclusivamente a un usuario.

Diferentes usuarios pueden registrar una misma empresa
sin compartir sus registros ni sus candidaturas.

La propiedad de una candidatura se obtiene mediante
la relación entre CANDIDATURA, EMPRESA y USUARIO.

### 5.3. Creación de empresas

Una empresa no puede existir sin al menos una
candidatura asociada.

Cuando se registre una candidatura correspondiente
a una empresa nueva, ambas inserciones deberán
realizarse dentro de una misma transacción.

- START TRANSACTION: inicio de la operación.
- COMMIT: confirmación de los cambios.
- ROLLBACK: reversión de los cambios ante un error.

Si la empresa ya existe en el catálogo del usuario,
se reutilizará su registro.

### 5.4. Eliminación de candidaturas

Al eliminar una candidatura se comprobará si la
empresa dispone de otras candidaturas asociadas.

- Si existen otras candidaturas, se conserva la empresa.
- Si no existen otras candidaturas, se elimina la empresa.

La operación deberá realizarse dentro de una
transacción para garantizar la integridad de los datos.

### 5.5. Eliminación de empresas

La eliminación de una empresa provocará la eliminación
de todas sus candidaturas mediante ON DELETE CASCADE.

La aplicación solicitará confirmación al usuario
antes de ejecutar la operación.

### 5.6. Eliminación de usuarios

La eliminación de un usuario provocará la eliminación
de todas sus empresas y, consecuentemente, de todas
sus candidaturas mediante eliminaciones en cascada.

La aplicación deberá verificar la identidad y
autorización del usuario y solicitar confirmación
antes de ejecutar la operación.

### 5.7. Coherencia de entrevistas

Se permite registrar una fecha de entrevista sin
especificar una hora.

No se permite registrar una hora de entrevista
sin especificar una fecha.

Esta regla se implementará mediante la restricción:

    CHECK (
        horaEntrevista IS NULL
        OR fechaEntrevista IS NOT NULL
    )

### 5.8. Privacidad y seguridad

Los usuarios únicamente podrán consultar, crear,
modificar y eliminar registros de su propiedad.

La autorización se verificará desde la lógica
del servidor desarrollada en C#.

Las restricciones de la base de datos complementarán
las validaciones realizadas por la aplicación.

## 6. Normalización

### 6.1. Primera forma normal (1FN)

El modelo cumple la primera forma normal porque:

- Cada tabla dispone de una clave primaria.
- Los atributos almacenan valores atómicos.
- No existen grupos de atributos repetitivos.
- No se almacenan listas de entidades en un atributo.

Los atributos de tipo ENUM almacenan un único valor
de entre los permitidos.

El atributo notas representa un campo de texto libre
y no sustituye a los atributos estructurados.

### 6.2. Segunda forma normal (2FN)

El modelo cumple la segunda forma normal porque:

- Cumple la primera forma normal.
- Todas las claves candidatas identificadas son simples.
- No existen dependencias funcionales parciales.

La presencia de claves foráneas no implica la
existencia de una clave primaria compuesta.

### 6.3. Tercera forma normal (3FN)

Durante la normalización del modelo original se
identificó la siguiente dependencia transitiva:

    codCandidatura → codEmpresa → codUsuario

Esta dependencia se producía porque cada empresa
pertenecía exclusivamente al catálogo de un usuario,
mientras que ambos identificadores se almacenaban
en CANDIDATURA.

Para resolverla, se trasladó la clave foránea
codUsuario desde CANDIDATURA hasta EMPRESA.

La estructura resultante es:

    USUARIO → EMPRESA → CANDIDATURA

Esta modificación elimina la dependencia transitiva
identificada, reduce la redundancia y simplifica
las restricciones de integridad.

Con las dependencias funcionales identificadas,
el modelo resultante cumple la tercera forma normal.

## 7. Representación del modelo relacional

PK: clave primaria.
FK: clave foránea.

    USUARIO (
        codUsuario [PK],
        nombre,
        correo,
        contraseña,
        fechaRegistro
    )

    EMPRESA (
        codEmpresa [PK],
        codUsuario [FK],
        nombre,
        sector,
        enlace
    )

    CANDIDATURA (
        codCandidatura [PK],
        codEmpresa [FK],
        titulo,
        fechaAplicacion,
        estadoCandidatura,
        estadoOferta,
        enlace,
        notas,
        fechaEntrevista,
        horaEntrevista,
        portalEmpleo,
        ubicacion,
        modalidad
    )

## 8. Resumen del modelo

| Elemento | Cantidad |
|---|---|
| Tablas | 3 |
| Columnas | 23 |
| Claves primarias | 3 |
| Claves foráneas | 2 |
| Relaciones | 2 |
| Atributos ENUM | 3 |
| Forma normal alcanzada | 3FN |

## 9. Consideraciones pendientes de implementación

- Definir el criterio de identificación de empresas
  duplicadas dentro de un mismo catálogo.
- Implementar las transacciones y los mecanismos
  de control de concurrencia.
- Validar los campos de texto obligatorios para
  impedir valores vacíos.
- Validar las horas de entrevista dentro del rango
  correspondiente a una hora del día.
- Garantizar la integridad al modificar la empresa
  asociada a una candidatura.
- Implementar y comprobar las restricciones mediante
  pruebas sobre la base de datos.
- Implementar la autenticación y autorización.

## 10. Estado de la fase

Diseño lógico completado y normalizado hasta 3FN.

Pendiente de implementación física y validación
mediante pruebas en MySQL.