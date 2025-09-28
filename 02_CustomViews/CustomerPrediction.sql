USE [StoreSample]
GO

/****** Object:  View [Sales].[CustomerPrediction]    Script Date: 28/09/2025 4:29:53 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE view [Sales].[CustomerPrediction] as
WITH OrdersWithLag AS (
    -- CTE1: Obtiene cada orden con la fecha de la orden anterior del mismo cliente
    SELECT 
        custid,
        orderdate,
        LAG(orderdate) OVER (PARTITION BY custid ORDER BY orderdate) AS prev_orderdate
    FROM Sales.Orders
    WHERE custid IS NOT NULL
),

DaysBetweenOrders AS (
    -- CTE2: Calcula los días entre órdenes consecutivas
    SELECT 
        custid,
        DATEDIFF(DAY, prev_orderdate, orderdate) AS days_between
    FROM OrdersWithLag
    WHERE prev_orderdate IS NOT NULL
),

CustomerStats AS (
    -- CTE3: Calcula estadísticas por cliente
    SELECT 
        o.custid,
        MAX(o.orderdate) AS last_order_date,
        COUNT(DISTINCT o.orderid) AS total_orders,
        AVG(CAST(d.days_between AS FLOAT)) AS avg_days_between_orders
    FROM Sales.Orders o
    LEFT JOIN DaysBetweenOrders d ON o.custid = d.custid
    WHERE o.custid IS NOT NULL
    GROUP BY o.custid
    HAVING COUNT(DISTINCT o.orderid) >= 2  -- Solo clientes con al menos 2 órdenes
)

-- Query principal
SELECT 
	c.custid as [CustomerId],
    c.companyname AS [CustomerName],
    cs.last_order_date AS [LastOrderDate],
    CASE 
        WHEN cs.avg_days_between_orders IS NOT NULL 
        THEN DATEADD(DAY, ROUND(cs.avg_days_between_orders, 0), cs.last_order_date)
        ELSE NULL
    END AS [NextPredictedOrder]
FROM Sales.Customers c
INNER JOIN CustomerStats cs ON c.custid = cs.custid
WHERE cs.avg_days_between_orders IS NOT NULL  -- Solo clientes con promedio calculable
GO

