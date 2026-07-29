/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 09_Load_Gold_Data.sql
Section           : 2 - Load gold.dim_products
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Loads the Product Dimension from the Silver Layer.

Business Rules
--------------
• Full Refresh
• One record per product
• ProductKey generated automatically (IDENTITY)
• ProductID retained as Business Key
• Category translated from Portuguese to English
• No additional cleansing required

Source
------
silver.products
silver.product_category_name_translation

Target
------
gold.dim_products

====================================================================================================
*/
USE EcommerceDW;
GO 

PRINT '============================================================';
PRINT 'Loading Gold Dimension : dim_products';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TARGET TABLE
==============================================================================*/

DELETE FROM gold.dim_products;
GO

/*==============================================================================
LOAD DIMENSION
==============================================================================*/

INSERT INTO gold.dim_products
(
      ProductID
    , ProductCategoryName
    , ProductCategoryEnglish
    , ProductNameLength
    , ProductDescriptionLength
    , ProductPhotosQty
    , ProductWeightGrams
    , ProductLengthCM
    , ProductHeightCM
    , ProductWidthCM
)

SELECT

      P.product_id

    , P.product_category_name

    , T.product_category_name_english

    , P.product_name_lenght

    , P.product_description_lenght

    , P.product_photos_qty

    , P.product_weight_g

    , P.product_length_cm

    , P.product_height_cm

    , P.product_width_cm

FROM silver.products AS P

LEFT JOIN silver.product_category_translation AS T

       ON P.product_category_name = T.product_category_name;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating gold.dim_products';
GO

SELECT
    COUNT(*) AS TotalProducts
FROM gold.dim_products;
GO

SELECT TOP (10)

      ProductKey
    , ProductID
    , ProductCategoryName
    , ProductCategoryEnglish
    , ProductWeightGrams
    , ProductLengthCM
    , ProductHeightCM
    , ProductWidthCM

FROM gold.dim_products

ORDER BY ProductKey;
GO

PRINT '============================================================';
PRINT 'gold.dim_products loaded successfully.';
PRINT '============================================================';
GO