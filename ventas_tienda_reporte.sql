-- =====================================================================
-- Proyecto: Reporte de ventas de una tienda
-- Autor: Hector
-- Stack: SQL (SQLite)
-- Descripcion: Analisis de clientes, pedidos y productos respondiendo
--              6 preguntas de negocio reales. Primer proyecto de
--              portafolio como Analytics Engineer.
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. ESTRUCTURA DE LAS TABLAS
-- ---------------------------------------------------------------------

PRAGMA foreign_keys = ON;

CREATE TABLE clientes (
  cliente_id INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre     TEXT NOT NULL,
  ciudad     TEXT NOT NULL,
  activo     INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE productos (
  producto_id INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre      TEXT NOT NULL,
  categoria   TEXT NOT NULL,
  precio      REAL NOT NULL
);

CREATE TABLE pedidos (
  pedido_id  INTEGER PRIMARY KEY AUTOINCREMENT,
  cliente_id INTEGER NOT NULL,
  producto   TEXT NOT NULL,
  monto      REAL NOT NULL,
  fecha      TEXT NOT NULL,
  FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id)
);


-- ---------------------------------------------------------------------
-- 2. DATOS DE EJEMPLO
-- ---------------------------------------------------------------------

INSERT INTO clientes (nombre, ciudad, activo) VALUES
('Ana Torres',   'CDMX',        1),
('Luis Ramos',   'Guadalajara', 1),
('Sofia Mendez', 'Monterrey',   0),
('Carlos Vega',  'CDMX',        1),
('Maria Paz',    'Tijuana',     1),
('Pedro Lara',   'Guadalajara', 1),
('Elena Ruiz',   'CDMX',        1),
('Jorge Diaz',   'Monterrey',   1);

INSERT INTO productos (nombre, categoria, precio) VALUES
('telefono',  'Electronica', 999.99),
('audifonos', 'Electronica',  49.99),
('laptop',    'Electronica',1299.99),
('mouse',     'Accesorios',   25.00),
('teclado',   'Accesorios',   75.00),
('lapicero',  'Papeleria',     5.00);

INSERT INTO pedidos (cliente_id, producto, monto, fecha) VALUES
(1, 'telefono',  999.99, '2026-06-01'),
(1, 'audifonos',  49.99, '2026-06-15'),
(2, 'laptop',   1299.99, '2026-06-03'),
(2, 'mouse',       25.00, '2026-06-20'),
(3, 'teclado',    75.00, '2026-06-10'),
(4, 'telefono',  999.99, '2026-06-01'),
(1, 'lapicero',    5.00, '2026-06-05'),
(6, 'laptop',   1299.99, '2026-06-02'),
(6, 'mouse',       25.00, '2026-06-02'),
(7, 'telefono',  999.99, '2026-06-08'),
(7, 'teclado',    75.00, '2026-06-10'),
(8, 'audifonos',  49.99, '2026-06-11'),
(2, 'laptop',   1299.99, '2026-06-12'),
(4, 'mouse',       25.00, '2026-06-14');


-- ---------------------------------------------------------------------
-- 3. VERIFICACION DE DATOS (siempre antes de analizar)
-- ---------------------------------------------------------------------

-- Confirmar conteos antes de correr el analisis
SELECT COUNT(*) AS total_clientes FROM clientes;   -- esperado: 8
SELECT COUNT(*) AS total_pedidos  FROM pedidos;    -- esperado: 14


-- ---------------------------------------------------------------------
-- 4. PREGUNTAS DE NEGOCIO
-- ---------------------------------------------------------------------

-- Pregunta 1: Ventas totales de junio 2026
SELECT SUM(monto) AS ventas_totales, COUNT(*) AS num_pedidos
FROM pedidos
WHERE fecha >= '2026-06-01' AND fecha <= '2026-06-30';


-- Pregunta 2: Top 3 clientes por dinero gastado
SELECT clientes.nombre, SUM(pedidos.monto) AS total_gastado
FROM clientes
INNER JOIN pedidos ON clientes.cliente_id = pedidos.cliente_id
GROUP BY clientes.cliente_id
ORDER BY total_gastado DESC
LIMIT 3;


-- Pregunta 3: Ciudad que genera mas ingresos
SELECT clientes.ciudad, ROUND(SUM(pedidos.monto), 2) AS ingresos
FROM clientes
INNER JOIN pedidos ON clientes.cliente_id = pedidos.cliente_id
GROUP BY clientes.ciudad
ORDER BY ingresos DESC;


-- Pregunta 4: Ticket promedio por categoria de producto
SELECT productos.categoria, ROUND(AVG(pedidos.monto), 2) AS ticket_promedio
FROM productos
INNER JOIN pedidos ON productos.nombre = pedidos.producto
GROUP BY productos.categoria
ORDER BY ticket_promedio DESC;


-- Pregunta 5: Clientes registrados que nunca han comprado
SELECT clientes.nombre, clientes.ciudad
FROM clientes
LEFT JOIN pedidos ON clientes.cliente_id = pedidos.cliente_id
WHERE pedidos.pedido_id IS NULL;


-- Pregunta 6: Clientes activos distintos que compraron en junio
SELECT COUNT(DISTINCT clientes.cliente_id) AS clientes_junio
FROM clientes
INNER JOIN pedidos ON clientes.cliente_id = pedidos.cliente_id
WHERE clientes.activo = 1
  AND pedidos.fecha BETWEEN '2026-06-01' AND '2026-06-30';

-- =====================================================================
-- Fin del reporte
-- =====================================================================
