-- =====================================================
-- BASE DE DATOS
-- Proyecto: Perfumes Anthony & Kiara
-- Motor: MySQL 9.x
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
