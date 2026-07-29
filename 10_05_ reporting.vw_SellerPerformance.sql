/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 5 - reporting.vw_SellerPerformance
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates Seller Performance Summary View.

Purpose
-------
• Seller Performance Analytics
• Revenue Analysis
• Seller Ranking
• Executive Dashboard
• Power BI Reporting

Grain
-----
One Row = One Seller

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
PRINT 'Creating reporting.vw_SellerPerformance';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_SellerPerformance','V') IS NOT NULL
    DROP VIEW reporting.vw_SellerPerformance;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_SellerPerformance
AS

SELECT

      SellerID

    , SellerCity

    , SellerState

    , SellerZipCodePrefix

    ------------------------------------------------------------
    -- Sales KPIs
    ------------------------------------------------------------

    , COUNT(DISTINCT OrderID)                    AS TotalOrders

    , COUNT(DISTINCT CustomerID)                 AS TotalCustomers

    , COUNT(DISTINCT ProductID)                  AS TotalProductsSold

    , SUM(Quantity)                              AS TotalQuantitySold

    ------------------------------------------------------------
    -- Revenue KPIs
    ------------------------------------------------------------

    , SUM(UnitPrice)                             AS ProductRevenue

    , SUM(FreightValue)                          AS FreightRevenue

    , SUM(TotalSalesAmount)                      AS TotalRevenue

    ------------------------------------------------------------
    -- Pricing KPIs
    ------------------------------------------------------------

    , AVG(UnitPrice)                             AS AverageSellingPrice

    , MIN(UnitPrice)                             AS MinimumSellingPrice

    , MAX(UnitPrice)                             AS MaximumSellingPrice

    ------------------------------------------------------------
    -- Customer Satisfaction
    ------------------------------------------------------------

    , AVG(CAST(ReviewScore AS DECIMAL(5,2)))     AS AverageReviewScore

    ------------------------------------------------------------
    -- Business Timeline
    ------------------------------------------------------------

    , MIN(FullDate)                              AS FirstSaleDate

    , MAX(FullDate)                              AS LastSaleDate

FROM reporting.vw_Sales

GROUP BY

      SellerID

    , SellerCity

    , SellerState

    , SellerZipCodePrefix;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_SellerPerformance';
GO

SELECT
    COUNT(*) AS TotalSellers
FROM reporting.vw_SellerPerformance;
GO

SELECT TOP (20)

      SellerID

    , SellerCity

    , SellerState

    , TotalOrders

    , TotalCustomers

    , TotalProductsSold

    , TotalRevenue

    , AverageReviewScore

FROM reporting.vw_SellerPerformance

ORDER BY TotalRevenue DESC;
GO

PRINT '============================================================';
PRINT 'reporting.vw_SellerPerformance created successfully.';
PRINT '============================================================';
GO