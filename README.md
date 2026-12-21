# 📊 Admin Data Analytics Toolkit

Repositorio de recursos prácticos, consultas SQL y plantillas de Excel/Google Sheets orientadas a la **gestión administrativa, conciliaciones y análisis de datos**.

El objetivo de este proyecto es acercar herramientas analíticas claras y listas para usar a estudiantes de Ciencias Económicas, analistas administrativos y pequeños equipos que necesitan ordenar sus números sin depender de software pago complejo.

---

## 📂 Estructura del repositorio

| Carpeta | Contenido | Herramienta principal |
| :--- | :--- | :--- |
| **`01-sql-gestion-comercial/`** | Modelo de base de datos ficticia y consultas resueltas para seguimiento de facturación, saldos pendientes y antigüedad de deuda. | MySQL / SQL |
| **`02-excel-control-administrativo/`** | Plantillas con fórmulas automatizadas y tablas dinámicas para arqueo/conciliación de caja multimétodo y control de cobranzas. | Excel / Google Sheets |
| **`03-recursos-powerbi/`** | Documentación de indicadores clave (KPIs) financieros y operativos listos para llevar a tableros visuales. | Power BI |

---

## 🛠️ Qué vas a encontrar acá

### 1. Análisis de Cuentas por Cobrar en SQL (`01-sql-gestion-comercial/`)
* **Creación de tablas e inserción de datos de prueba** (`schema_ejemplo.sql`).
* **Consultas de negocio** (`consultas_cuentas_por_cobrar.sql`), incluyendo:
  * Total facturado vs. cobrado por mes.
  * Ranking de clientes con mayor saldo pendiente.
  * Clasificación de facturas vencidas por tramo de días (0–30, 31–60, +60 días).

### 2. Control de Caja y Seguimiento (`02-excel-control-administrativo/`)
* **Conciliación multimétodo:** registro diario diferenciando efectivo, transferencias bancarias y billeteras digitales, con cálculo automático de diferencias.
* **Control de facturación:** estado de cuenta por cliente (emitida, pagada, pendiente) con resúmenes en tablas dinámicas.

### 3. Definición de KPIs (`03-recursos-powerbi/`)
* Fórmulas y explicación práctica de métricas como **DSO** (*Days Sales Outstanding* / días promedio de cobro), **tasa de cobrabilidad** y **variación mensual de ingresos**.

---

## 🚀 Cómo usar este repositorio

1. Cloná o descargá el repositorio en tu computadora.
2. Para probar los archivos de **SQL**, importá primero `schema_ejemplo.sql` en tu entorno (MySQL Workbench, DBeaver, etc.) y luego ejecutá `consultas_cuentas_por_cobrar.sql`.
3. Para usar las plantillas de **Excel**, abrí los archivos `.xlsx`, revisá los datos de ejemplo y reemplazalos por tus propios registros.

---

## 👤 Sobre el autor

**Norberto Natanael Maldonado**  
Estudiante de Licenciatura en Administración de Empresas (UNLZ) con formación en Análisis de Datos (Cisco Data Analytics Essentials, SQL, Excel y Power BI).  

*Todos los datos incluidos en las plantillas y scripts de este repositorio son completamente ficticios y creados únicamente con fines educativos y de demostración.*
