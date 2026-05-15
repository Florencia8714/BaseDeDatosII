CREATE OR REPLACE VIEW vista_detalle_pedidos AS
SELECT
		pedidos.id_pedido,
        pedidos.fecha,
        pedidos.estado,
        clientes.nombre as cliente,
        clientes.ciudad,
        clientes.email,
        productos.nombre as producto,
        categorias.nombre as categoria,
        detalle_pedido.cantidad,
        detalle_pedido.precio_unitario,
        detalle_pedido.cantidad * detalle_pedido.precio_unitario as subtotal
FROM pedidos
INNER JOIN clientes ON clientes.id_cliente = pedidos.id_cliente
INNER JOIN detalle_pedido ON detalle_pedido.id_pedido = pedidos.id_pedido
INNER JOIN productos ON productos.id_producto = detalle_pedido.id_producto
INNER JOIN categorias ON categorias.id_categoria = productos.id_categoria;

SELECT * FROM vista_detalle_pedidos;

