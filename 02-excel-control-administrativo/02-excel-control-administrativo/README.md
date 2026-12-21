# 📑 Control Administrativo en Excel / Google Sheets

En esta carpeta encontrás datos de ejemplo en formato `.csv` listos para importar en Excel o Google Sheets y armar tus propias planillas de control operativo.

---

## 1. Conciliación de Caja Multimétodo (`conciliacion_caja_ejemplo.csv`)

Registra ingresos y egresos diarios diferenciando **Efectivo**, **Transferencia** y **Billetera Virtual**, comparando el saldo registrado en el sistema contra el dinero real.

### Fórmulas recomendadas (suponiendo que los datos empiezan en la fila 2)
* **Diferencia (columna G):**
  > `=F2-E2`
* **Estado automático (columna H):**
  > `=SI(F2-E2=0; "OK"; "Revisar")` *(en inglés: `=IF(F2-E2=0, "OK", "Revisar")`)*
* **Total real por medio de pago:**
  > `=SUMAR.SI(D:D; "Efectivo"; F:F)` *(en inglés: `=SUMIF(D:D, "Efectivo", F:F)`)*

---

## 2. Seguimiento de Facturación (`seguimiento_facturacion_ejemplo.csv`)

Permite controlar el estado de cada comprobante usando los mismos clientes ficticios de la carpeta SQL para mantener coherencia en todo el repositorio.

### Fórmulas recomendadas (suponiendo que los datos empiezan en la fila 2)
* **Saldo pendiente (columna G):**
  > `=E2-F2`
* **Estado automático por fecha de vencimiento (columna H):**
  > `=SI(G2<=0; "Pagada"; SI(F2>0; "Parcial"; SI(D2<HOY(); "Vencida"; "Por vencer")))`
* **Tabla dinámica sugerida:**
  * **Filas:** `Cliente`
  * **Valores:** Suma de `Monto_Total`, Suma de `Total_Cobrado`, Suma de `Saldo_Pendiente`
  * **Filtros / Segmentación:** `Estado`

---

*Todos los datos de los archivos `.csv` son ficticios y fueron creados únicamente con fines educativos.*
