USE Ventas_Tech_DB;
GO

-- CONSULTA 1: Resumen ejecutivo mensual
SELECT YEAR(fecha_venta) AS año,
       MONTH(fecha_venta) AS mes,
       SUM(cantidad * precio_unitario) AS total_facturado,
       COUNT(id_venta) AS cantidad_pedidos,
       CAST(AVG(cantidad * precio_unitario) AS DECIMAL(10,2)) AS ticket_promedio
FROM ventas
GROUP BY YEAR(fecha_venta), MONTH(fecha_venta)
ORDER BY año, mes;

-- CONSULTA 2: Ranking de productos (Top 5)
SELECT TOP 5 id_producto,
       SUM(cantidad) AS unidades_vendidas,
       SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- CONSULTA 3: Clientes recurrentes
SELECT id_cliente,
       COUNT(id_venta) AS cantidad_pedidos,
       SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
WHERE id_cliente IS NOT NULL
GROUP BY id_cliente
HAVING COUNT(id_venta) > 1
ORDER BY cantidad_pedidos DESC, total_gastado DESC;

-- CONSULTA 4: Productos por encima / por debajo del promedio
WITH ventas_por_producto AS (
  SELECT id_producto,
         SUM(cantidad * precio_unitario) AS total_producto
  FROM ventas
  GROUP BY id_producto
)
SELECT id_producto,
       total_producto,
       CASE WHEN total_producto >= (SELECT AVG(total_producto) FROM ventas_por_producto)
            THEN 'Por encima' ELSE 'Por debajo'
       END AS evaluacion_promedio
FROM ventas_por_producto
ORDER BY total_producto DESC;

-- HALLAZGOS
-- 1. El producto 1 es el que más facturó: 3.600 de un total de 6.444.
-- 2. El producto 2 es el que más unidades vendió (13), pero de los que menos facturó (364).
-- 3. El cliente 1 es el que más gastó (2.640) y todos los clientes compraron 2 veces.
