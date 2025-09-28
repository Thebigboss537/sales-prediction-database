USE [StoreSample]
GO

/****** Object:  StoredProcedure [dbo].[sp_AddNewOrder]    Script Date: 28/09/2025 4:30:41 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_AddNewOrder]
    -- Parámetros para la orden
    @Empid INT,
    @Shipperid INT,
    @Shipname NVARCHAR(40),
    @Shipaddress NVARCHAR(60),
    @Shipcity NVARCHAR(15),
    @Orderdate DATETIME,
    @Requireddate DATETIME,
    @Shippeddate DATETIME = NULL,
    @Freight MONEY,
    @Shipcountry NVARCHAR(15),
    @Custid INT, 
    
    -- Parámetros para el detalle
    @Productid INT,
    @Unitprice MONEY,
    @Qty SMALLINT,
    @Discount REAL
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewOrderId INT;
    
    BEGIN TRANSACTION
    
    BEGIN TRY
        -- Insertar la orden
        INSERT INTO Sales.Orders (
            custid, empid, orderdate, requireddate, shippeddate, 
            shipperid, freight, shipname, shipaddress, shipcity, shipcountry
        )
        VALUES (
            @Custid, @Empid, @Orderdate, @Requireddate, @Shippeddate,
            @Shipperid, @Freight, @Shipname, @Shipaddress, @Shipcity, @Shipcountry
        );
        
        -- Obtener el ID de la orden recién creada
        SET @NewOrderId = SCOPE_IDENTITY();
        
        -- Insertar el detalle de la orden
        INSERT INTO Sales.OrderDetails (
            orderid, productid, unitprice, qty, discount
        )
        VALUES (
            @NewOrderId, @Productid, @Unitprice, @Qty, @Discount
        );
        
        COMMIT TRANSACTION;
        
        -- Retornar el ID de la nueva orden
        SELECT @NewOrderId as NewOrderId;
        
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        
        -- Re-lanzar el error
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        
        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO

