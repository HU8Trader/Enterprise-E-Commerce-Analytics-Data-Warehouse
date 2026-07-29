/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 7 - reporting.vw_MonthlySales
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates Monthly Sales Summary View.

Purpose
-------
• Monthly Sales Dashboard
• Executive KPI Dashboard
• Monthly Revenue Analysis
• Power BI Monthly Trends
• Business Performance Monitoring

Grain
-----
One Row = One Month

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
PRINT 'Creating reporting.vw_MonthlySales';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_MonthlySales','V') IS NOT NULL
    DROP VIEW reporting.vw_MonthlySales;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_MonthlySales
AS

SELECT

      CalendarYear

    , CalendarQuarter

    , QuarterName

    , MonthNumber

    , MonthName

    , MonthShortName

    , CAST(CONCAT(CalendarYear,'-',RIGHT('00'+CAST(MonthNumber AS VARCHAR(2)),2))
        AS VARCHAR(7))                                     AS YearMonth

    ----------------------------------------------------------------------------
    -- Business KPIs
    ----------------------------------------------------------------------------

    , COUNT(DISTINCT OrderID)                              AS TotalOrders

    , COUNT(DISTINCT CustomerID)                           AS TotalCustomers

    , COUNT(DISTINCT ProductID)                            AS TotalProducts

    , COUNT(DISTINCT SellerID)                             AS TotalSellers

    , SUM(Quantity)                                        AS TotalQuantitySold

    ----------------------------------------------------------------------------
    -- Revenue KPIs
    ----------------------------------------------------------------------------

    , SUM(UnitPrice)                                       AS ProductRevenue

    , SUM(FreightValue)                                    AS FreightRevenue

    , SUM(TotalSalesAmount)                                AS TotalRevenue

    ----------------------------------------------------------------------------
    -- Pricing KPIs
    ----------------------------------------------------------------------------

    , AVG(UnitPrice)                                       AS AverageSellingPrice

    ----------------------------------------------------------------------------
    -- Customer Satisfaction
    ----------------------------------------------------------------------------

    , AVG(CAST(ReviewScore AS DECIMAL(5,2)))               AS AverageReviewScore

FROM reporting.vw_Sales

GROUP BY

      CalendarYear

    , CalendarQuarter

    , QuarterName

    , MonthNumber

    , MonthName

    , MonthShortName;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_MonthlySales';
GO

SELECT
      COUNT(*) AS TotalMonths
FROM reporting.vw_MonthlySales;
GO

SELECT
*
FROM reporting.vw_MonthlySales
ORDER BY
      CalendarYear,
      MonthNumber;
GO

PRINT '============================================================';
PRINT 'reporting.vw_MonthlySales created successfully.';
PRINT '============================================================';
GO