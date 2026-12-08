USE jobtrace;

SELECT * FROM prueba_backup;
SELECT * FROM candidatura;
SELECT * FROM empresa;
SELECT * FROM usuario;

CREATE TABLE create_backup (
	id INT PRIMARY KEY
);

ALTER TABLE prueba_backup
ADD COLUMN nombre VARCHAR(100) NULL;

DROP TABLE prueba_backup;

SELECT * FROM sakila.actor;


START TRANSACTION;

INSERT INTO candidatura (codEmpresa, titulo, fechaAplicacion)
VALUES (9, 'Prueba backup', '2026-12-08');
SET @idCandidatura = LAST_INSERT_ID();

UPDATE candidatura
SET titulo = 'Backup update'
WHERE codCandidatura = @idCandidatura;

DELETE FROM candidatura
WHERE codCandidatura = @idCandidatura;

ROLLBACK;