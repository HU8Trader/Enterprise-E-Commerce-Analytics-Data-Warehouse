/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 3 - reporting.vw_CustomerSales
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates Customer Sales Summary View.

Purpose
-------
• Customer Analytics
• Customer Segmentation
• Power BI Customer Dashboard
• Executive Reporting

Grain
-----
One Row = One Customer

Source
------
reporting.vw_Sales

====================================================================================================
*/

USE EcommerceDW;
GO

SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

PRINT '============================================================';
PRINT 'Creating reporting.vw_CustomerSales';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_CustomerSales','V') IS NOT NULL
    DROP VIEW reporting.vw_CustomerSales;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_CustomerSales
AS

SELECT

      CustomerID

    , CustomerUniqueID

    , CustomerCity

    , CustomerState

    , CustomerZipCode

    , COUNT(DISTINCT OrderID)                       AS TotalOrders

    , COUNT(DISTINCT ProductID)                     AS TotalProductsPurchased

    , SUM(Quantity)                                 AS TotalQuantity

    , SUM(UnitPrice)                                AS ProductRevenue

    , SUM(FreightValue)                             AS FreightRevenue

    , SUM(TotalSalesAmount)                         AS TotalRevenue

    , AVG(UnitPrice)                                AS AverageProductPrice

    , AVG(ReviewScore * 1.0)                        AS AverageReviewScore

    , MIN(FullDate)                                 AS FirstOrderDate

    , MAX(FullDate)                                 AS LastOrderDate

FROM reporting.vw_Sales

GROUP BY

      CustomerID

    , CustomerUniqueID

    , CustomerCity

    , CustomerState

    , CustomerZipCode;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_CustomerSales';
GO

SELECT
      COUNT(*) AS TotalCustomers
FROM reporting.vw_CustomerSales;
GO

SELECT TOP (20)
*
FROM reporting.vw_CustomerSales
ORDER BY TotalRevenue DESC;
GO

PRINT '============================================================';
PRINT 'reporting.vw_CustomerSales created successfully.';
PRINT '============================================================';
GO