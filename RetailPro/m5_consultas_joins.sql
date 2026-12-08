USE Ventas_Tech_DB;
GO


IF NOT EXISTS (SELECT 1 FROM clientes WHERE id_cliente = 6)
    INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro)
    VALUES (6, 'Diego Fernández', 'diego@mail.com', 'La Plata', '2024-03-20');

IF NOT EXISTS (SELECT 1 FROM productos WHERE id_producto = 7)
    INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo)
    VALUES (7, 'Webcam HD', 2, 60.00, 25, 1);
GO

-- Consulta 1: Vista base del proyecto (INNER JOIN)
-- Propósito: ver cada venta con el nombre del cliente, el producto y la categoría.
SELECT v.id_venta,
       v.fecha_venta,
       c.id_cliente,
       c.nombre AS cliente,
       c.ciudad,
       p.nombre_producto AS producto,
       cat.nombre_categoria AS categoria,
       v.cantidad,
       v.precio_unitario,
       v.cantidad * v.precio_unitario AS total_venta
FROM ventas v
INNER JOIN clientes   c   ON v.id_cliente   = c.id_cliente
INNER JOIN productos  p   ON v.id_producto  = p.id_producto
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;
-- Hallazgo: salen 10 filas, una por cada venta. No se perdió ninguna.

-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: encontrar clientes que nunca compraron.
SELECT c.nombre,
       c.email,
       c.fecha_registro
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;
-- Hallazgo: 1 cliente de 6 nunca compró (Diego Fernández). CRM puede contactarlo.

-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Propósito: encontrar productos que nunca se vendieron.
SELECT p.nombre_producto,
       cat.nombre_categoria AS categoria,
       p.precio
FROM productos p
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas v ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;
-- Hallazgo: 1 producto de 7 nunca se vendió (Webcam HD). Producto puede revisar su precio o hacerle una promo.

-- Consulta 4: Consolidado por período (UNION ALL)
-- Propósito: comparar lo vendido en dos períodos de marzo.
SELECT canal,
       SUM(total) AS total_canal
FROM (
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Marzo hasta el 10' AS canal
    FROM ventas
    WHERE fecha_venta <= '2024-03-10'
    UNION ALL
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Marzo desde el 11' AS canal
    FROM ventas
    WHERE fecha_venta > '2024-03-10'
) AS consolidado
GROUP BY canal
ORDER BY total_canal DESC;
-- Hallazgo: hasta el 10 de marzo se vendió más (3.620 contra 2.824).
