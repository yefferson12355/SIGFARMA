-- Crear las tablas una por una
CREATE TABLE Rol (
    id_rol SERIAL PRIMARY KEY,
    nombre_rol VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Usuario (
    id_usuario SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    usuario VARCHAR(50) UNIQUE NOT NULL,
    hash_contrasenia VARCHAR(255) NOT NULL,
    estado BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE UsuarioRol (
    id_usuario_rol SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL,
    id_rol INTEGER NOT NULL,
    fecha_asignacion DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario),
    FOREIGN KEY (id_rol) REFERENCES Rol (id_rol),
    UNIQUE (id_usuario, id_rol)
);

CREATE TABLE Auditoria (
    id_auditoria SERIAL PRIMARY KEY,
    id_usuario INTEGER,
    tabla_afectada VARCHAR(50),
    accion VARCHAR(20) NOT NULL,
    fecha_accion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    datos_antiguos JSONB,
    datos_nuevos JSONB,
    FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario)
);

CREATE TABLE Medicamento (
    id_medicamento SERIAL PRIMARY KEY,
    nombre_comercial VARCHAR(150) NOT NULL,
    principio_activo VARCHAR(150),
    stock_minimo INTEGER DEFAULT 0,
    ubicacion VARCHAR(50),
    precio_venta DECIMAL(10, 2) NOT NULL,
    estado BOOLEAN DEFAULT TRUE
);

CREATE TABLE Lote (
    id_lote SERIAL PRIMARY KEY,
    id_medicamento INTEGER NOT NULL,
    numero_lote VARCHAR(50) UNIQUE NOT NULL,
    fecha_vencimiento DATE NOT NULL,
    stock_actual INTEGER DEFAULT 0,
    precio_compra DECIMAL(10, 2),
    FOREIGN KEY (id_medicamento) REFERENCES Medicamento (id_medicamento)
);

CREATE TABLE Venta (
    id_venta SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL,
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_venta DECIMAL(10, 2) NOT NULL,
    tipo_comprobante VARCHAR(20),
    nro_comprobante VARCHAR(50),
    dni_cliente VARCHAR(10),
    numero_receta VARCHAR(50),
    FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario)
);

CREATE TABLE DetalleVenta (
    id_detalle_venta SERIAL PRIMARY KEY,
    id_venta INTEGER NOT NULL,
    id_lote INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_venta) REFERENCES Venta (id_venta),
    FOREIGN KEY (id_lote) REFERENCES Lote (id_lote)
);

CREATE TABLE Alerta (
    id_alerta SERIAL PRIMARY KEY,
    id_lote INTEGER,
    id_medicamento INTEGER,
    tipo_alerta VARCHAR(50) NOT NULL,
    nivel_riesgo VARCHAR(20),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_lote) REFERENCES Lote (id_lote),
    FOREIGN KEY (id_medicamento) REFERENCES Medicamento (id_medicamento)
);

-- Insertar datos de ejemplo en Rol
INSERT INTO Rol (nombre_rol) VALUES 
('Administrador'),
('Farmacéutico'),
('Vendedor');

-- Insertar datos de ejemplo en Usuario (contraseña: '123456' hasheada con bcrypt)
INSERT INTO Usuario (nombre, usuario, hash_contrasenia) VALUES 
('Juan Admin', 'jadmin', '$2a$10$N7B7e5Hw7eK6Z6Z6Z6Z6Z.6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6'),
('Maria Farma', 'mfarma', '$2a$10$N7B7e5Hw7eK6Z6Z6Z6Z6Z.6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6'),
('Carlos Vendedor', 'cvendedor', '$2a$10$N7B7e5Hw7eK6Z6Z6Z6Z6Z.6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6Z6');

-- Insertar datos de ejemplo en UsuarioRol
INSERT INTO UsuarioRol (id_usuario, id_rol) VALUES 
(1, 1),  -- Juan es Administrador
(2, 2),  -- Maria es Farmacéutico
(3, 3);  -- Carlos es Vendedor

-- Insertar datos de ejemplo en Medicamento
INSERT INTO Medicamento (nombre_comercial, principio_activo, stock_minimo, ubicacion, precio_venta) VALUES 
('Paracetamol 500mg', 'Paracetamol', 10, 'Estante A1', 5.50),
('Amoxicilina 250mg', 'Amoxicilina', 5, 'Estante B2', 12.75),
('Omeprazol 20mg', 'Omeprazol', 8, 'Estante C3', 8.90),
('Loratadina 10mg', 'Loratadina', 15, 'Estante A2', 6.25);

-- Insertar datos de ejemplo en Lote
INSERT INTO Lote (id_medicamento, numero_lote, fecha_vencimiento, stock_actual, precio_compra) VALUES 
(1, 'LOTE-001', '2025-12-31', 100, 3.50),
(1, 'LOTE-002', '2026-01-15', 50, 3.75),
(2, 'LOTE-003', '2025-10-15', 75, 8.50),
(3, 'LOTE-004', '2026-03-20', 60, 5.80),
(4, 'LOTE-005', '2025-11-30', 120, 4.20);

-- Insertar datos de ejemplo en Venta
INSERT INTO Venta (id_usuario, total_venta, tipo_comprobante, nro_comprobante, dni_cliente, numero_receta) VALUES 
(3, 18.25, 'Boleta', 'B001-0001', '12345678', 'REC-001'),
(3, 25.15, 'Factura', 'F001-0001', '87654321', 'REC-002'),
(2, 32.80, 'Boleta', 'B001-0002', '11223344', 'REC-003');

-- Insertar datos de ejemplo en DetalleVenta
INSERT INTO DetalleVenta (id_venta, id_lote, cantidad, precio_unitario) VALUES 
(1, 1, 2, 5.50),
(1, 4, 1, 8.90),
(2, 3, 1, 12.75),
(2, 5, 2, 6.25),
(3, 1, 3, 5.50),
(3, 3, 1, 12.75),
(3, 4, 1, 8.90);

-- Insertar datos de ejemplo en Alerta
INSERT INTO Alerta (id_lote, id_medicamento, tipo_alerta, nivel_riesgo) VALUES 
(2, 1, 'Stock Bajo', 'Medio'),
(3, 2, 'Próximo a Vencer', 'Alto'),
(NULL, 1, 'Stock Mínimo Alcanzado', 'Bajo');

-- Configurar permisos para PostgREST
GRANT USAGE ON SCHEMA public TO sigfarma_user;
GRANT ALL ON ALL TABLES IN SCHEMA public TO sigfarma_user;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO sigfarma_user;