# JobTrace · Fase 2 — Diseño del modelo conceptual

**Fecha** 05/12/2026

## 1. ENTIDADES Y ATRIBUTOS


### USUARIO

- codUsuario (Identificador)
- nombre
- correo
- contraseña
- fechaRegistro

### EMPRESA

- codEmpresa (Identificador)
- nombre
- sector
- enlace

### CANDIDATURA

- codCandidatura (Identificador)
- titulo
- fechaAplicacion
- estadoCandidatura
- estadoOferta
- enlace
- notas
- fechaEntrevista
- horaEntrevista
- portalEmpleo
- ubicacion
- modalidad

## 2. RELACIONES Y CARDINALIDADES


```text
USUARIO -- (1,1) -- Registra -- (0,N) -- CANDIDATURA
CANDIDATURA -- (1,N) -- Pertenece -- (1,1) -- EMPRESA
```

No existe relación directa entre USUARIO y EMPRESA.

## 3. OBLIGATORIEDAD


### USUARIO

Todos los atributos son obligatorios.

### EMPRESA

Obligatorios: codEmpresa, nombre.
Opcionales: sector, enlace.

### CANDIDATURA

Obligatorios: codCandidatura, titulo, fechaAplicacion, estadoCandidatura, estadoOferta.
Opcionales: enlace, notas, fechaEntrevista, horaEntrevista, portalEmpleo, ubicacion, modalidad.

## 4. REGLAS DE NEGOCIO


- El correo electrónico del usuario debe ser único.
- La fecha de registro se genera automáticamente.
- Cada candidatura pertenece a un único usuario y a una única empresa.
- Un usuario puede existir sin candidaturas.
- Una empresa debe tener al menos una candidatura asociada.
- Los catálogos de empresas son individuales.
- No se pueden compartir registros de empresas entre usuarios.
- Al eliminar la última candidatura de una empresa, se elimina también su registro.
- Cada candidatura puede tener una única entrevista registrada simultáneamente.
- La entrevista puede actualizarse y conservarse su información anterior en las notas, previa confirmación del usuario.
- Las contraseñas se almacenarán mediante hash seguro.

## 5. ESTADOS


### Estado de candidatura

- En proceso.
- Entrevista.
- Descartada.
- Contratado.

### Estado de oferta

- Activa.
- Retirada.

## 6. RESULTADO


Modelo conceptual compuesto por 3 entidades, 21 atributos, 3 identificadores y 2 relaciones.

Diagrama entidad-relación elaborado con Draw.io.

![Diagrama entidad-relación de JobTrace](./entidad-relacion.jpg)

Las restricciones relativas al aislamiento de los catálogos y a la existencia de empresas con al menos una candidatura deberán garantizarse durante la implementación.

Estado de la fase: COMPLETADA.
