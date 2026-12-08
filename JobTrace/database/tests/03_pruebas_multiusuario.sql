USE jobtrace;

/* Creacion de nuevo usuario para las pruebas */
START TRANSACTION;

INSERT INTO usuario (nombre, correo, contraseña)
VALUES ('Usuario de prueba 02', 'prueba2@example.com', 'hash_simulado_002');
SET @idUsuario = LAST_INSERT_ID();

INSERT INTO empresa (codUsuario, nombre, sector)
VALUES (@idUsuario, 'Tech Solutions', 'IT');
SET @idEmpresa = LAST_INSERT_ID();

INSERT INTO candidatura (codEmpresa, titulo, estadoCandidatura, fechaAplicacion, portalEmpleo, ubicacion, modalidad)
VALUES (@idEmpresa, 'Tecnico informatico', 'En proceso', '2026-12-07', 'LinkedIn', 'Tarragona', 'Presencial');
INSERT INTO candidatura (codEmpresa, titulo, estadoCandidatura, fechaAplicacion, portalEmpleo, ubicacion, modalidad)
VALUES (@idEmpresa, 'Soporte tecnico', 'En proceso', '2026-12-07', 'LinkedIn', 'Espana', 'Remoto');

COMMIT;

/* Comprobaciones */
SELECT * FROM usuario;
SELECT * FROM empresa;
SELECT * FROM candidatura;

/* Cambio estructural a la tabla empresa para no permitir duplicacion de empresas por usuario */
ALTER TABLE empresa
ADD CONSTRAINT uq_empresa_usuario_nombre
UNIQUE (codUsuario, nombre);
SHOW CREATE TABLE empresa;

/* Aislamiento de datos */
SELECT e.nombre AS Empresa, c.titulo AS Titulo, c.estadoCandidatura AS Estado, c.fechaAplicacion AS Fecha, c.modalidad AS Modalidad
FROM candidatura AS c
INNER JOIN empresa AS e
ON c.codEmpresa = e.codEmpresa
WHERE e.codUsuario = 1;

SELECT e.nombre AS Empresa, c.titulo AS Titulo, c.estadoCandidatura AS Estado, c.fechaAplicacion AS Fecha, c.modalidad AS Modalidad
FROM candidatura AS c
INNER JOIN empresa AS e
ON c.codEmpresa = e.codEmpresa
WHERE e.codUsuario = 3;

/* 
	Resultados favorables:
	No se comparte informacion de
	las candidaturas ni empresas
    entre los usuarios.
*/

/*
	Ultima prueba multiusuario:
	Eliminacion de cuentas.
*/
START TRANSACTION;

DELETE FROM usuario
WHERE codUsuario = 3;

ROLLBACK;

/* Comprobaciones */
SELECT * FROM usuario;
SELECT * FROM empresa;
SELECT * FROM candidatura;


