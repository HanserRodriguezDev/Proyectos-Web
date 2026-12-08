USE jobtrace;

CREATE TABLE prueba_privilegios (
	id INT PRIMARY KEY
);

SELECT * FROM candidatura;
SELECT * FROM empresa;

START TRANSACTION;

INSERT INTO candidatura (codEmpresa, titulo, fechaAplicacion)
VALUES (9, 'Privilegios_insert', '2026-12-08');

SET @idCandidatura = LAST_INSERT_ID();

UPDATE candidatura
SET titulo = 'Privilegios_update'
WHERE codCandidatura = @idCandidatura;

DELETE FROM candidatura
WHERE codCandidatura = @idCandidatura;

ROLLBACK;

SELECT * FROM jobtrace.prueba_privilegios;

ALTER TABLE jobtrace.prueba_privilegios
ADD COLUMN nombre VARCHAR(100);

DROP TABLE jobtrace.prueba_privilegios;

SELECT * FROM sakila.actor;

