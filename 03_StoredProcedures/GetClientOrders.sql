USE [StoreSample]
GO

/****** Object:  StoredProcedure [dbo].[sp_GetClientOrders]    Script Date: 28/09/2025 4:31:05 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_GetClientOrders]
    @CustomerId INT
AS
BEGIN
    SELECT 
        orderid,
        requireddate,
        shippeddate,
        shipname,
        shipaddress,
        shipcity
    FROM Sales.Orders
    WHERE custid = @CustomerId
    ORDER BY orderdate DESC;
END
GO

