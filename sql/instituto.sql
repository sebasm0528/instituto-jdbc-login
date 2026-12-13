CREATE DATABASE IF NOT EXISTS instituto CHARACTER SET utf8mb4;
USE instituto;

-- 1) estudiantes (datos ficticios)
CREATE TABLE IF NOT EXISTS estudiantes (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(100) NOT NULL,
 apellido VARCHAR(100) NOT NULL,
 carrera VARCHAR(100) NOT NULL,
 edad INT NOT NULL,
 promedio DECIMAL(5,2) NULL
);

-- 2) asignaturas
CREATE TABLE IF NOT EXISTS asignaturas (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(100) NOT NULL,
 creditos INT NOT NULL
);

-- 3) usuarios
CREATE TABLE IF NOT EXISTS usuarios (
 id INT AUTO_INCREMENT PRIMARY KEY,
 usuario VARCHAR(50) NOT NULL UNIQUE,
 contrasena VARCHAR(255) NOT NULL,
 perfil ENUM('ESTUDIANTE','PROFESOR') NOT NULL,
 estudiante_id INT UNIQUE,
 FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id),
 CHECK ((perfil='ESTUDIANTE' AND estudiante_id IS NOT NULL)
 OR (perfil='PROFESOR' AND estudiante_id IS NULL))
);

-- 4) notas
CREATE TABLE IF NOT EXISTS notas (
 id INT AUTO_INCREMENT PRIMARY KEY,
 estudiante_id INT NOT NULL,
 asignatura_id INT NOT NULL,
 profesor_id INT NOT NULL,
 calificacion DECIMAL(4,2) NOT NULL,
 FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id),
 FOREIGN KEY (asignatura_id) REFERENCES asignaturas(id),
 FOREIGN KEY (profesor_id) REFERENCES usuarios(id),
 CHECK (calificacion BETWEEN 0 AND 10),
 UNIQUE (estudiante_id, asignatura_id)
);

-- Datos ficticios (ejecutar una sola vez)
INSERT INTO estudiantes (nombre, apellido, carrera, edad, promedio)
VALUES ('Ana', 'Perez', 'Tecnologia Superior en Desarrollo de Software', 20, NULL),
       ('Luis', 'Gomez', 'Tecnologia Superior en Desarrollo de Software', 21, NULL);

INSERT INTO asignaturas (nombre, creditos)
VALUES ('Programacion Orientada a Objetos', 4),
       ('Bases de Datos', 4);

-- Cuentas de prueba: verificar los ID reales de Ana y Luis (aqui 1 y 2)
INSERT INTO usuarios (usuario, contrasena, perfil, estudiante_id)
VALUES ('ana', SHA2('ana123',256), 'ESTUDIANTE', 1),
       ('luis', SHA2('luis123',256), 'ESTUDIANTE', 2),
       ('profesor', SHA2('profe123',256), 'PROFESOR', NULL);

SELECT * FROM estudiantes;
SELECT * FROM asignaturas;
