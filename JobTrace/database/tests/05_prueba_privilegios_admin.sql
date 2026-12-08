USE jobtrace;
/* 
	Prueba de privilegios de jobtrace_admin
*/
CREATE TABLE prueba_admin (
	id INT PRIMARY KEY
);

SELECT * FROM prueba_admin;

ALTER TABLE prueba_admin
ADD COLUMN nombre VARCHAR(100) NULL;

DROP TABLE prueba_admin;

SELECT * FROM sakila.actor;