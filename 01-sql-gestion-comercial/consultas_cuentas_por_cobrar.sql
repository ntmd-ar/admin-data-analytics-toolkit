-- =====================================================================
-- Proyecto: Admin Data Analytics Toolkit
-- Archivo: consultas_cuentas_por_cobrar.sql
-- Descripción: Consultas clave para control de facturación y cobranzas.
-- =====================================================================

USE gestion_comercial_demo;

-- 1. Estado general de facturas y saldo pendiente real por comprobante
SELECT 
    f.nro_comprobante,
    c.razon_social,
    f.fecha_emision,
    f.fecha_vencimiento,
    f.monto_total,
    COALESCE(SUM(p.monto_pagado), 0) AS total_cobrado,
    (f.monto_total - COALESCE(SUM(p.monto_pagado), 0)) AS saldo_pendiente,
    f.estado
FROM facturas f
INNER JOIN clientes c ON f.id_cliente = c.id_cliente
LEFT JOIN pagos p ON f.id_factura = p.id_factura
GROUP BY f.id_factura, f.nro_comprobante, c.razon_social, f.fecha_emision, f.fecha_vencimiento, f.monto_total, f.estado
ORDER BY f.fecha_vencimiento ASC;

-- 2. Ranking de clientes con mayor deuda pendiente
SELECT 
    c.razon_social,
    COUNT(DISTINCT f.id_factura) AS facturas_adeudadas,
    SUM(f.monto_total) - COALESCE(SUM(p.monto_pagado), 0) AS deuda_total
FROM clientes c
INNER JOIN facturas f ON c.id_cliente = f.id_cliente
LEFT JOIN pagos p ON f.id_factura = p.id_factura
WHERE f.estado IN ('Pendiente', 'Parcial')
GROUP BY c.id_cliente, c.razon_social
HAVING deuda_total > 0
ORDER BY deuda_total DESC;

-- 3. Antigüedad de deuda (Aging Report) para facturas vencidas al día de hoy
SELECT 
    f.nro_comprobante,
    c.razon_social,
    f.fecha_vencimiento,
    DATEDIFF(CURDATE(), f.fecha_vencimiento) AS dias_mora,
    (f.monto_total - COALESCE(SUM(p.monto_pagado), 0)) AS saldo_vencido,
    CASE 
        WHEN DATEDIFF(CURDATE(), f.fecha_vencimiento) <= 30 THEN '0 a 30 días'
        WHEN DATEDIFF(CURDATE(), f.fecha_vencimiento) BETWEEN 31 AND 60 THEN '31 a 60 días'
        ELSE 'Más de 60 días'
    END AS tramo_mora
FROM facturas f
INNER JOIN clientes c ON f.id_cliente = c.id_cliente
LEFT JOIN pagos p ON f.id_factura = p.id_factura
WHERE f.estado IN ('Pendiente', 'Parcial')
  AND f.fecha_vencimiento < CURDATE()
GROUP BY f.id_factura, f.nro_comprobante, c.razon_social, f.fecha_vencimiento, f.monto_total
ORDER BY dias_mora DESC;

-- 4. Total facturado vs. total cobrado por mes
SELECT 
    DATE_FORMAT(f.fecha_emision, '%Y-%m') AS mes,
    COUNT(DISTINCT f.id_factura) AS cantidad_facturas,
    SUM(f.monto_total) AS total_facturado,
    COALESCE(SUM(p.monto_pagado), 0) AS total_cobrado
FROM facturas f
LEFT JOIN pagos p ON f.id_factura = p.id_factura
GROUP BY DATE_FORMAT(f.fecha_emision, '%Y-%m')
ORDER BY mes ASC;

-- 5. Distribución de cobranzas por medio de pago
SELECT 
    medio_pago,
    COUNT(id_pago) AS cantidad_operaciones,
    SUM(monto_pagado) AS total_ingresado
FROM pagos
GROUP BY medio_pago
ORDER BY total_ingresado DESC;
