/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 10 - reporting.vw_OrderStatus
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates Order Status Analysis View.

Purpose
-------
• Order Status Dashboard
• Order Fulfillment Analysis
• Executive KPI Dashboard
• Operations Monitoring
• Power BI Order Status Analytics

Grain
-----
One Row = One Order Status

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
PRINT 'Creating reporting.vw_OrderStatus';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_OrderStatus','V') IS NOT NULL
    DROP VIEW reporting.vw_OrderStatus;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_OrderStatus
AS

SELECT

      OrderStatus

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

    ----------------------------------------------------------------------------
    -- Percentage of Total Orders
    ----------------------------------------------------------------------------

    , CAST
      (
          COUNT(DISTINCT OrderID) * 100.0
          /
          SUM(COUNT(DISTINCT OrderID)) OVER ()
          AS DECIMAL(10,2)
      )                                          AS OrderPercentage

FROM reporting.vw_Sales

GROUP BY

      OrderStatus;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_OrderStatus';
GO

SELECT
      COUNT(*) AS TotalOrderStatus
FROM reporting.vw_OrderStatus;
GO

SELECT *
FROM reporting.vw_OrderStatus
ORDER BY TotalOrders DESC;
GO

PRINT '============================================================';
PRINT 'reporting.vw_OrderStatus created successfully.';
PRINT '============================================================';
GO