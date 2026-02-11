# 🐬 SQL Session 4: Correlated Subqueries & NOT EXISTS

Este entorno está enfocado en el análisis de datos comerciales mediante funciones de agregación y lógica de agrupamiento. Trabajamos con una estructura de negocio que incluye el control de productos, su categorización, clientes y el registro de pedidos.

## 🐬 Como Iniciar esta Sesión

1.  **Levantar el entorno:**
    Asegúrate de tener Docker instalado y ejecuta:
    ```bash
    docker-compose up -d
    ```

2.  **Acceder al Gestor:**
    Abre tu navegador en [http://localhost:8080](http://localhost:8080) e ingresa con las credenciales:
    * **Usuario:** `practice`
    * **Contraseña:** `practice`
    * **Servidor:** `db`

## 🐬 Guía de Ejercicios y Soluciones

* **Ejercicio 1:** Encontrar el producto mas caro de cada categoria.

![Ejercicio 1](./Ejercicios/Ejercicios-Resueltos/Ejercicio-1.png)

* **Ejercicio 2:** Listar clientes sin compras.

![Ejercicio 2](./Ejercicios/Ejercicios-Resueltos/Ejercicio-2.png)

📁 Session 4/
├── 📄 01-setup.sql      
├── 📄 02-ejercicios.sql 
├── 📄 docker-compose.yml 
└── 📄 README.md         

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

