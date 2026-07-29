 q	/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 6 - reporting.vw_DailySales
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates Daily Sales Summary View.

Purpose
-------
• Daily Sales Dashboard
• Executive KPI Dashboard
• Sales Trend Analysis
• Power BI Time-Series Analysis

Grain
-----
One Row = One Calendar Date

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
PRINT 'Creating reporting.vw_DailySales';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_DailySales','V') IS NOT NULL
    DROP VIEW reporting.vw_DailySales;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_DailySales
AS

SELECT

      FullDate

    , CalendarYear

    , CalendarQuarter

    , QuarterName

    , MonthNumber

    , MonthName

    , MonthShortName

    , WeekNumber

    , DayNumber

    , DayName

    , IsWeekend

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
    -- Customer Satisfaction
    ----------------------------------------------------------------------------

    , AVG(CAST(ReviewScore AS DECIMAL(5,2)))     AS AverageReviewScore

FROM reporting.vw_Sales

GROUP BY

      FullDate

    , CalendarYear

    , CalendarQuarter

    , QuarterName

    , MonthNumber

    , MonthName

    , MonthShortName

    , WeekNumber

    , DayNumber

    , DayName

    , IsWeekend;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_DailySales';
GO

SELECT
    COUNT(*) AS TotalDays
FROM reporting.vw_DailySales;
GO

SELECT TOP (30)
*
FROM reporting.vw_DailySales
ORDER BY FullDate;
GO

PRINT '============================================================';
PRINT 'reporting.vw_DailySales created successfully.';
PRINT '============================================================';
GO