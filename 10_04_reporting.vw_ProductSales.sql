/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 4 - reporting.vw_ProductSales
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates Product Sales Summary View.

Purpose
-------
• Product Performance Analysis
• Product Category Analysis
• Executive Dashboard
• Power BI Product Analytics
• Top / Bottom Selling Products

Grain
-----
One Row = One Product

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
PRINT 'Creating reporting.vw_ProductSales';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_ProductSales','V') IS NOT NULL
    DROP VIEW reporting.vw_ProductSales;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_ProductSales
AS

SELECT

      ProductID

    , ProductCategoryName

    , ProductCategoryEnglish

    , ProductWeightGrams

    , ProductLengthCM

    , ProductHeightCM

    , ProductWidthCM

    , COUNT(DISTINCT OrderID)                    AS TotalOrders

    , COUNT(DISTINCT CustomerID)                 AS TotalCustomers

    , SUM(Quantity)                              AS TotalQuantitySold

    , SUM(UnitPrice)                             AS ProductRevenue

    , SUM(FreightValue)                          AS FreightRevenue

    , SUM(TotalSalesAmount)                      AS TotalRevenue

    , AVG(UnitPrice)                             AS AverageSellingPrice

    , MIN(UnitPrice)                             AS MinimumSellingPrice

    , MAX(UnitPrice)                             AS MaximumSellingPrice

    , AVG(ReviewScore * 1.0)                     AS AverageReviewScore

    , MIN(FullDate)                              AS FirstSaleDate

    , MAX(FullDate)                              AS LastSaleDate

FROM reporting.vw_Sales

GROUP BY

      ProductID

    , ProductCategoryName

    , ProductCategoryEnglish

    , ProductWeightGrams

    , ProductLengthCM

    , ProductHeightCM

    , ProductWidthCM;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_ProductSales';
GO

SELECT
    COUNT(*) AS TotalProducts
FROM reporting.vw_ProductSales;
GO

SELECT TOP (20)
      ProductID
    , ProductCategoryEnglish
    , TotalOrders
    , TotalQuantitySold
    , TotalRevenue
    , AverageReviewScore
FROM reporting.vw_ProductSales
ORDER BY TotalRevenue DESC;
GO

PRINT '============================================================';
PRINT 'reporting.vw_ProductSales created successfully.';
PRINT '============================================================';
GO