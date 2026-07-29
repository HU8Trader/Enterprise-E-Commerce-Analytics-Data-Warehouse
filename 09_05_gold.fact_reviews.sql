/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 08_Create_Gold_Tables.sql
Section           : 7 - Create gold.fact_reviews
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the Review Fact Table.

Business Purpose
----------------
• Stores one row per customer review.
• Supports review analytics.
• Supports customer satisfaction reporting.
• Supports NLP / Text Analytics.

Grain
-----
One Row = One Review

Source
------
silver.order_reviews
silver.orders

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'Creating Gold Fact : fact_reviews';
PRINT '============================================================';
GO

IF OBJECT_ID('gold.fact_reviews','U') IS NOT NULL
DROP TABLE gold.fact_reviews;
GO

CREATE TABLE gold.fact_reviews
(
    ----------------------------------------------------------------------------
    -- Surrogate Key
    ----------------------------------------------------------------------------

    ReviewKey               BIGINT IDENTITY(1,1) NOT NULL,

    ----------------------------------------------------------------------------
    -- Dimension Keys
    ----------------------------------------------------------------------------

    CustomerKey             INT NOT NULL,

    OrderDateKey            INT NOT NULL,

    ReviewDateKey           INT NULL,

    ----------------------------------------------------------------------------
    -- Business Keys
    ----------------------------------------------------------------------------

    ReviewID                NVARCHAR(100) NOT NULL,

    OrderID                 NVARCHAR(100) NOT NULL,

    ----------------------------------------------------------------------------
    -- Measures
    ----------------------------------------------------------------------------

    ReviewScore             TINYINT NULL,

    ----------------------------------------------------------------------------
    -- Text Attributes
    ----------------------------------------------------------------------------

    ReviewTitle             NVARCHAR(1000) NULL,

    ReviewComment           NVARCHAR(MAX) NULL,

    ReviewAnsweredDate      DATETIME2 NULL,

    ----------------------------------------------------------------------------
    -- Constraints
    ----------------------------------------------------------------------------

    CONSTRAINT PK_fact_reviews
        PRIMARY KEY CLUSTERED
        (
            ReviewKey
        ),

    CONSTRAINT FK_fact_reviews_Customers
        FOREIGN KEY(CustomerKey)
        REFERENCES gold.dim_customers(CustomerKey),

    CONSTRAINT FK_fact_reviews_OrderDate
        FOREIGN KEY(OrderDateKey)
        REFERENCES gold.dim_date(DateKey),

    CONSTRAINT FK_fact_reviews_ReviewDate
        FOREIGN KEY(ReviewDateKey)
        REFERENCES gold.dim_date(DateKey)
);
GO

PRINT 'gold.fact_reviews created successfully.';
GO