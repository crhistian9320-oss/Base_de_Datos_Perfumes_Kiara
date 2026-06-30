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
