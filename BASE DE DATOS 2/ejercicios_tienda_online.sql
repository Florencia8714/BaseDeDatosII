USE tienda_online;

-- =========================================
-- EJERCICIO 1
-- Agregar columna telefono y ciudad a clientes
-- Actualizar teléfono de Ana García
-- =========================================

ALTER TABLE clientes ADD COLUMN telefono VARCHAR(20) NULL;
ALTER TABLE clientes ADD COLUMN ciudad VARCHAR(60) NULL;

UPDATE clientes
SET telefono = '+54 341 4000001'
WHERE nombre = 'Ana Garcia';


-- =========================================
-- EJERCICIO 2
-- Listado de pedidos con cliente, ciudad, fecha,
-- estado y total, ordenado por total descendente
-- =========================================

SELECT
    p.id_pedido,
    c.nombre        AS cliente,
    c.ciudad,
    p.fecha,
    p.estado,
    SUM(dp.cantidad * dp.precio_unitario) AS total
FROM pedidos p
JOIN clientes c        ON p.id_cliente  = c.id_cliente
JOIN detalle_pedido dp ON p.id_pedido   = dp.id_pedido
GROUP BY p.id_pedido, c.nombre, c.ciudad, p.fecha, p.estado
ORDER BY total DESC;


-- =========================================
-- EJERCICIO 3 - Opción A: LEFT JOIN
-- Productos que nunca fueron incluidos en un pedido
-- =========================================

SELECT pr.id_producto, pr.nombre
FROM productos pr
LEFT JOIN detalle_pedido dp ON pr.id_producto = dp.id_producto
WHERE dp.id_producto IS NULL;


-- EJERCICIO 3 - Opción B: Subconsulta con NOT IN

SELECT id_producto, nombre
FROM productos
WHERE id_producto NOT IN (
    SELECT id_producto FROM detalle_pedido
);


-- =========================================
-- EJERCICIO 4
-- Vista resumen_clientes: nombre, ciudad,
-- cantidad de pedidos y monto total acumulado
-- ordenado por monto total descendente
-- =========================================

CREATE VIEW resumen_clientes AS
SELECT
    c.nombre,
    c.ciudad,
    COUNT(DISTINCT p.id_pedido)               AS cantidad_pedidos,
    SUM(dp.cantidad * dp.precio_unitario)     AS monto_total
FROM clientes c
LEFT JOIN pedidos p        ON c.id_cliente = p.id_cliente
LEFT JOIN detalle_pedido dp ON p.id_pedido  = dp.id_pedido
GROUP BY c.id_cliente, c.nombre, c.ciudad
ORDER BY monto_total DESC;

-- Consultar la vista
SELECT * FROM resumen_clientes;
