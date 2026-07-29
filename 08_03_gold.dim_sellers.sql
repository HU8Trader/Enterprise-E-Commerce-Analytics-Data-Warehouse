/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 08_Create_Gold_Tables.sql
Section           : 3 - Create gold.dim_sellers
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the Seller Dimension table.

Business Purpose
----------------
• Stores one record per seller.
• Uses surrogate key for dimensional modeling.
• Preserves original SellerID as the business key.
• Optimized for Star Schema and Power BI reporting.

Source
------
silver.sellers

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'Creating Gold Dimension : dim_sellers';
PRINT '============================================================';
GO

/*==============================================================================
DROP TABLE
==============================================================================*/

IF OBJECT_ID('gold.dim_sellers','U') IS NOT NULL
BEGIN
    DROP TABLE gold.dim_sellers;
END;
GO

/*==============================================================================
CREATE TABLE
==============================================================================*/

CREATE TABLE gold.dim_sellers
(
    ----------------------------------------------------------------------------
    -- Surrogate Key
    ----------------------------------------------------------------------------

    SellerKey               INT IDENTITY(1,1) NOT NULL,

    ----------------------------------------------------------------------------
    -- Business Key
    ----------------------------------------------------------------------------

    SellerID                NVARCHAR(100) NOT NULL,

    ----------------------------------------------------------------------------
    -- Seller Attributes
    ----------------------------------------------------------------------------

    SellerZipCodePrefix     INT NULL,

    SellerCity              NVARCHAR(100) NULL,

    SellerState             NVARCHAR(100) NULL,

    ----------------------------------------------------------------------------
    -- Constraints
    ----------------------------------------------------------------------------

    CONSTRAINT PK_dim_sellers
        PRIMARY KEY CLUSTERED (SellerKey),

    CONSTRAINT UQ_dim_sellers_SellerID
        UNIQUE (SellerID)
);
GO

PRINT 'gold.dim_sellers created successfully.';
GO

/*==============================================================================
INDEXES
==============================================================================*/

CREATE NONCLUSTERED INDEX IX_dim_sellers_State
ON gold.dim_sellers
(
    SellerState
);
GO

CREATE NONCLUSTERED INDEX IX_dim_sellers_City
ON gold.dim_sellers
(
    SellerCity
);
GO

CREATE NONCLUSTERED INDEX IX_dim_sellers_ZipCode
ON gold.dim_sellers
(
    SellerZipCodePrefix
);
GO

PRINT 'Indexes created successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating gold.dim_sellers...';
GO

SELECT
      COLUMN_NAME
    , DATA_TYPE
    , CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'gold'
AND TABLE_NAME = 'dim_sellers'
ORDER BY ORDINAL_POSITION;
GO

PRINT '============================================================';
PRINT 'gold.dim_sellers created successfully.';
PRINT '============================================================';
GO