/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 2 - reporting.vw_Sales
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the primary Sales Reporting View.

Purpose
-------
• Enterprise reporting layer
• Joins Fact and Dimension tables
• Single source for Power BI, Tableau and Excel
• No aggregations
• One Row = One Order Item

Source Tables
-------------
gold.fact_sales
gold.dim_customers
gold.dim_products
gold.dim_sellers
gold.dim_date

====================================================================================================
*/

USE EcommerceDW;
GO

SET ANSI_NULLS ON;
GO

SET QUOTED_IDENTIFIER ON;
GO

PRINT '============================================================';
PRINT 'Creating reporting.vw_Sales';
PRINT '============================================================';
GO

/*==============================================================================
DROP VIEW
==============================================================================*/

IF OBJECT_ID('reporting.vw_Sales','V') IS NOT NULL
DROP VIEW reporting.vw_Sales;
GO

/*==============================================================================
CREATE VIEW
==============================================================================*/

CREATE VIEW reporting.vw_Sales
AS

SELECT

    ----------------------------------------------------------------------------
    -- Sales Keys
    ----------------------------------------------------------------------------

      fs.SalesKey

    , fs.OrderID

    , fs.OrderItemID

    ----------------------------------------------------------------------------
    -- Customer
    ----------------------------------------------------------------------------

    , dc.CustomerID

    , dc.CustomerUniqueID

    , dc.CustomerCity

    , dc.CustomerState

    , dc.ZipCodePrefix AS CustomerZipCode

    ----------------------------------------------------------------------------
    -- Product
    ----------------------------------------------------------------------------

    , dp.ProductID

    , dp.ProductCategoryName

    , dp.ProductCategoryEnglish

    , dp.ProductWeightGrams

    , dp.ProductLengthCM

    , dp.ProductHeightCM

    , dp.ProductWidthCM

    ----------------------------------------------------------------------------
    -- Seller
    ----------------------------------------------------------------------------

    , ds.SellerID

    , ds.SellerCity

    , ds.SellerState

    , ds.SellerZipCodePrefix

    ----------------------------------------------------------------------------
    -- Date
    ----------------------------------------------------------------------------

    , dd.FullDate

    , dd.CalendarYear

    , dd.CalendarQuarter

    , dd.QuarterName

    , dd.MonthNumber

    , dd.MonthName

    , dd.MonthShortName

    , dd.WeekNumber

    , dd.DayNumber

    , dd.DayName

    , dd.IsWeekend

    ----------------------------------------------------------------------------
    -- Measures
    ----------------------------------------------------------------------------

    , fs.Quantity

    , fs.UnitPrice

    , fs.FreightValue

    , fs.PaymentValue

    , (fs.UnitPrice + fs.FreightValue) AS TotalSalesAmount

    ----------------------------------------------------------------------------
    -- Order Information
    ----------------------------------------------------------------------------

    , fs.OrderStatus

    , fs.PaymentType

    , fs.PaymentInstallments

    , fs.ReviewScore

FROM gold.fact_sales fs

INNER JOIN gold.dim_customers dc
ON fs.CustomerKey = dc.CustomerKey

INNER JOIN gold.dim_products dp
ON fs.ProductKey = dp.ProductKey

INNER JOIN gold.dim_sellers ds
ON fs.SellerKey = ds.SellerKey

INNER JOIN gold.dim_date dd
ON fs.OrderDateKey = dd.DateKey;
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating reporting.vw_Sales';
GO

SELECT
      COUNT(*) AS TotalRows
FROM reporting.vw_Sales;
GO

SELECT TOP (20)
*
FROM reporting.vw_Sales;
GO

PRINT '============================================================';
PRINT 'reporting.vw_Sales created successfully.';
PRINT '============================================================';
GO