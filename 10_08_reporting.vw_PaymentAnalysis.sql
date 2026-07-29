 /*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 8 - reporting.vw_PaymentAnalysis
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates Payment Analysis View.

Purpose
-------
• Payment Method Analysis
• Revenue by Payment Type
• Installment Analysis
• Executive Dashboard
• Power BI Payment Analytics

Grain
-----
One Row = One Payment Type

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
PRINT 'Creating reporting.vw_PaymentAnalysis';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_PaymentAnalysis','V') IS NOT NULL
    DROP VIEW reporting.vw_PaymentAnalysis;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_PaymentAnalysis
AS

SELECT

      PaymentType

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
    -- Installment KPIs
    ----------------------------------------------------------------------------

    , AVG(PaymentInstallments * 1.0)             AS AvgInstallments

    , MIN(PaymentInstallments)                   AS MinInstallments

    , MAX(PaymentInstallments)                   AS MaxInstallments

    ----------------------------------------------------------------------------
    -- Customer Satisfaction
    ----------------------------------------------------------------------------

    , AVG(CAST(ReviewScore AS DECIMAL(5,2)))     AS AverageReviewScore

FROM reporting.vw_Sales

GROUP BY

      PaymentType;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_PaymentAnalysis';
GO

SELECT
    COUNT(*) AS TotalPaymentTypes
FROM reporting.vw_PaymentAnalysis;
GO

SELECT *
FROM reporting.vw_PaymentAnalysis
ORDER BY TotalRevenue DESC;
GO

PRINT '============================================================';
PRINT 'reporting.vw_PaymentAnalysis created successfully.';
PRINT '============================================================';
GO