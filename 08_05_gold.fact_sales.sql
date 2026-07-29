/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 08_Create_Gold_Tables.sql
Section           : 5 - Create gold.fact_sales
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the Sales Fact table.

Business Purpose
----------------
• Central fact table for analytical reporting.
• Stores one record per order item.
• Connects all Gold dimensions.
• Optimized for Star Schema.

Source
------
silver.orders
silver.order_items
silver.order_payments
silver.order_reviews

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'Creating Gold Fact : fact_sales';
PRINT '============================================================';
GO

/*==============================================================================
DROP TABLE
==============================================================================*/

IF OBJECT_ID('gold.fact_sales','U') IS NOT NULL
BEGIN
    DROP TABLE gold.fact_sales;
END;
GO

/*==============================================================================
CREATE TABLE
==============================================================================*/

CREATE TABLE gold.fact_sales
(
    ----------------------------------------------------------------------------
    -- Surrogate Key
    ----------------------------------------------------------------------------

    SalesKey                    BIGINT IDENTITY(1,1) NOT NULL,

    ----------------------------------------------------------------------------
    -- Dimension Keys
    ----------------------------------------------------------------------------

    CustomerKey                 INT NOT NULL,

    ProductKey                  INT NOT NULL,

    SellerKey                   INT NOT NULL,

    OrderDateKey                INT NOT NULL,

    DeliveryDateKey             INT NULL,

    ----------------------------------------------------------------------------
    -- Business Keys
    ----------------------------------------------------------------------------

    OrderID                     NVARCHAR(100) NOT NULL,

    OrderItemID                 INT NOT NULL,

    ----------------------------------------------------------------------------
    -- Measures
    ----------------------------------------------------------------------------

    Quantity                    SMALLINT NOT NULL
        CONSTRAINT DF_fact_sales_Quantity
        DEFAULT (1),

    UnitPrice                   DECIMAL(12,2) NOT NULL,

    FreightValue                DECIMAL(12,2) NOT NULL,

    PaymentValue                DECIMAL(12,2) NULL,

    ReviewScore                 TINYINT NULL,

    ----------------------------------------------------------------------------
    -- Degenerate Dimensions
    ----------------------------------------------------------------------------

    OrderStatus                 NVARCHAR(30) NULL,

    PaymentType                 NVARCHAR(50) NULL,

    PaymentInstallments         TINYINT NULL,

    ----------------------------------------------------------------------------
    -- Constraints
    ----------------------------------------------------------------------------

    CONSTRAINT PK_fact_sales
        PRIMARY KEY CLUSTERED
        (
            SalesKey
        ),

    CONSTRAINT FK_fact_sales_Customers
        FOREIGN KEY (CustomerKey)
        REFERENCES gold.dim_customers(CustomerKey),

    CONSTRAINT FK_fact_sales_Products
        FOREIGN KEY (ProductKey)
        REFERENCES gold.dim_products(ProductKey),

    CONSTRAINT FK_fact_sales_Sellers
        FOREIGN KEY (SellerKey)
        REFERENCES gold.dim_sellers(SellerKey),

    CONSTRAINT FK_fact_sales_OrderDate
        FOREIGN KEY (OrderDateKey)
        REFERENCES gold.dim_date(DateKey),

    CONSTRAINT FK_fact_sales_DeliveryDate
        FOREIGN KEY (DeliveryDateKey)
        REFERENCES gold.dim_date(DateKey)
);
GO

PRINT 'gold.fact_sales created successfully.';
GO

/*==============================================================================
NONCLUSTERED INDEXES
==============================================================================*/

CREATE NONCLUSTERED INDEX IX_fact_sales_OrderID
ON gold.fact_sales(OrderID);
GO

CREATE NONCLUSTERED INDEX IX_fact_sales_OrderDate
ON gold.fact_sales(OrderDateKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_sales_Product
ON gold.fact_sales(ProductKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_sales_Customer
ON gold.fact_sales(CustomerKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_sales_Seller
ON gold.fact_sales(SellerKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_sales_PaymentType
ON gold.fact_sales(PaymentType);
GO

PRINT 'Indexes created successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating gold.fact_sales';
GO

SELECT
      COLUMN_NAME
    , DATA_TYPE
    , CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'gold'
AND TABLE_NAME = 'fact_sales'
ORDER BY ORDINAL_POSITION;
GO

PRINT '============================================================';
PRINT 'gold.fact_sales created successfully.';
PRINT '============================================================';
GO