# 📈 KPIs Administrativos y de Cobranzas (Guía para Power BI)

Documentación de indicadores clave recomendados para tableros de control de facturación, cuentas por cobrar y flujo de caja operativo.

---

## 1. DSO (Days Sales Outstanding / Días Promedio de Cobro)
Mide cuántos días tarda en promedio la empresa en cobrar una factura desde su emisión.

* **Fórmula:**
  > `DSO = (Cuentas por Cobrar Totales / Ventas a Crédito del Período) × Días del Período`
* **Interpretación:** Cuanto menor sea el DSO, más rápido se convierte la facturación en liquidez real. Conviene compararlo siempre contra el plazo promedio pactado con los clientes (ej. 30 días).

---

## 2. Tasa de Cobrabilidad (%)
Indica qué porcentaje de lo facturado en un período determinado ya fue efectivamente cobrado.

* **Fórmula:**
  > `Tasa de Cobrabilidad = (Total Cobrado del Período / Total Facturado del Período) × 100`
* **Uso en tablero:** Ideal para un gráfico de columnas agrupadas (Facturado vs. Cobrado) junto con una tarjeta KPI mensual.

---

## 3. Antigüedad de Deuda (Aging Report)
Clasifica el saldo pendiente vencido según los días transcurridos desde la fecha de vencimiento.

| Tramo | Estado | Acción sugerida |
| :--- | :--- | :--- |
| **Por vencer** | Normal | Seguimiento preventivo días antes del vencimiento. |
| **0 a 30 días** | Mora temprana | Recordatorio cordial por WhatsApp o correo electrónico. |
| **31 a 60 días** | Mora media | Llamado telefónico directo y revisión de estado de cuenta. |
| **+60 días** | Mora crítica | Renegociación de pago, bloqueo temporal o derivación. |

---

## 4. Índice de Morosidad (%)
Mide qué proporción de la cartera total pendiente ya se encuentra vencida.

* **Fórmula:**
  > `Índice de Morosidad = (Saldo Total Vencido / Saldo Total por Cobrar) × 100`
* **Objetivo:** Mantenerlo lo más bajo posible y monitorear su tendencia mes a mes para detectar clientes o rubros que empiezan a retrasarse.

---

## 5. Flujo Neto de Caja del Período
Resume la diferencia entre los ingresos efectivamente cobrados y los egresos efectivamente pagados (criterio de lo percibido).

* **Fórmula:**
  > `Flujo Neto = Total Ingresos Cobrados - Total Egresos Pagados`
* **Uso en Power BI:** Visualizar por semana o por mes y segmentar por medio de pago (`Efectivo`, `Transferencia`, `Billetera Virtual`, `Cheque`) para facilitar las conciliaciones bancarias.

---

## 6. Variación Mensual de Facturación (MoM %)
Muestra el crecimiento o caída porcentual de la facturación respecto al mes anterior.

* **Fórmula:**
  > `MoM % = ((Facturación Mes Actual - Facturación Mes Anterior) / Facturación Mes Anterior) × 100`
* **Nota:** En Power BI conviene calcularla con una tabla calendario y funciones de inteligencia de tiempo (`DATEADD` o `PREVIOUSMONTH`).
