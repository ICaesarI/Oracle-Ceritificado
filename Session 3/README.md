# 🐬 SQL Session 3: Aggregation, Grouping & Subqueries

Este entorno está enfocado en el análisis de datos masivos mediante funciones de agregación y lógica de agrupamiento. Trabajamos con una estructura organizacional que incluye `empleados`, `puestos`, `departamentos` y `centros`.

---

## 🐬 Como Iniciar esta Sesión

1. **Levantar el entorno:**
   Desde tu terminal dentro de la carpeta `Session 2`, ejecuta:
   ```bash
   docker-compose up -d
   ```

2. **Acceder al Gestor (phpMyAdmin):** 
   Abre tu navegador en: http://localhost:8080
   
   Servidor: db  
   Usuario: practice  
   Contraseña: practice  

---

## 🐬 Guía de Ejercicios y Soluciones

### 📊 Parte 1: Funciones de Agregación
* **Ejercicio 1:** Salario máximo entre todos los empleados.

![Ejercicio 1](./Ejercicios/Ejercicios-Resueltos/Ejercicio-1.png)

* **Ejercicio 2:** Salario mínimo entre todos los empleados.

![Ejercicio 2](./Ejercicios/Ejercicios-Resueltos/Ejercicio-2.png)

* **Ejercicio 3:** Suma total de todos los salarios.

![Ejercicio 3](./Ejercicios/Ejercicios-Resueltos/Ejercicio-3.png)

* **Ejercicio 4:** Promedio de salarios de la empresa.

   ![Ejercicio 4](./Ejercicios/Ejercicios-Resueltos/Ejercicio-4.png)

* **Ejercicio 5:** Número total de empleados con puesto de Arquitecto.

![Ejercicio 5](./Ejercicios/Ejercicios-Resueltos/Ejercicio-5.png)

---

### 📂 Parte 2: Agrupamientos (GROUP BY)
* **Ejercicio 6:** Salario promedio de cada puesto (Ordenado).

![Ejercicio 6](./Ejercicios/Ejercicios-Resueltos/Ejercicio-6.png)

---

### 🔍 Parte 3: Filtros de Grupo (HAVING)
* **Ejercicio 7:** Centros con dos o más departamentos.

![Ejercicio 7](./Ejercicios/Ejercicios-Resueltos/Ejercicio-7.png)

* **Ejercicio 8:** Puestos con 1 o más empleados (Sueldo > 17,000).

![Ejercicio 8](./Ejercicios/Ejercicios-Resueltos/Ejercicio-8.png)

* **Ejercicio 9:** Puestos con 2 o más empleados (Sueldo > 11,000).

![Ejercicio 9](./Ejercicios/Ejercicios-Resueltos/Ejercicio-9.png)

* **Ejercicio 10:** Puestos con más de 2 empleados (Sueldo > 11,000).

![Ejercicio 10](./Ejercicios/Ejercicios-Resueltos/Ejercicio-10.png)

* **Ejercicio 11:** Puestos con 2 o más empleados (Sueldo > 5,000).

![Ejercicio 11](./Ejercicios/Ejercicios-Resueltos/Ejercicio-11.png)

---

### 🚀 Parte 4: Subconsultas (Subqueries)
* **Ejercicio 12:** Empleados que ganan más que el promedio.

![Ejercicio 12](./Ejercicios/Ejercicios-Resueltos/Ejercicio-12.png)

* **Ejercicio 13:** Empleados que ganan más que el promedio + Columna de Promedio Global.

![Ejercicio 13](./Ejercicios/Ejercicios-Resueltos/Ejercicio-13.png)

* **Ejercicio 14:** Empleados que pertenecen a CUCEI.

![Ejercicio 14](./Ejercicios/Ejercicios-Resueltos/Ejercicio-14.png)

* **Ejercicio 15:** Empleados con mismo departamento y puesto que Victoria Carlos Rodriguez.

![Ejercicio 15](./Ejercicios/Ejercicios-Resueltos/Ejercicio-15.png)

* **Ejercicio 16:** Departamentos con salario total promedio mayor al promedio global.

![Ejercicio 16](./Ejercicios/Ejercicios-Resueltos/Ejercicio-16.png)
```
📁 Session 3/
├── 📁 Ejercicios/
│   └── 📁 Ejercicios Resueltos/
│       ├── 📄 Ejercicio 1.png
│       ├── 📄 Ejercicio 2.png
│       ├── 📄 Ejercicio 3.png
│       ├── 📄 Ejercicio 4.png
│       ├── 📄 Ejercicio 5.png
│       ├── 📄 Ejercicio 6.png
│       ├── 📄 Ejercicio 7.png
│       ├── 📄 Ejercicio 8.png
│       ├── 📄 Ejercicio 9.png
│       ├── 📄 Ejercicio 10.png
│       ├── 📄 Ejercicio 11.png
│       ├── 📄 Ejercicio 12.png
│       ├── 📄 Ejercicio 13.png
│       ├── 📄 Ejercicio 14.png
│       ├── 📄 Ejercicio 15.png
│       └── 📄 Ejercicio 16.png
├── 📄 01-setup.sql
├── 📄 02-ejercicios.sql
└── 📄 README.md
```

---

## 🐬 Estructura del Proyecto

- **01-setup.sql:** Script de inicialización (Tablas: clientes, pedidos, productos, detalle_pedido).
- **02-ejercicios.sql:** Solucionario con la lógica de UNION, RIGHT e INNER JOIN.
- **Ejercicios/Ejercicios Resueltos/:** Galería de capturas de pantalla con los resultados esperados
- **docker-compose.yml:** Configuración de la infraestructura (MySQL 8.0)

---

## 🐬 Notas Técnicas

Para resetear la base de datos y forzar la carga de cambios en el script 01-setup.sql, utiliza el siguiente comando:

```bash
docker-compose down -v && docker-compose up -d
```

**Nota sobre las imágenes:** Las imágenes están almacenadas como archivos PNG en la carpeta Ejercicios/Ejercicios Resueltos/. Para visualizarlas, abre cada archivo desde tu explorador de archivos o desde un visor de imágenes.


