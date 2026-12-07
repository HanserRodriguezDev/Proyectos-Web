CREATE DATABASE IF NOT EXISTS jobtrace;
USE jobtrace;
CREATE TABLE usuario (
	codUsuario INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(254) NOT NULL UNIQUE,
    contraseña VARCHAR(255) NOT NULL,
    fechaRegistro DATE NOT NULL DEFAULT (CURRENT_DATE)
);
CREATE TABLE empresa (
	codEmpresa INT PRIMARY KEY AUTO_INCREMENT,
    codUsuario INT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    sector VARCHAR(100) NULL,
    enlace VARCHAR(2048) NULL,
    FOREIGN KEY (codUsuario) REFERENCES usuario(codUsuario) ON DELETE CASCADE,
    CONSTRAINT uq_empresa_usuario_nombre UNIQUE (codUsuario, nombre)
);
CREATE TABLE candidatura (
	codCandidatura INT PRIMARY KEY AUTO_INCREMENT,
    codEmpresa INT NOT NULL,
    titulo VARCHAR(400) NOT NULL,
    fechaAplicacion DATE NOT NULL,
    estadoCandidatura ENUM('En proceso', 'Descartada', 'Entrevista', 'Contratado') NOT NULL DEFAULT 'En proceso',
    estadoOferta ENUM('Activa', 'Retirada') NOT NULL DEFAULT 'Activa',
    enlace VARCHAR(2048) NULL,
    notas TEXT NULL,
    fechaEntrevista DATE NULL,
    horaEntrevista TIME NULL,
    portalEmpleo VARCHAR(100) NULL,
    ubicacion VARCHAR(100) NULL,
    modalidad ENUM('Presencial', 'Remoto', 'Híbrido') NULL,
    FOREIGN KEY (codEmpresa) REFERENCES empresa(codEmpresa) ON DELETE CASCADE,
    CHECK (horaEntrevista IS NULL OR fechaEntrevista IS NOT NULL)
);



    
