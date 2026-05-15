DROP DATABASE IF EXISTS tienda_online;
CREATE DATABASE tienda_online;
USE tienda_online;


CREATE TABLE categorias (
    id_categoria TINYINT(2) PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    descripcion VARCHAR(250)
);

CREATE TABLE productos (
    id_producto SMALLINT(5) PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock TINYINT(2) DEFAULT 0,
    id_categoria TINYINT(2),
    activo TINYINT(1) DEFAULT 1,
    FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria)
);

CREATE TABLE clientes (
    id_cliente SMALLINT(4) PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(60) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    fecha_registro DATE,
    telefono VARCHAR(20) NULL,      
    ciudad VARCHAR(60) NULL
    );

CREATE TABLE pedidos (
    id_pedido SMALLINT(5) PRIMARY KEY AUTO_INCREMENT,
    id_cliente SMALLINT(4),
    fecha DATE NOT NULL,
    estado ENUM('pendiente', 'enviado', 'entregado'),
    FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente)
);

CREATE TABLE detalle_pedido (
    id_detalle SMALLINT(5) PRIMARY KEY AUTO_INCREMENT,
    id_pedido SMALLINT(5) NOT NULL,
    id_producto SMALLINT(5) NOT NULL,
    cantidad TINYINT(2) NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
);


INSERT INTO categorias (nombre, descripcion) VALUES
('Electronica', 'Dispositivos y accesorios electronicos'),
('Ropa', 'Indumentaria en general'),
('Hogar', 'Articulos para el hogar');

INSERT INTO productos (nombre, precio, stock, id_categoria) VALUES
('Auriculares Bluetooth', 3500.00, 20, 1),
('Smartwatch', 8900.00, 20, 1),
('Remera basica', 950.00, 50, 2),
('Campera impermeable', 4200.00, 15, 2),
('Silla ergonomica', 18500.00, 8, 3),
('Lampara LED', 750.00, 30, 3);

INSERT INTO clientes (nombre, email, fecha_registro) VALUES
('Ana Garcia', 'ana@email.com', '2024-01-15'),
('Luis Perez', 'luis@email.com', '2024-03-20'),
('Maria Torres', 'maria@email.com', '2024-06-10'),
('Juan Lopez', 'juan@email.com', '2024-01-05');

INSERT INTO pedidos (id_cliente, fecha, estado) VALUES
(1, '2025-03-01', 'entregado'),
(1, '2025-04-10', 'enviado'),
(2, '2025-03-15', 'entregado'),
(3, '2025-04-01', 'pendiente'),
(4, '2025-04-08', 'pendiente');

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 3500.00),
(1, 3, 2, 950.00),
(2, 2, 1, 8900.00),
(3, 4, 2, 4200.00),
(3, 6, 2, 750.00),
(4, 5, 1, 18500.00),
(5, 1, 2, 3500.00),
(5, 3, 3, 950.00);

-- =========================================
-- EJERCICIO 1
-- =========================================

UPDATE clientes
SET telefono = '+54 341 4000001'
WHERE nombre = 'Ana Garcia';

-- =========================================
-- EJERCICIO 2
-- =========================================

SELECT
    p.id_pedido,
    c.nombre     AS cliente,
    c.ciudad,
    p.fecha,
    p.estado,
    SUM(dp.cantidad * dp.precio_unitario) AS total
FROM pedidos p
JOIN clientes c         ON p.id_cliente = c.id_cliente
JOIN detalle_pedido dp  ON p.id_pedido  = dp.id_pedido
GROUP BY p.id_pedido, c.nombre, c.ciudad, p.fecha, p.estado
ORDER BY total DESC;

-- =========================================
-- EJERCICIO 3
-- =========================================

-- Opción A: LEFT JOIN
SELECT pr.id_producto, pr.nombre
FROM productos pr
LEFT JOIN detalle_pedido dp ON pr.id_producto = dp.id_producto
WHERE dp.id_producto IS NULL;

-- Opción B: NOT IN
SELECT id_producto, nombre
FROM productos
WHERE id_producto NOT IN (
    SELECT id_producto FROM detalle_pedido
);

-- =========================================
-- EJERCICIO 4
-- =========================================

CREATE OR REPLACE VIEW resumen_clientes AS  
SELECT
    c.nombre,
    c.ciudad,
    COUNT(DISTINCT p.id_pedido)                           AS cantidad_pedidos,
    COALESCE(SUM(dp.cantidad * dp.precio_unitario), 0)   AS monto_total 
FROM clientes c
LEFT JOIN pedidos p          ON c.id_cliente = p.id_cliente
LEFT JOIN detalle_pedido dp  ON p.id_pedido  = dp.id_pedido
GROUP BY c.id_cliente, c.nombre, c.ciudad;  

SELECT * FROM resumen_clientes ORDER BY monto_total DESC;


