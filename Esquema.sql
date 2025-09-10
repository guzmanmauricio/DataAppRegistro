
-- Crear la base de datos
CREATE DATABASE proyecto;
USE proyecto;

-- Tabla profesor
CREATE TABLE tblprofesor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL
);

-- Tabla asignatura
CREATE TABLE tblasignatura (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    codigo_asignatura VARCHAR(20) NOT NULL UNIQUE
);

-- Tabla clase
CREATE TABLE tblclase (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_profesor INT NOT NULL,
    id_asignatura INT NOT NULL,
    fecha DATE NOT NULL,
    FOREIGN KEY (id_profesor) REFERENCES tblprofesor(id),
    FOREIGN KEY (id_asignatura) REFERENCES tblasignatura(id)
);
