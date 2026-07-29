/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 9 - reporting.vw_ReviewAnalysis
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates Customer Review Analysis View.

Purpose
-------
• Customer Satisfaction Analysis
• Review Score Distribution
• Revenue by Review Score
• Executive Dashboard
• Power BI Customer Experience Dashboard

Grain
-----
One Row = One Review Score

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
PRINT 'Creating reporting.vw_ReviewAnalysis';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_ReviewAnalysis','V') IS NOT NULL
    DROP VIEW reporting.vw_ReviewAnalysis;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_ReviewAnalysis
AS

SELECT

      ReviewScore

    ----------------------------------------------------------------------------
    -- Business KPIs
    ----------------------------------------------------------------------------

    , COUNT(DISTINCT OrderID)                    AS TotalOrders

    , COUNT(DISTINCT CustomerID)                 AS TotalCustomers

    , COUNT(DISTINCT ProductID)                  AS TotalProducts

    , COUNT(DISTINCT SellerID)                   AS TotalSellers

    , SUM(Quantity)                              AS TotalQuantitySold

    ----------------------------------------------------------------------------
    -- Revenue KPIs
    ----------------------------------------------------------------------------

    , SUM(UnitPrice)                             AS ProductRevenue

    , SUM(FreightValue)                          AS FreightRevenue

    , SUM(TotalSalesAmount)                      AS TotalRevenue

    ----------------------------------------------------------------------------
    -- Pricing KPIs
    ----------------------------------------------------------------------------

    , AVG(UnitPrice)                             AS AverageSellingPrice

    ----------------------------------------------------------------------------
    -- Review KPIs
    ----------------------------------------------------------------------------

    , MIN(ReviewScore)                           AS MinimumReviewScore

    , MAX(ReviewScore)                           AS MaximumReviewScore

    , AVG(CAST(ReviewScore AS DECIMAL(5,2)))     AS AverageReviewScore

FROM reporting.vw_Sales

GROUP BY

      ReviewScore;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_ReviewAnalysis';
GO

SELECT
    COUNT(*) AS TotalReviewScores
FROM reporting.vw_ReviewAnalysis;
GO

SELECT *
FROM reporting.vw_ReviewAnalysis
ORDER BY ReviewScore;
GO

PRINT '============================================================';
PRINT 'reporting.vw_ReviewAnalysis created successfully.';
PRINT '============================================================';
GO