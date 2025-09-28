-- Script completo de configuración de la base de datos
-- Ejecuta todos los componentes en el orden correcto

PRINT 'Iniciando configuración de Sales Date Prediction Database...';

-- 1. Crear base de datos base StoreSample
PRINT 'Creando base de datos StoreSample...';

:r ../01_Original/DBSetup.sql

-- Cambiar a la base de datos recién creada
USE StoreSample;
GO

-- 2. Ejecutar vistas personalizadas
PRINT 'Creando vistas personalizadas...';

:r ../02_CustomViews/CustomerPrediction.sql
:r ../02_CustomViews/GetEmployees.sql
:r ../02_CustomViews/GetShippers.sql  
:r ../02_CustomViews/GetProducts.sql

-- 3. Ejecutar procedimientos almacenados
PRINT 'Creando procedimientos almacenados...';

:r ../03_StoredProcedures/AddNewOrder.sql
:r ../03_StoredProcedures/GetClientOrders.sql

PRINT 'Configuración completada exitosamente!';
PRINT 'Base de datos lista para Sales Date Prediction API.';
GO