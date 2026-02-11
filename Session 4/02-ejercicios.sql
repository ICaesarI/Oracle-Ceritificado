/* EJERCICIO 1: Encontrar el producto mas caro de cada categoria */
SELECT c.nombre AS "Nombre Categoria", 
       p.nombre AS "Nombre Producto", 
       p.precio AS "Precio Unitario"
FROM categorias c
JOIN productos p ON c.id = p.id_categoria
WHERE p.precio = (
    SELECT MAX(precio) 
    FROM productos p2 
    WHERE p2.id_categoria = c.id
);

/* EJERCICIO 2: Listar clientes sin compras */
SELECT c.id_cliente, c.nombre_cliente 
FROM clientes c
WHERE NOT EXISTS (
    SELECT 1 
    FROM pedidos p 
    WHERE p.id_cliente = c.id_cliente
);