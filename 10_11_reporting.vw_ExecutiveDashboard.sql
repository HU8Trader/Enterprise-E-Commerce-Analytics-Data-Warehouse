/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 11 - reporting.vw_ExecutiveDashboard
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Executive KPI Dashboard View

Purpose

• CEO Dashboard
• CFO Dashboard
• Executive KPI Dashboard
• Power BI Home Page
• Business Health Monitoring

Grain

One Row = Entire Business

Source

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
PRINT 'Creating reporting.vw_ExecutiveDashboard';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_ExecutiveDashboard','V') IS NOT NULL
    DROP VIEW reporting.vw_ExecutiveDashboard;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_ExecutiveDashboard
AS

SELECT

    ----------------------------------------------------------------------------
    -- Business KPIs
    ----------------------------------------------------------------------------

      COUNT(DISTINCT OrderID)                    AS TotalOrders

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
    -- Average KPIs
    ----------------------------------------------------------------------------

    , AVG(UnitPrice)                             AS AverageSellingPrice

    , AVG(CAST(ReviewScore AS DECIMAL(10,2)))    AS AverageReviewScore

    ----------------------------------------------------------------------------
    -- Order Value
    ----------------------------------------------------------------------------

    , SUM(TotalSalesAmount)
      /
      NULLIF(COUNT(DISTINCT OrderID),0)
      AS AverageOrderValue

    ----------------------------------------------------------------------------
    -- Date KPIs
    ----------------------------------------------------------------------------

    , MIN(FullDate)                              AS FirstOrderDate

    , MAX(FullDate)                              AS LastOrderDate

    ----------------------------------------------------------------------------
    -- Business Duration
    ----------------------------------------------------------------------------

    , DATEDIFF
      (
            DAY,
            MIN(FullDate),
            MAX(FullDate)
      ) + 1                                      AS BusinessDays

FROM reporting.vw_Sales;
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_ExecutiveDashboard';
GO

SELECT *
FROM reporting.vw_ExecutiveDashboard;
GO

PRINT '============================================================';
PRINT 'reporting.vw_ExecutiveDashboard created successfully.';
PRINT '============================================================';
GO