/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 08_Create_Gold_Tables.sql
Section           : 1 - Create gold.dim_customers
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the Customer Dimension table.

Business Purpose
----------------
• Stores one record per customer.
• Uses surrogate key for analytical modeling.
• Preserves business key from source.
• Optimized for Power BI Star Schema.

Source
------
silver.customers

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'Creating Gold Dimension : dim_customers';
PRINT '============================================================';
GO

IF OBJECT_ID('gold.dim_customers','U') IS NOT NULL
BEGIN
    DROP TABLE gold.dim_customers;
END;
GO

CREATE TABLE gold.dim_customers
(
    -------------------------------------------------------------------------
    -- Surrogate Key
    -------------------------------------------------------------------------

    CustomerKey                INT IDENTITY(1,1) NOT NULL,

    -------------------------------------------------------------------------
    -- Business Key
    -------------------------------------------------------------------------

    CustomerID                 NVARCHAR(100) NOT NULL,

    -------------------------------------------------------------------------
    -- Customer Attributes
    -------------------------------------------------------------------------

    CustomerUniqueID           NVARCHAR(100) NULL,

    ZipCodePrefix              INT NULL,

    CustomerCity               NVARCHAR(100) NULL,

    CustomerState              NVARCHAR(100) NULL,

    -------------------------------------------------------------------------
    -- Constraints
    -------------------------------------------------------------------------

    CONSTRAINT PK_dim_customers
        PRIMARY KEY CLUSTERED (CustomerKey),

    CONSTRAINT UQ_dim_customers_CustomerID
        UNIQUE (CustomerID)
);
GO

PRINT 'gold.dim_customers created successfully.';
GO

/*===========================================================================
Create Nonclustered Index
===========================================================================*/

CREATE NONCLUSTERED INDEX IX_dim_customers_CustomerState
ON gold.dim_customers(CustomerState);
GO

CREATE NONCLUSTERED INDEX IX_dim_customers_CustomerCity
ON gold.dim_customers(CustomerCity);
GO

PRINT 'Indexes created successfully.';
GO

/*===========================================================================
Validation
===========================================================================*/

SELECT
      COLUMN_NAME
    , DATA_TYPE
    , CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'gold'
  AND TABLE_NAME = 'dim_customers'
ORDER BY ORDINAL_POSITION;
GO

PRINT '============================================================';
PRINT 'gold.dim_customers created successfully.';
PRINT '============================================================';
GO