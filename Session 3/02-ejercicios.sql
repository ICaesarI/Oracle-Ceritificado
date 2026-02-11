/* EJERCICIO 1: Salario máximo entre todos los empleados */
SELECT MAX(salario) AS "Salario Máximo" FROM empleados;

/* EJERCICIO 2: Salario mínimo entre todos los empleados */
SELECT MIN(salario) AS "Salario Mínimo" FROM empleados;

/* EJERCICIO 3: Total de la suma de todos los salarios */
SELECT SUM(salario) AS "Nómina Total" FROM empleados;

/* EJERCICIO 4: Promedio de todos los empleados */
SELECT AVG(salario) AS "Promedio Salarial" FROM empleados;

/* EJERCICIO 5: Número total de empleados con puesto de Arquitecto */
-- Nota: En tu INSERT no hay arquitectos, el resultado será 0 o vacío
SELECT COUNT(empleID) AS "Total Arquitectos" FROM empleados WHERE puesto = 'Arquitectura';

/* EJERCICIO 6: Salario promedio de cada puesto (GROUP BY) */
SELECT puesto, AVG(salario) AS "Promedio por Puesto" 
FROM empleados 
GROUP BY puesto;

/* EJERCICIO 7: Nombres de los centros con dos o más departamentos */
SELECT centro FROM departamentos GROUP BY (centro) HAVING COUNT(deptID) >= 2;

/* EJERCICIO 8: Puestos con un empleado o más con sueldo mayor a 17000 */
SELECT puesto, COUNT(empleID) FROM empleados WHERE salario > 17000 GROUP BY (puesto) HAVING COUNT(puesto) >= 1;

/* EJERCICIO 9: Puestos con dos empleados o más con sueldo mayor a 11000 */
SELECT puesto, COUNT(empleID) FROM empleados WHERE salario > 11000 GROUP BY (puesto) HAVING COUNT(puesto) >= 2;

/* EJERCICIO 10: Puestos con más de dos empleados con sueldo mayor a 11000 */
SELECT puesto, COUNT(empleID) FROM empleados WHERE salario > 11000 GROUP BY (puesto) HAVING COUNT(puesto) > 2;

/* EJERCICIO 11: Puestos con dos o más empleados con sueldo mayor a 5000 */
SELECT puesto, COUNT(empleID) FROM empleados WHERE salario > 5000 GROUP BY (puesto) HAVING COUNT(puesto) >= 2;

/* EJERCICIO 12: Empleados que ganan más que el promedio */
SELECT nombre, salario FROM empleados WHERE salario > (SELECT AVG(salario) FROM empleados);

/* EJERCICIO 13: Empleados que ganan más que el promedio con columna extra */
SELECT nombre, salario, ROUND((SELECT AVG(salario) FROM empleados), 2) AS 'Salario Promedio' 
FROM empleados 
WHERE salario > (SELECT AVG(salario) FROM empleados);

/* EJERCICIO 14: Empleados que pertenecen a CUCEI */
SELECT nombre FROM empleados WHERE deptID IN (SELECT deptID FROM departamentos WHERE centro = 'CUCEI');

/* EJERCICIO 15: Empleados en el mismo departamento y puesto que Carlos Rodriguez */
SELECT nombre, salario 
FROM empleados
WHERE (puesto, deptID) = (SELECT puesto, deptID FROM empleados WHERE nombre = 'Carlos Rodriguez');

/* EJERCICIO 16: Departamentos con salario promedio mayor al promedio global */
SELECT deptID, AVG(salario)
FROM empleados
GROUP BY deptID
HAVING AVG(salario) > (SELECT AVG(salario) FROM empleados);