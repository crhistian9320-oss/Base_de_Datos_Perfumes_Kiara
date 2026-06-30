CREATE DATABASE PerfumesAnthonyKiara;

USE PerfumesAnthonyKiara;

-- =====================================================
-- BASE DE DATOS
-- Proyecto: Perfumes Anthony & Kiara
-- Motor: MySQL 9.x
-- 
-- =====================================================
-- SCRIPT DDL (CREATE TABLE)
-- =====================================================
-- TABLA CLIENTE
-- =====================================================

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni CHAR(8) UNIQUE,
    telefono VARCHAR(15) NOT NULL UNIQUE,
    correo VARCHAR(150) UNIQUE,
    fecha_registro DATE NOT NULL DEFAULT (CURRENT_DATE)
);

-- =====================================================
-- TABLA DIRECCION
-- =====================================================

CREATE TABLE direccion (
    id_direccion INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    distrito VARCHAR(100) NOT NULL,
    provincia VARCHAR(100) NOT NULL,
    departamento VARCHAR(100) NOT NULL,
    referencia VARCHAR(255),

    CONSTRAINT fk_direccion_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- =====================================================
-- TABLA CATEGORIA
-- =====================================================

CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(80) NOT NULL UNIQUE
);

-- =====================================================
-- TABLA MARCA
-- =====================================================

CREATE TABLE marca (
    id_marca INT AUTO_INCREMENT PRIMARY KEY,
    nombre_marca VARCHAR(80) NOT NULL UNIQUE
);

-- =====================================================
-- TABLA PROVEEDOR
-- =====================================================

CREATE TABLE proveedor (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre_proveedor VARCHAR(150) NOT NULL,
    telefono VARCHAR(15),
    correo VARCHAR(150)
);

-- =====================================================
-- TABLA RED SOCIAL
-- =====================================================

CREATE TABLE red_social (
    id_red_social INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL UNIQUE
);

-- =====================================================
-- TABLA METODO PAGO
-- =====================================================

CREATE TABLE metodo_pago (
    id_metodo_pago INT AUTO_INCREMENT PRIMARY KEY,
    nombre_metodo VARCHAR(60) NOT NULL UNIQUE
);

-- =====================================================
-- TABLA EMPRESA ENVIO
-- =====================================================

CREATE TABLE empresa_envio (
    id_empresa_envio INT AUTO_INCREMENT PRIMARY KEY,
    nombre_empresa VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15)
);

-- =====================================================
-- TABLA PRODUCTO
-- =====================================================

CREATE TABLE producto (

    id_producto INT AUTO_INCREMENT PRIMARY KEY,

    id_categoria INT NOT NULL,

    id_marca INT NOT NULL,

    id_proveedor INT,

    nombre_producto VARCHAR(150) NOT NULL,

    precio DECIMAL(10,2) NOT NULL,

    descripcion TEXT,

    CONSTRAINT chk_precio
        CHECK(precio>0),

    CONSTRAINT fk_producto_categoria
        FOREIGN KEY(id_categoria)
        REFERENCES categoria(id_categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_producto_marca
        FOREIGN KEY(id_marca)
        REFERENCES marca(id_marca)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_producto_proveedor
        FOREIGN KEY(id_proveedor)
        REFERENCES proveedor(id_proveedor)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- =====================================================
-- TABLA INVENTARIO
-- =====================================================

CREATE TABLE inventario (

    id_inventario INT AUTO_INCREMENT PRIMARY KEY,

    id_producto INT NOT NULL UNIQUE,

    stock_actual INT NOT NULL DEFAULT 0,

    stock_minimo INT NOT NULL DEFAULT 3,

    fecha_actualizacion DATE NOT NULL DEFAULT (CURRENT_DATE),

    CONSTRAINT chk_stock_actual
        CHECK(stock_actual>=0),

    CONSTRAINT chk_stock_minimo
        CHECK(stock_minimo>=0),

    CONSTRAINT fk_inventario_producto
        FOREIGN KEY(id_producto)
        REFERENCES producto(id_producto)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- =====================================================
-- TABLA PEDIDO
-- =====================================================

CREATE TABLE pedido (

    id_pedido INT AUTO_INCREMENT PRIMARY KEY,

    id_cliente INT NOT NULL,

    id_red_social INT,

    fecha_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    estado_pedido VARCHAR(30) NOT NULL,

    total DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_total
        CHECK(total>=0),

    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY(id_cliente)
        REFERENCES cliente(id_cliente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_pedido_redsocial
        FOREIGN KEY(id_red_social)
        REFERENCES red_social(id_red_social)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- =====================================================
-- TABLA DETALLE PEDIDO
-- =====================================================

CREATE TABLE detalle_pedido (

    id_detalle_pedido INT AUTO_INCREMENT PRIMARY KEY,

    id_pedido INT NOT NULL,

    id_producto INT NOT NULL,

    cantidad INT NOT NULL,

    precio_unitario DECIMAL(10,2) NOT NULL,

    subtotal DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_cantidad
        CHECK(cantidad>0),

    CONSTRAINT chk_precio_unitario
        CHECK(precio_unitario>0),

    CONSTRAINT chk_subtotal
        CHECK(subtotal>0),

    CONSTRAINT fk_detalle_pedido
        FOREIGN KEY(id_pedido)
        REFERENCES pedido(id_pedido)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_detalle_producto
        FOREIGN KEY(id_producto)
        REFERENCES producto(id_producto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =====================================================
-- TABLA PAGO
-- =====================================================

CREATE TABLE pago (

    id_pago INT AUTO_INCREMENT PRIMARY KEY,

    id_pedido INT NOT NULL UNIQUE,

    id_metodo_pago INT NOT NULL,

    fecha_pago DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    monto DECIMAL(10,2) NOT NULL,

    estado_pago VARCHAR(20) NOT NULL,

    CONSTRAINT chk_monto
        CHECK(monto>0),

    CONSTRAINT fk_pago_pedido
        FOREIGN KEY(id_pedido)
        REFERENCES pedido(id_pedido)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_pago_metodo
        FOREIGN KEY(id_metodo_pago)
        REFERENCES metodo_pago(id_metodo_pago)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =====================================================
-- TABLA ENVIO
-- =====================================================

CREATE TABLE envio (

    id_envio INT AUTO_INCREMENT PRIMARY KEY,

    id_pedido INT NOT NULL UNIQUE,

    id_empresa_envio INT,

    fecha_envio DATE,

    estado_envio VARCHAR(30) NOT NULL,

    costo_envio DECIMAL(10,2) NOT NULL DEFAULT 0,

    codigo_seguimiento VARCHAR(60),

    CONSTRAINT chk_costo_envio
        CHECK(costo_envio>=0),

    CONSTRAINT fk_envio_pedido
        FOREIGN KEY(id_pedido)
        REFERENCES pedido(id_pedido)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_envio_empresa
        FOREIGN KEY(id_empresa_envio)
        REFERENCES empresa_envio(id_empresa_envio)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- =====================================================
-- SCRIPT DML (INSERT)
-- =====================================================


-- Insertamos los datos en tabla cliente
INSERT INTO cliente (nombres, apellidos, dni, telefono, correo, fecha_registro) VALUES
('Marcos','Rojas','73451268','952364122','marcos@gmail.com','2026-06-01'),
('Andrea','Soto','74125896','988596288','andrea@gmail.com','2026-06-02'),
('Luis','Paredes','76521458','945874123','luis@gmail.com','2026-06-03'),
('Camila','Torres','78541236','986325147','camila@gmail.com','2026-06-04'),
('José','Vargas','74589632','923654789','jose@gmail.com','2026-06-05');

-- Insertamos datos en la tabla DIRECCIONES
INSERT INTO direccion
(id_cliente,direccion,distrito,provincia,departamento,referencia)
VALUES
(1,'Av. Primavera 245','San Juan de Lurigancho','Lima','Lima','Frente al colegio'),
(2,'Jr. Los Pinos 120','Los Olivos','Lima','Lima','Casa azul'),
(3,'Av. Perú 520','Callao','Callao','Callao','Al costado del mercado'),
(4,'Mz B Lt 10','Comas','Lima','Lima','Portón negro'),
(5,'Av. Universitaria 1500','San Martín de Porres','Lima','Lima','Segundo piso');

-- Insertamos datos en la tabla CATEGORÍAS
INSERT INTO categoria(nombre_categoria)
VALUES
('Perfume Árabe'),
('Perfume Diseñador'),
('Perfume Unisex'),
('Perfume Mujer'),
('Perfume Hombre');

-- Insertamos datos en la tabla MARCAS
INSERT INTO marca(nombre_marca)
VALUES
('Lattafa'),
('Afnan'),
('Maison Alhambra'),
('Armaf'),
('Rasasi');

-- Insertamos datos en la tabla PROVEEDORES
INSERT INTO proveedor(nombre_proveedor,telefono,correo)
VALUES
('Dubai Import SAC','945123456','ventas@dubaiimport.com'),
('Perfume Store Perú','978456123','contacto@psperu.com'),
('Luxury Fragrances','954321789','ventas@luxury.com');

-- Insertamos datos en la tabla REDES SOCIALES
INSERT INTO red_social(nombre)
VALUES
('WhatsApp'),
('TikTok'),
('Facebook'),
('Instagram');

-- Insertamos datos en la tabla MÉTODOS DE PAGO
INSERT INTO metodo_pago(nombre_metodo)
VALUES
('Yape'),
('Plin'),
('Transferencia'),
('Efectivo');

-- Insertamos datos en la tabla EMPRESAS DE ENVÍO
INSERT INTO empresa_envio(nombre_empresa,telefono)
VALUES
('Olva Courier','014567890'),
('Shalom','016547890'),
('Motorizado Propio','999999999');

-- Insertamos datos en la tabla PRODUCTOS
INSERT INTO producto
(id_categoria,id_marca,id_proveedor,nombre_producto,precio,descripcion)
VALUES
(1,1,1,'Khamrah Qahwa',130,'Perfume árabe de larga duración'),
(5,1,1,'Asad',140,'Fragancia masculina'),
(4,1,2,'Yara',130,'Perfume femenino'),
(5,2,2,'9 PM',180,'Perfume elegante'),
(3,3,3,'Jean Lowe Immortal',165,'Perfume unisex'),
(5,4,2,'Club de Nuit Intense',210,'Inspiración Aventus'),
(4,5,3,'Hawas for Her',195,'Fragancia femenina');

-- Insertamos datos en la tabla INVENTARIO
INSERT INTO inventario
(id_producto,stock_actual,stock_minimo,fecha_actualizacion)
VALUES
(1,15,3,'2026-06-20'),
(2,12,3,'2026-06-20'),
(3,18,3,'2026-06-20'),
(4,8,2,'2026-06-20'),
(5,10,2,'2026-06-20'),
(6,6,2,'2026-06-20'),
(7,14,3,'2026-06-20');

-- Insertamos datos en la tabla PEDIDOS
INSERT INTO pedido
(id_cliente,id_red_social,fecha_pedido,estado_pedido,total)
VALUES
(1,1,'2026-06-15 10:30:00','Entregado',270),
(2,2,'2026-06-16 14:20:00','Pendiente',130),
(3,1,'2026-06-17 16:00:00','Entregado',180),
(4,4,'2026-06-18 09:15:00','Confirmado',340),
(5,2,'2026-06-19 13:40:00','Entregado',210);

-- Insertamos datos en la tabla DETALLE PEDIDO
INSERT INTO detalle_pedido
(id_pedido,id_producto,cantidad,precio_unitario,subtotal)
VALUES
(1,1,1,130,130),
(1,2,1,140,140),
(2,3,1,130,130),
(3,4,1,180,180),
(4,5,1,165,165),
(4,6,1,175,175),
(5,6,1,210,210);

-- Insertamos datos en la tabla PAGOS
INSERT INTO pago
(id_pedido,id_metodo_pago,fecha_pago,monto,estado_pago)
VALUES
(1,1,'2026-06-15 10:45:00',270,'Confirmado'),
(2,2,'2026-06-16 14:25:00',130,'Pendiente'),
(3,3,'2026-06-17 16:10:00',180,'Confirmado'),
(4,1,'2026-06-18 09:30:00',340,'Confirmado'),
(5,4,'2026-06-19 13:45:00',210,'Confirmado');

-- Insertamos datos en la tabla ENVÍOS
INSERT INTO envio
(id_pedido,id_empresa_envio,fecha_envio,estado_envio,costo_envio,codigo_seguimiento)
VALUES
(1,1,'2026-06-15','Entregado',15,'OLV001'),
(2,3,NULL,'Pendiente',0,NULL),
(3,2,'2026-06-17','Entregado',18,'SHA001'),
(4,1,'2026-06-18','En camino',15,'OLV002'),
(5,2,'2026-06-19','Entregado',18,'SHA002');

-- =====================================================
-- SCRIPT DQL 
-- =====================================================
-- CONSULTA 1: Mostrar todos los clientes registrados
SELECT *
FROM cliente;

-- CONSULTA 2: Mostrar todos los productos con su precio
SELECT
nombre_producto,
precio
FROM producto;

-- CONSULTA 3: Pedidos realizados por cada cliente (INNER JOIN)
SELECT
c.nombres,
c.apellidos,
p.id_pedido,
p.fecha_pedido,
p.estado_pedido,
p.total
FROM cliente c
INNER JOIN pedido p
ON c.id_cliente = p.id_cliente;

-- CONSULTA 4: Productos con su categoría y marca (INNER JOIN)
SELECT
pr.nombre_producto,
ca.nombre_categoria,
ma.nombre_marca,
pr.precio
FROM producto pr
INNER JOIN categoria ca
ON pr.id_categoria = ca.id_categoria
INNER JOIN marca ma
ON pr.id_marca = ma.id_marca;

-- CONSULTA 5: Pedidos con el nombre de la red social (INNER JOIN)
SELECT
p.id_pedido,
r.nombre AS RedSocial,
p.total,
p.estado_pedido
FROM pedido p
INNER JOIN red_social r
ON p.id_red_social = r.id_red_social;

-- CONSULTA 6: Detalle completo de cada pedido (INNER JOIN)
SELECT
pe.id_pedido,
pr.nombre_producto,
dp.cantidad,
dp.precio_unitario,
dp.subtotal
FROM detalle_pedido dp
INNER JOIN pedido pe
ON dp.id_pedido=pe.id_pedido
INNER JOIN producto pr
ON dp.id_producto=pr.id_producto;

-- CONSULTA 7: Pagos realizados con su método de pago
SELECT
pa.id_pago,
mp.nombre_metodo,
pa.monto,
pa.estado_pago
FROM pago pa
INNER JOIN metodo_pago mp
ON pa.id_metodo_pago=mp.id_metodo_pago;

-- CONSULTA 8: Empresas que realizaron los envíos
SELECT
e.id_envio,
em.nombre_empresa,
e.estado_envio,
e.costo_envio
FROM envio e
INNER JOIN empresa_envio em
ON e.id_empresa_envio=em.id_empresa_envio;

-- CONSULTA 9: Inventario disponible 
SELECT
p.nombre_producto,
i.stock_actual,
i.stock_minimo
FROM inventario i
INNER JOIN producto p
ON i.id_producto=p.id_producto;

-- CONSULTA 10: Cantidad de pedidos por cliente (GROUP BY)
SELECT
c.nombres,
COUNT(p.id_pedido) AS TotalPedidos
FROM cliente c
INNER JOIN pedido p
ON c.id_cliente=p.id_cliente
GROUP BY c.nombres;

-- CONSULTA 11: Total vendido por producto
SELECT
pr.nombre_producto,
SUM(dp.cantidad) AS TotalVendido
FROM detalle_pedido dp
INNER JOIN producto pr
ON dp.id_producto=pr.id_producto
GROUP BY pr.nombre_producto;

-- CONSULTA 12: Total vendido por red social
SELECT
r.nombre,
SUM(p.total) AS TotalVentas
FROM pedido p
INNER JOIN red_social r
ON p.id_red_social=r.id_red_social
GROUP BY r.nombre;

-- CONSULTA 13: Productos con stock menor o igual al mínimo
SELECT
p.nombre_producto,
i.stock_actual,
i.stock_minimo
FROM inventario i
INNER JOIN producto p
ON i.id_producto=p.id_producto
WHERE i.stock_actual<=i.stock_minimo;

-- CONSULTA 14: Producto más caro (SubConsulta)
SELECT
nombre_producto,
precio
FROM producto
WHERE precio = 
(SELECT MAX(precio)
FROM producto);

-- CONSULTA 15: Clientes que realizaron más de un pedido (SubConsulta)
SELECT
nombres,
apellidos
FROM cliente
WHERE id_cliente IN
(SELECT id_cliente
FROM pedido
GROUP BY id_cliente
HAVING COUNT(*)>1);

-- CONSULTA 16: Total de ventas por método de pago
SELECT
m.nombre_metodo,
SUM(p.monto) AS TotalRecaudado
FROM pago p
INNER JOIN metodo_pago m
ON p.id_metodo_pago=m.id_metodo_pago
GROUP BY m.nombre_metodo;

-- CONSULTA 17: Cinco productos con mayor stock
SELECT
pr.nombre_producto,
i.stock_actual
FROM inventario i
INNER JOIN producto pr
ON i.id_producto=pr.id_producto
ORDER BY i.stock_actual DESC
LIMIT 5;

/* Consulta 18: Mostrar todos los clientes y sus pedidos, incluso si un cliente no ha realizado compras. LEFT JOIN */
SELECT
    c.id_cliente,
    c.nombres,
    c.apellidos,
    p.id_pedido,
    p.estado_pedido
FROM cliente c
LEFT JOIN pedido p
ON c.id_cliente = p.id_cliente;

-- Consulta 19: Mostrar todos los pedidos y los datos del cliente asociado. RIGHT JOIN
SELECT
    c.nombres,
    c.apellidos,
    p.id_pedido,
    p.total
FROM cliente c
RIGHT JOIN pedido p
ON c.id_cliente = p.id_cliente;

-- Consulta 20: Mostrar todas las combinaciones posibles entre categorías y métodos de pago. CROSS JOIN
SELECT
    c.nombre_categoria,
    m.nombre_metodo
FROM categoria c
CROSS JOIN metodo_pago m;
