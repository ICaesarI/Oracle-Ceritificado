/* EJERCICIO 1: Crear una vista que filtre productos con cantidad de stock menos a un umbral espcifico */
CREATE OR REPLACE VIEW V_PRODUCTOS_BAJO_STOCK AS 
SELECT p.id_producto, p.nombre, c.nombre AS categoria, p.precio
FROM productos p
INNER JOIN categorias c ON p.id_categoria = c.id
WHERE p.stock < 5;

SELECT * FROM V_PRODUCTOS_BAJO_STOCK;

/* EJERCICIO 2: Crear vista con JOIN y agregaciones mostrando salario promedio, maximo y numero de empleados por departamento */
CREATE OR REPLACE VIEW V_DEPARTAMENTOS_ESTADISTICAS AS
SELECT d.nombre AS departamento,
       AVG(e.salario) AS salario_promedio,
       MAX(e.salario) AS salario_maximo,
       COUNT(e.id_empleado) AS numero_empleados
FROM departamentos d
LEFT JOIN empleados e ON d.id_departamento = e.id_departamento
GROUP BY d.nombre;

SET FOREIGN_KEY_CHECKS = 1;

SELECT * FROM V_DEPARTAMENTOS_ESTADISTICAS;