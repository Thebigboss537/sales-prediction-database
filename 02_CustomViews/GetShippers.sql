USE [StoreSample]
GO

/****** Object:  View [Sales].[GetShippers]    Script Date: 28/09/2025 4:30:11 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view	[Sales].[GetShippers] AS
select shipperid, companyname
from sales.Shippers
GO

