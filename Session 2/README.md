# 🐬 SQL Session 2: Advanced JOINs (Full, Right & Logic)

Este entorno profundiza en el uso de uniones avanzadas para el análisis de datos. En esta sesión, el esquema de ventas se expande para gestionar `clientes`, `pedidos`, `productos` y el `detalle_pedido`.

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

### 🐬 Parte 1: INNER JOIN (Coincidencias Exactas)
Se utiliza para obtener registros que tienen una relación directa y existente en ambas tablas.

🐬 Ejercicio 1: Cruce Total de Clientes y Pedidos
Objetivo: Identificar clientes sin compras y pedidos huérfanos.

Técnica: FULL OUTER JOIN (Simulado vía UNION en MySQL).

Resultado visual:

![Ejercicio 1](./Ejercicios/Ejercicios-Resueltos/Ejercicio-1.png)

🐬 Ejercicio 2: Catálogo de Productos vs Ventas
Objetivo: Listar todos los productos, incluso los que tienen stock pero no han sido vendidos.

Técnica: RIGHT JOIN.

Resultado visual:

![Ejercicio 2](./Ejercicios/Ejercicios-Resueltos/Ejercicio-2.png)

🐬 Ejercicio 3: Productos con Movimiento
Objetivo: Mostrar únicamente los productos que han tenido al menos una venta registrada.

Técnica: INNER JOIN + DISTINCT.

Resultado visual:

![Ejercicio 3](./Ejercicios/Ejercicios-Resueltos/Ejercicio-3.png)

🐬 Ejercicio 4: Fidelización de Clientes
Objetivo: Listar nombres de clientes que han realizado al menos un pedido.

Técnica: INNER JOIN.

Resultado visual:

![Ejercicio 4](./Ejercicios/Ejercicios-Resueltos/Ejercicio-4.png)



```
📁 Session 2/
├── 📁 Ejercicios/
│   └── 📁 Ejercicios Resueltos/
│       ├── 📄 Ejercicio 1.png
│       ├── 📄 Ejercicio 2.png
│       ├── 📄 Ejercicio 3.png
│       ├── 📄 Ejercicio 4.png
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