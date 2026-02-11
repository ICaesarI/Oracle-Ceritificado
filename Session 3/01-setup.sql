SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS departamentos;

CREATE TABLE empleados(
  empleID INT PRIMARY KEY,
  nombre VARCHAR(50),
  salario DECIMAL(10, 2),
  puesto VARCHAR(50),
  deptID INT
);

CREATE TABLE departamentos(
  deptID INT PRIMARY KEY,
  nombre VARCHAR(50),
  centro VARCHAR(50)
);

INSERT INTO departamentos (deptID, nombre, centro) VALUES
(56, 'Recursos Humanos', 'CUCEI'),
(78, 'Fisica y Matematicas', 'CUCEI'),
(79, 'Arquitectura', 'CUAAD'),
(84, 'Administracion de Empresas', 'CUCEA'),
(90, 'Informatica', 'CUCEI'),
(95, 'Psicologia', 'CUCS');

INSERT INTO empleados (empleID, nombre, salario, puesto, deptID) VALUES
(1230, 'Juan Perez', 12000.00, 'Profesorado', 78),
(1231, 'Maria Gomez', 13500.00, 'Cordinacion', 84),
(1237, 'Carlos Rodriguez', 15000.00, 'Profesorado', 78),
(1238, 'Ana Martinez', 5800.00, 'Temporal', 90),
(1240, 'Luis Fernandez', 11250.00, 'Profesorado', 95),
(1241, 'Sofia Lopez', 5500.00, 'Temporal', 78),
(1242, 'Miguel Torres', 17900.00, 'Cordinacion', 95);

SET FOREIGN_KEY_CHECKS = 1;