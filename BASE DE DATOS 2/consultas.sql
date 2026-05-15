CREATE OR REPLACE VIEW resumen_ventas_cliente AS
SELECT
    clientes.id_cliente,
    clientes.nombre                AS cliente,
    clientes.email,
    clientes.ciudad,
    COUNT(DISTINCT pedidos.id_pedido)                         AS total_pedidos,
    MIN(pedidos.fecha)                                        AS primer_pedido,
    MAX(pedidos.fecha)                                        AS ultimo_pedido
FROM clientes 
LEFT JOIN pedidos          ON pedidos.id_cliente = clientes.id_cliente   
LEFT JOIN detalle_pedido  ON detalle_pedido.id_pedido = pedidos.id_pedido    
GROUP BY clientes.id_cliente, clientes.nombre, clientes.email, clientes.ciudad;

-- Consultar
SELECT * FROM resumen_ventas_cliente ORDER BY total_pedidos DESC;

-- Para agregar ciudades
UPDATE clientes SET ciudad = 'Rosario'      WHERE id_cliente = 1;
UPDATE clientes SET ciudad = 'Buenos Aires' WHERE id_cliente = 2;
UPDATE clientes SET ciudad = 'Cordoba'      WHERE id_cliente = 3;
UPDATE clientes SET ciudad = 'Mendoza'      WHERE id_cliente = 4;

-- Solo clientes que compraron algo
SELECT * FROM resumen_ventas_cliente
WHERE total_pedidos > 0
ORDER BY total_pedidos DESC;

-- Cliente con más pedidos
SELECT * FROM resumen_ventas_cliente
ORDER BY total_pedidos DESC
LIMIT 1;

-- Clientes que nunca compraron
SELECT * FROM resumen_ventas_cliente
WHERE total_pedidos = 0;

-- Insertamos cliente sin pedidos para ver el filtro anterior sino no nos muestra nada

INSERT INTO clientes (nombre, email, fecha_registro)
VALUES ('Carlos Ruiz', 'carlos@email.com', '2025-01-01');

-- Ahora sí aparece
SELECT * FROM resumen_ventas_cliente
WHERE total_pedidos = 0;

-- Un pedido especifico
SELECT * FROM vista_detalle_pedidos
WHERE id_pedido = 3;

-- Total del pedido especifico
SELECT
    id_pedido,
    cliente,
    fecha,
    estado,
    SUM(subtotal) AS total
FROM vista_detalle_pedidos
WHERE id_pedido = 3
GROUP BY id_pedido, cliente, fecha, estado;

-- Todos los pedidos de un cliente
SELECT * FROM vista_detalle_pedidos
WHERE cliente = 'Ana Garcia';

-- Ventas por categoria
SELECT
    categoria,
    COUNT(DISTINCT id_pedido)   AS pedidos,
    SUM(cantidad)               AS unidades_vendidas,
    SUM(subtotal)               AS total_vendido
FROM vista_detalle_pedidos
GROUP BY categoria
ORDER BY total_vendido DESC;

-- Total por pedido
SELECT
    id_pedido, cliente, fecha, estado,
    SUM(subtotal) AS total
FROM vista_detalle_pedidos
GROUP BY id_pedido, cliente, fecha, estado  -- ← todos
ORDER BY total DESC;

-- Pedidos entregados con su total
SELECT
    id_pedido,
    cliente,
    fecha,
    SUM(subtotal) AS total
FROM vista_detalle_pedidos
WHERE estado = 'entregado'
GROUP BY id_pedido, cliente, fecha
ORDER BY total DESC;

-- Productos que incluye cada pedido entregado
SELECT
    id_pedido,
    cliente,
    fecha,
    producto,
    cantidad,
    subtotal
FROM vista_detalle_pedidos
WHERE estado = 'entregado'
ORDER BY id_pedido, subtotal DESC;

-- Productos más vendidos
SELECT
    producto,
    categoria,
    SUM(cantidad)   AS unidades_vendidas,
    SUM(subtotal)   AS total_recaudado
FROM vista_detalle_pedidos
GROUP BY producto, categoria
ORDER BY unidades_vendidas DESC;