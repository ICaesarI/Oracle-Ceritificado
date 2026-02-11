SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE categorias (
    id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE productos (
    id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    id_categoria INT NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_categoria FOREIGN KEY (id_categoria) REFERENCES categorias(id)
);

-- Datos de prueba
INSERT INTO categorias VALUES (1, 'Electrónica'), (2, 'Hogar');
INSERT INTO productos VALUES 
(1, 'Laptop', 1, 1500.00), 
(2, 'Mouse', 1, 25.00), 
(3, 'Sofa', 2, 800.00), 
(4, 'Silla', 2, 150.00);

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre_cliente VARCHAR(50)
);

CREATE TABLE pedidos (
    id_pedidos INT PRIMARY KEY,
    id_cliente INT,
    fecha_pedido DATE,
    CONSTRAINT fk_pedidos_clientes FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

INSERT INTO clientes (id_cliente, nombre_cliente) VALUES 
(1, 'acme corp'), 
(2, 'globex'), 
(3, 'initech');

INSERT INTO pedidos (id_pedidos, id_cliente, fecha_pedido) VALUES 
(101, 1, '2026-02-01');

SET FOREIGN_KEY_CHECKS = 1;