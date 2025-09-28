USE [StoreSample]
GO

/****** Object:  View [HR].[GetEmployees]    Script Date: 28/09/2025 4:28:36 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create view [HR].[GetEmployees] AS
select empid, firstname + ' ' +lastname AS FullName
from hr.Employees
GO

