/*
    Proyecto: JobTrace
    Archivo: 02_pruebas_transacciones.sql
    Fecha: 07/12/2026

    Pruebas manuales de transacciones y validacion
    de las reglas de negocio.

    Ejecutar las instrucciones individualmente.
    Los identificadores utilizados corresponden
    a los registros existentes durante las pruebas.
    Algunas instrucciones provocan errores intencionadamente.
*/
USE jobtrace;

START TRANSACTION;
INSERT INTO empresa (codUsuario, nombre, sector)
VALUES (1, 'Empresa transaccion', 'IT');
SELECT * FROM empresa;
ROLLBACK;

START TRANSACTION;
INSERT INTO empresa (codUsuario, nombre, sector)
VALUES (1, 'Empresa error', 'IT');
SELECT codEmpresa, nombre FROM empresa;
INSERT INTO candidatura (codEmpresa, titulo, fechaAplicacion, horaEntrevista)
VALUES (7, 'Candidatura error', '2026-12-07', '10:30:00');
ROLLBACK;
SELECT * FROM candidatura;

START TRANSACTION;
INSERT INTO empresa (codUsuario, nombre, sector)
VALUES (1, 'Empresa commit', 'IT');
SELECT codEmpresa, nombre FROM empresa;
SELECT LAST_INSERT_ID();
INSERT INTO candidatura (codEmpresa, titulo, fechaAplicacion)
VALUES (LAST_INSERT_ID(), 'Tecnico commit', '2026-12-07'); 
COMMIT;

START TRANSACTION;
INSERT INTO empresa (codUsuario, nombre, sector)
VALUES (1, 'Empresa multiple', 'IT');
SET @idEmpresa = LAST_INSERT_ID();
INSERT INTO candidatura (codEmpresa, titulo, fechaAplicacion)
VALUES (@idEmpresa, 'Prueba candidatura m1', '2026-12-07');
INSERT INTO candidatura (codEmpresa, titulo, fechaAplicacion)
VALUES (@idEmpresa, 'Prueba candidatura m2', '2026-12-07');
INSERT INTO candidatura (codEmpresa, titulo, fechaAplicacion)
VALUES (@idEmpresa, 'Prueba candidatura m3', '2026-12-07');
COMMIT;

SELECT * FROM candidatura;
SELECT * FROM empresa;

SELECT codEmpresa AS Codigo INTO @idEmpresa
FROM candidatura AS c
WHERE c.codCandidatura = 9;

SELECT @idEmpresa;

SELECT COUNT(*) INTO @cantidad
FROM candidatura AS c
WHERE c.codEmpresa = @idEmpresa;

SELECT @cantidad;

DELETE FROM empresa
WHERE codEmpresa = @idEmpresa AND @cantidad = 0;

/* Implementacion del algoritmo para eliminar empresas sin candidaturas y respetar las que aun tienen */

/* Eliminar empresas sin candidaturas */
START TRANSACTION;
/* Obtener el codEmpresa de la 9na candidatura */
SELECT codEmpresa INTO @idEmpresa
FROM candidatura AS c
WHERE c.codCandidatura = 9;

/* Eliminar la 9na candidatura */
DELETE FROM candidatura
WHERE codCandidatura = 9;

/* Contar las restantes de la empresa */
SELECT COUNT(*) INTO @cantidad
FROM candidatura AS c
WHERE c.codEmpresa = @idEmpresa;

/* DELETE condicional para quitar empresas sin candidaturas */
DELETE FROM empresa
WHERE codEmpresa = @idEmpresa AND @cantidad = 0;

/* Consulta de tablas */
SELECT * FROM empresa;
SELECT * FROM candidatura;

/* Deshacer cambios */
ROLLBACK;

/* Respetar empresas que aun tienen candidaturas */

START TRANSACTION;
/* Obtener el codEmpresa de la 10ma candidatura */
SELECT codEmpresa INTO @idEmpresa
FROM candidatura AS c
WHERE c.codCandidatura = 10;

/* Eliminar la 10ma candidatura */
DELETE FROM candidatura
WHERE codCandidatura = 10;

/* Contar las restantes de la empresa */
SELECT COUNT(*) INTO @cantidad
FROM candidatura AS c
WHERE c.codEmpresa = @idEmpresa;

/* DELETE condicional para quitar empresas sin candidaturas */
DELETE FROM empresa
WHERE codEmpresa = @idEmpresa AND @cantidad = 0;

/* Consulta de tablas */
SELECT * FROM empresa;
SELECT * FROM candidatura;

/* Deshacer cambios */
ROLLBACK;





