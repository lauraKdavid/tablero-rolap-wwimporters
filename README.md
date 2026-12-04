# 📊 Analítica de Inventarios: Entendimiento, ETL y Tablero ROLAP — Wide World Importers

Proyecto académico desarrollado en la Maestría en Inteligencia Analítica para la Toma de Decisiones (MIAD - Universidad de los Andes), que abarca el ciclo completo de ingeniería y analítica de datos para el seguimiento de inventarios de **Wide World Importers**.

🔗 **[Abrir Tablero Interactivo en Looker Studio]((https://datastudio.google.com/s/ogMYfIbOyTY))**

---

## 1. Entendimiento de los Datos
📓 **Notebook:** [`01.Entendimiento_datos_WWImporters_sdp.ipynb`](./01.Entendimiento_datos_WWImporters_sdp.ipynb)

Exploración y perfilamiento de las tablas operativas de origen para validar granularidad, llaves primarias y foráneas (PK/FK), valores faltantes y reglas de negocio antes de diseñar la bodega de datos.

---

## 2. Diseño Multidimensional (ROLAP) e Implementación ETL
📓 **Notebook ETL:** [`03.Diseño_ETL_WWImporters.ipynb`](./03.Diseño_ETL_WWImporters.ipynb)

### Modelo Dimensional (Esquema Estrella)
![Modelo Multidimensional](./02.Modelomultidimensional_movimientos.png)

* **Arquitectura:** Construcción de la tabla de hechos de movimientos articulada con las dimensiones de producto, cliente, proveedor, fecha y tipo de transacción.
* **Transformaciones ETL:** Limpieza, estandarización de llaves, tratamiento de registros faltantes e integración hacia la capa de consulta analítica.

---

## 3. Tablero de Control Ejecutivo
🔗 **[Explorar Tablero en Vivo en Looker Studio](https://datastudio.google.com/reporting/0e173602-1eca-4fcf-ae40-87e549dd4a8c/page/pUhDG?s=ogMYfIbOyTY))**

![Vista del Tablero Wide World Importers](./04.Tablero_Importers_pantalla.png)

Visualización interactiva orientada al análisis de rotación de inventario, comportamiento mensual acumulado y antigüedad de existencias con filtros dinámicos por cliente, proveedor y producto.

---

## 🛠️ Herramientas
`Python` · `PySpark` · `SQL` · `MySQL` · `Modelado Dimensional (ROLAP)` · `Looker Studio`
