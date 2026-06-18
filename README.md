# Reporte de ventas de una tienda — SQL

Primer proyecto de análisis de datos con SQL. Responde 6 preguntas de negocio reales sobre clientes, pedidos y productos de una tienda, usando JOINs entre tres tablas relacionadas.

## Qué demuestra este proyecto

- Diseño de tablas relacionadas con llaves primarias y foráneas
- Consultas con `INNER JOIN` y `LEFT JOIN` entre múltiples tablas
- Agregaciones con `SUM`, `COUNT`, `AVG` y `GROUP BY`
- Filtrado de grupos con `HAVING` y filtrado de filas con `WHERE`
- Detección de registros sin coincidencia (`LEFT JOIN ... IS NULL`)
- Conteo de valores únicos con `COUNT(DISTINCT ...)`
- Verificación de datos antes de analizar

## Las 6 preguntas de negocio

1. ¿Cuánto se vendió en total en junio 2026?
2. ¿Quiénes son los 3 mejores clientes por dinero gastado?
3. ¿Qué ciudad genera más ingresos?
4. ¿Cuál es el ticket promedio por categoría de producto?
5. ¿Hay clientes registrados que nunca han comprado?
6. ¿Cuántos clientes activos distintos compraron en junio?

## Cómo correrlo

1. Abre [sqliteonline.com](https://sqliteonline.com)
2. Copia el contenido de `ventas_tienda_reporte.sql`
3. Pégalo en el editor y ejecuta

El archivo crea las tablas, inserta los datos de ejemplo y corre las 6 consultas en orden.

## Stack

- SQL (SQLite)

---

Proyecto de aprendizaje en mi camino hacia Analytics Engineer.
