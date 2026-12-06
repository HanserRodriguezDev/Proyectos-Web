USE jobtrace;
/*
    Proyecto: JobTrace
    Archivo: 01_pruebas_basicas.sql
    Fecha: 06/12/2026

    Pruebas manuales de implementación y validación
    de la base de datos.

    Los identificadores utilizados corresponden
    a los registros existentes durante las pruebas.
    No ejecutar el archivo completo de forma automatica.
*/
INSERT INTO usuario (nombre, correo, contraseña)
VALUES ('Usuario de Prueba', 'prueba@example.com', 'hash_simulado_001');

INSERT INTO empresa (codUsuario, nombre, sector)
VALUES (1, 'Tech Solutions', 'Informatica');

INSERT INTO candidatura (codEmpresa, titulo, estadoCandidatura, fechaAplicacion, portalEmpleo, ubicacion, modalidad)
VALUES (3, 'Se me acabaron las ideas', 'En proceso', '2026-12-06', 'LinkedIn', 'Tarragona', 'Remoto');


UPDATE candidatura
SET estadoCandidatura = 'Entrevista',
	fechaEntrevista = '2026-12-10',
    horaEntrevista = '10:30:00'
WHERE codCandidatura = 4;

/* Prueba de integridad del CHECK, resultado esperado error code 3819 */
UPDATE candidatura
SET estadoCandidatura = 'Entrevista',
	fechaEntrevista = NULL,
    horaEntrevista = '10:30:00'
WHERE codCandidatura = 5;

/* Prueba de eliminación en cascada (ON DELETE CASCADE)
   Resultado esperado se elimina la empresa y todas
   sus candidaturas asociadas pero el usuario permanece intacto */

DELETE FROM empresa
WHERE codEmpresa = 1;

SELECT * FROM usuario;
SELECT * FROM empresa;
SELECT * FROM candidatura;
/* Consulta con condiciones */
SELECT u.nombre AS Usuario, e.nombre AS Empresa, c.titulo AS Candidatura, c.estadoCandidatura AS Estado, c.modalidad AS Modalidad
FROM candidatura AS c
INNER JOIN empresa AS e
ON c.codEmpresa = e.codEmpresa
INNER JOIN usuario AS u
ON e.codUsuario = u.codUsuario
WHERE u.codUsuario = 1 
	AND (c.titulo LIKE '%Soporte%'
    OR e.nombre LIKE '%Tech%')
    ORDER BY c.fechaAplicacion DESC;
    
/* Consulta para cantidades */
SELECT c.estadoCandidatura AS Estado, COUNT(*) AS Cantidad
FROM candidatura AS c
INNER JOIN empresa AS e
ON c.codEmpresa = e.codEmpresa
WHERE e.codUsuario = 1
GROUP BY c.estadoCandidatura
HAVING COUNT(*) >= 2;