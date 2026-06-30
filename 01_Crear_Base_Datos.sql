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
