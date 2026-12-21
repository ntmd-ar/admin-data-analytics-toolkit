-- =====================================================================
-- Proyecto: Admin Data Analytics Toolkit
-- Archivo: schema_ejemplo.sql
-- Motor: MySQL 8.0+
-- Descripción: Esquema básico de cuentas por cobrar con datos ficticios.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS gestion_comercial_demo;
USE gestion_comercial_demo;

-- 1. Tabla de clientes
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    razon_social VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) DEFAULT 'General',
    plazo_pago_dias INT NOT NULL DEFAULT 30,
    ciudad VARCHAR(60)
);

-- 2. Tabla de facturas emitidas
CREATE TABLE facturas (
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    nro_comprobante VARCHAR(20) NOT NULL UNIQUE,
    id_cliente INT NOT NULL,
    fecha_emision DATE NOT NULL,
    fecha_vencimiento DATE NOT NULL,
    monto_total DECIMAL(12, 2) NOT NULL,
    estado ENUM('Pendiente', 'Parcial', 'Pagada') DEFAULT 'Pendiente',
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- 3. Tabla de pagos / cobros recibidos
CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_factura INT NOT NULL,
    fecha_pago DATE NOT NULL,
    monto_pagado DECIMAL(12, 2) NOT NULL,
    medio_pago ENUM('Efectivo', 'Transferencia', 'Cheque', 'Billetera Virtual') NOT NULL,
    FOREIGN KEY (id_factura) REFERENCES facturas(id_factura)
);

-- =====================================================================
-- Carga de datos ficticios (Ejemplo educativo)
-- =====================================================================

INSERT INTO clientes (razon_social, categoria, plazo_pago_dias, ciudad) VALUES
('Logística Sur SRL', 'Corporativo', 30, 'CABA'),
('Distribuidora Norte SA', 'Mayorista', 15, 'Lomas de Zamora'),
('Transportes del Oeste SRL', 'Corporativo', 45, 'La Matanza'),
('Servicios Integrales Beta', 'PyME', 30, 'Lanús'),
('Comercializadora Delta SA', 'Mayorista', 30, 'Avellaneda');

INSERT INTO facturas (nro_comprobante, id_cliente, fecha_emision, fecha_vencimiento, monto_total, estado) VALUES
('A-0001-00001001', 1, '2026-10-01', '2026-10-31', 450000.00, 'Pagada'),
('A-0001-00001002', 2, '2026-10-10', '2026-10-25', 280000.00, 'Pendiente'),
('A-0001-00001003', 3, '2026-10-15', '2026-11-29', 620000.00, 'Parcial'),
('A-0001-00001004', 4, '2026-11-05', '2026-12-05', 195000.00, 'Pagada'),
('A-0001-00001005', 1, '2026-11-12', '2026-12-12', 510000.00, 'Pendiente'),
('A-0001-00001006', 5, '2026-11-20', '2026-12-20', 340000.00, 'Pendiente'),
('A-0001-00001007', 2, '2026-12-01', '2026-12-16', 150000.00, 'Pendiente'),
('A-0001-00001008', 3, '2026-12-05', '2027-01-19', 410000.00, 'Pendiente');

INSERT INTO pagos (id_factura, fecha_pago, monto_pagado, medio_pago) VALUES
(1, '2026-10-28', 450000.00, 'Transferencia'),
(3, '2026-11-20', 300000.00, 'Transferencia'),
(4, '2026-12-02', 195000.00, 'Billetera Virtual');
