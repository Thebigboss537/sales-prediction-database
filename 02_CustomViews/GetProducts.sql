USE [StoreSample]
GO

/****** Object:  View [Production].[GetProducts]    Script Date: 28/09/2025 4:29:24 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view	[Production].[GetProducts] AS
select productid, productname
from Production.Products
GO

