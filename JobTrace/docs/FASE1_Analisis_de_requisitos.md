# JOBTRACE — FASE 1: ANÁLISIS DE REQUISITOS

Fecha: 05/12/2026
Versión objetivo: 1.0

## 1. Objetivo

Desarrollar una aplicación web para registrar, organizar y realizar un seguimiento de las candidaturas laborales, ampliable en el futuro a otros ámbitos, como la búsqueda de vivienda.

## 2. Datos de las candidaturas

- Nombre de la empresa.
- Título del puesto.
- Fecha de aplicación.
- Enlace de la oferta.
- Notas.
- Estado de la candidatura.
- Estado de disponibilidad de la oferta.
- Usuario propietario.

## 3. Funcionalidades

- Registro público de usuarios.
- Inicio y cierre de sesión obligatorios para el acceso a candidaturas.
- Registro, consulta, modificación y eliminación de candidaturas (CRUD).
- Búsqueda por nombre de empresa o título del puesto.
- Filtrado por estados.
- Actualización manual de estados.
- Conservación de ofertas retiradas de los portales.
- Enlace a Google Calendar para programar entrevistas.
- Registro de empresas sin duplicados.
- Asociación de múltiples candidaturas a una misma empresa.

## 4. Estados

Candidatura:
- En proceso.
- Descartada.
- Entrevista.
- Contratado.

Oferta:
- Activa.
- Retirada.

Ambos estados serán independientes.

## 5. Interfaz

- Pantalla de inicio de sesión.
- Pantalla de registro.
- Barra de navegación lateral.
- Formulario de nueva candidatura.
- Listado de candidaturas.
- Barra superior con buscador y filtros.

## 6. Seguridad y acceso

- Desarrollo y pruebas inicialmente de uso personal.
- Acceso multiusuario en la versión 1.0.
- Cada usuario únicamente podrá acceder a sus propias candidaturas.

## 7. Tecnologías previstas

- C#.
- .NET / ASP.NET Core.
- Blazor.
- HTML y CSS.
- MySQL.
- MySQL Workbench.
- Git y GitHub.

## 8. Ampliaciones futuras

- Comprobación automática de disponibilidad de ofertas.
- Detección de ofertas republicadas.
- Integración mediante API con Google Calendar.
- Ampliación a otros ámbitos.

## 9. Metodología

Desarrollo manual del proyecto, utilizando IA exclusivamente como herramienta de consulta} y revisión técnica.