CREATE TABLE usuario (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol VARCHAR(20) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE categoria (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE producto (
    id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    categoria_id BIGINT REFERENCES categoria(id),
    precio_venta NUMERIC(12,2) NOT NULL,
    costo_promedio NUMERIC(12,2) NOT NULL DEFAULT 0,
    stock_actual INT NOT NULL DEFAULT 0,
    stock_minimo INT NOT NULL DEFAULT 0
);

CREATE TABLE proveedor (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    contacto VARCHAR(150),
    telefono VARCHAR(30),
    email VARCHAR(150)
);

CREATE TABLE compra (
    id BIGSERIAL PRIMARY KEY,
    proveedor_id BIGINT NOT NULL REFERENCES proveedor(id),
    usuario_id BIGINT NOT NULL REFERENCES usuario(id),
    fecha TIMESTAMP NOT NULL DEFAULT now(),
    total NUMERIC(12,2) NOT NULL DEFAULT 0
);

CREATE TABLE detalle_compra (
    id BIGSERIAL PRIMARY KEY,
    compra_id BIGINT NOT NULL REFERENCES compra(id),
    producto_id BIGINT NOT NULL REFERENCES producto(id),
    cantidad INT NOT NULL,
    costo_unitario NUMERIC(12,2) NOT NULL
);

CREATE TABLE venta (
    id BIGSERIAL PRIMARY KEY,
    usuario_id BIGINT NOT NULL REFERENCES usuario(id),
    fecha TIMESTAMP NOT NULL DEFAULT now(),
    total NUMERIC(12,2) NOT NULL DEFAULT 0
);

CREATE TABLE detalle_venta (
    id BIGSERIAL PRIMARY KEY,
    venta_id BIGINT NOT NULL REFERENCES venta(id),
    producto_id BIGINT NOT NULL REFERENCES producto(id),
    cantidad INT NOT NULL,
    precio_unitario NUMERIC(12,2) NOT NULL
);

CREATE TABLE movimiento_inventario (
    id BIGSERIAL PRIMARY KEY,
    producto_id BIGINT NOT NULL REFERENCES producto(id),
    tipo VARCHAR(10) NOT NULL,
    cantidad INT NOT NULL,
    referencia VARCHAR(100),
    fecha TIMESTAMP NOT NULL DEFAULT now()
);

CREATE INDEX idx_producto_categoria ON producto(categoria_id);
CREATE INDEX idx_movimiento_producto ON movimiento_inventario(producto_id);
CREATE INDEX idx_detalle_compra_compra ON detalle_compra(compra_id);
CREATE INDEX idx_detalle_venta_venta ON detalle_venta(venta_id);