SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS departamentos (
    id_departamento INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS empleados (
    id_empleado INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    salario DECIMAL(10, 2) NOT NULL,
    id_departamento INT,
    CONSTRAINT fk_dept FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento)
);

CREATE TABLE IF NOT EXISTS categorias (
    id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS productos (
    id_producto INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    id_categoria INT NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    CONSTRAINT fk_categoria_prod FOREIGN KEY (id_categoria) REFERENCES categorias(id)
);

TRUNCATE TABLE empleados;
TRUNCATE TABLE departamentos;
TRUNCATE TABLE productos;
TRUNCATE TABLE categorias;

INSERT INTO departamentos (id_departamento, nombre) VALUES 
(1, 'Sistemas'),
(2, 'Recursos Humanos'),
(3, 'Contabilidad'),
(4, 'Marketing');

INSERT INTO empleados (id_empleado, nombre, salario, id_departamento) VALUES 
(101, 'Ana Lopez', 25000.00, 1),
(102, 'Carlos Ruiz', 30000.00, 1),
(103, 'Maria Garcia', 18000.00, 2),
(104, 'Juan Perez', 22000.00, 2),
(105, 'Pedro Gomez', 35000.00, 3),
(106, 'Laura Torres', 15000.00, 1);

INSERT INTO categorias (id, nombre) VALUES 
(1, 'Electrónica'),
(2, 'Hogar'),
(3, 'Oficina');

INSERT INTO productos (id_producto, nombre, id_categoria, precio, stock) VALUES 
(1, 'Laptop Pro', 1, 1500.00, 10),
(2, 'Mouse Óptico', 1, 25.00, 2),
(3, 'Sofá Cama', 2, 800.00, 7),
(4, 'Silla Gamer', 3, 150.00, 4),
(5, 'Monitor 4K', 1, 450.00, 1),
(6, 'Escritorio L', 3, 200.00, 15);

