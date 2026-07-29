/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 08_Create_Gold_Tables.sql
Section           : 2 - Create gold.dim_products
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the Product Dimension table.

Business Purpose
----------------
• Stores one record per product.
• Uses surrogate key for analytical modeling.
• Preserves business key from source.
• Includes translated product category.
• Optimized for Power BI Star Schema.

Source
------
silver.products
silver.product_category_name_translation

====================================================================================================
*/
USE EcommerceDW;
GO


PRINT '============================================================';
PRINT 'Creating Gold Dimension : dim_products';
PRINT '============================================================';
GO

IF OBJECT_ID('gold.dim_products','U') IS NOT NULL
BEGIN
    DROP TABLE gold.dim_products;
END;
GO

CREATE TABLE gold.dim_products
(
    ----------------------------------------------------------------------------
    -- Surrogate Key
    ----------------------------------------------------------------------------

    ProductKey                      INT IDENTITY(1,1) NOT NULL,

    ----------------------------------------------------------------------------
    -- Business Key
    ----------------------------------------------------------------------------

    ProductID                       NVARCHAR(100) NOT NULL,

    ----------------------------------------------------------------------------
    -- Product Information
    ----------------------------------------------------------------------------

    ProductCategoryName             NVARCHAR(100) NULL,

    ProductCategoryEnglish          NVARCHAR(100) NULL,

    ProductNameLength               INT NULL,

    ProductDescriptionLength        INT NULL,

    ProductPhotosQty                INT NULL,

    ----------------------------------------------------------------------------
    -- Physical Attributes
    ----------------------------------------------------------------------------

    ProductWeightGrams              DECIMAL(10,2) NULL,

    ProductLengthCM                 DECIMAL(10,2) NULL,

    ProductHeightCM                 DECIMAL(10,2) NULL,

    ProductWidthCM                  DECIMAL(10,2) NULL,

    ----------------------------------------------------------------------------
    -- Constraints
    ----------------------------------------------------------------------------

    CONSTRAINT PK_dim_products
        PRIMARY KEY CLUSTERED (ProductKey),

    CONSTRAINT UQ_dim_products_ProductID
        UNIQUE (ProductID)
);
GO

PRINT 'gold.dim_products created successfully.';
GO

/*==============================================================================
INDEXES
==============================================================================*/

CREATE NONCLUSTERED INDEX IX_dim_products_Category
ON gold.dim_products(ProductCategoryEnglish);
GO

CREATE NONCLUSTERED INDEX IX_dim_products_CategoryPortuguese
ON gold.dim_products(ProductCategoryName);
GO

CREATE NONCLUSTERED INDEX IX_dim_products_Weight
ON gold.dim_products(ProductWeightGrams);
GO

PRINT 'Indexes created successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating table structure...';
GO

SELECT

      COLUMN_NAME
    , DATA_TYPE
    , CHARACTER_MAXIMUM_LENGTH

FROM INFORMATION_SCHEMA.COLUMNS

WHERE TABLE_SCHEMA='gold'
AND TABLE_NAME='dim_products'

ORDER BY ORDINAL_POSITION;
GO

PRINT '============================================================';
PRINT 'gold.dim_products created successfully.';
PRINT '============================================================';
GO