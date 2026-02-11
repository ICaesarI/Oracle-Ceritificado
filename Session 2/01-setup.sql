SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS detalle_pedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;


CREATE TABLE clientes (
  cliente_id INT PRIMARY KEY,
  nombre     VARCHAR(50),
  ciudad     VARCHAR(50)
);

INSERT INTO clientes VALUES (1, 'Ana', 'CDMX');
INSERT INTO clientes VALUES (2, 'Luis', 'Guadalajara');
INSERT INTO clientes VALUES (3, 'María', 'Monterrey');
INSERT INTO clientes VALUES (4, 'Carlos', 'CDMX');
INSERT INTO clientes VALUES (5, 'Sofía', 'Puebla');

CREATE TABLE pedidos (
  pedido_id  INT PRIMARY KEY,
  cliente_id INT,
  fecha      DATE,
  CONSTRAINT fk_pedido_cliente
    FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id)
);

INSERT INTO pedidos VALUES (100, 1, '2024-01-10');
INSERT INTO pedidos VALUES (101, 1, '2024-02-15');
INSERT INTO pedidos VALUES (102, 2, '2024-02-20');
INSERT INTO pedidos VALUES (103, 4, '2024-03-01');

CREATE TABLE productos (
  producto_id INT PRIMARY KEY,
  nombre      VARCHAR(50),
  categoria   VARCHAR(30)
);

INSERT INTO productos VALUES (10, 'Laptop', 'Tecnología');
INSERT INTO productos VALUES (11, 'Mouse', 'Tecnología');
INSERT INTO productos VALUES (12, 'Silla', 'Oficina');
INSERT INTO productos VALUES (13, 'Escritorio', 'Oficina');

CREATE TABLE detalle_pedido (
  pedido_id   INT,
  producto_id INT,
  cantidad    INT,
  CONSTRAINT fk_dp_pedido
    FOREIGN KEY (pedido_id) REFERENCES pedidos(pedido_id),
  CONSTRAINT fk_dp_producto
    FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
);

INSERT INTO detalle_pedido VALUES (100, 10, 1);
INSERT INTO detalle_pedido VALUES (100, 11, 2);
INSERT INTO detalle_pedido VALUES (101, 12, 1);
INSERT INTO detalle_pedido VALUES (102, 10, 1);


SET FOREIGN_KEY_CHECKS = 1;