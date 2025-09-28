# 🗄️ Sales Prediction Database

Base de datos SQL Server para el sistema de predicción de fechas de ventas. Incluye el esquema base StoreSample (proporcionado) más vistas y procedimientos almacenados personalizados para la API.

## 📋 Prerrequisitos

- SQL Server 2019+ o SQL Server Express
- SSMS, Azure Data Studio o VS Code con extensión ms-mssql.mssql

## 📁 Estructura del Proyecto

```
sales-prediction-database/
├── README.md
├── 01_Original/
│   └── DBSetup.sql                   # Script base proporcionado
├── 02_CustomViews/
│   ├── CustomerPrediction.sql        # Vista de predicciones de ventas
│   ├── GetEmployees.sql             # Vista simplificada de empleados
│   ├── GetProducts.sql              # Vista simplificada de productos
│   └── GetShippers.sql              # Vista simplificada de transportistas
├── 03_StoredProcedures/
│   ├── AddNewOrder.sql              # SP para crear órdenes
│   └── GetClientOrders.sql          # SP para órdenes por cliente
└── 04_Scripts/
    └── setup-complete.sql           # Script que ejecuta todo
```

## 🚀 Instalación

### Opción 1: Setup Automático (Recomendado)
```sql
-- Ejecutar desde SSMS o Azure Data Studio
:r setup-complete.sql
```

### Opción 2: Setup Manual
```sql
-- 1. Base de datos
:r 01_Original/DBSetup.sql

-- 2. Vistas personalizadas
:r 02_CustomViews/CustomerPrediction.sql
:r 02_CustomViews/GetEmployees.sql
:r 02_CustomViews/GetShippers.sql
:r 02_CustomViews/GetProducts.sql

-- 3. Procedimientos almacenados
:r 03_StoredProcedures/AddNewOrder.sql
:r 03_StoredProcedures/GetClientOrders.sql
```

## 🔧 Componentes Principales

### Vista: CustomerPrediction
Calcula predicciones de próximas compras por cliente basado en promedio histórico de días entre órdenes.

```sql
SELECT * FROM [Sales].[CustomerPrediction] ORDER BY NextPredictedOrder;
```

### Stored Procedure: sp_GetClientOrders
Obtiene órdenes de un cliente optimizado para la API (retorna DTOs directamente).

```sql
EXEC [dbo].[sp_GetClientOrders] @CustomerId = 1;
```

### Stored Procedure: sp_AddNewOrder
Crea nuevas órdenes con validaciones de negocio.

### Vistas de Lookups
- **GetEmployees**: Lista simplificada de empleados (empid, fullname)
- **GetShippers**: Lista de transportistas (shipperid, companyname)  
- **GetProducts**: Lista de productos (productid, productname)

## 📊 Esquema Base

**Tablas principales del StoreSample:**
- Sales.Customers, Sales.Orders, Sales.OrderDetails
- HR.Employees
- Production.Products, Production.Categories, Production.Suppliers
- Sales.Shippers

## 🔍 Validar Instalación

```sql
-- Verificar vistas
SELECT name FROM sys.views 
WHERE name IN ('CustomerPrediction', 'GetEmployees', 'GetShippers', 'GetProducts');

-- Verificar procedimientos
SELECT name FROM sys.procedures 
WHERE name IN ('sp_GetClientOrders', 'sp_AddNewOrder');

-- Probar predicciones
SELECT TOP 5 * FROM [Sales].[CustomerPrediction];
```

## 🔗 Conexión para la API

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost\\SQLEXPRESS;Database=StoreSample;Trusted_Connection=true;TrustServerCertificate=true;"
  }
}
```

---

*Base de datos lista para Sales Date Prediction API*