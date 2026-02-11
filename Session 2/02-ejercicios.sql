/* EJERCICIO 1: Cruce Total de Clientes y Pedidos */
SELECT clientes.nombre AS "Cliente", pedidos.id AS "ID Pedido"
FROM clientes
LEFT JOIN pedidos ON clientes.id = pedidos.cliente_id
UNION
SELECT clientes.nombre AS "Cliente", pedidos.id AS "ID Pedido"
FROM clientes
RIGHT JOIN pedidos ON clientes.id = pedidos.cliente_id;

/* EJERCICIO 2: Catálogo de Productos vs Ventas */
SELECT productos.nombre AS "Producto", detalle_pedido.pedido_id
FROM detalle_pedido
RIGHT JOIN productos ON detalle_pedido.producto_id = productos.id;

/* EJERCICIO 3: Productos con Movimiento */
SELECT DISTINCT productos.id, productos.nombre AS "Producto con Venta"
FROM productos
INNER JOIN detalle_pedido ON productos.id = detalle_pedido.producto_id;

/* EJERCICIO 4: Fidelización de Clientes */
SELECT DISTINCT clientes.nombre AS "Cliente Fiel"
FROM clientes
INNER JOIN pedidos ON clientes.id = pedidos.cliente_id;