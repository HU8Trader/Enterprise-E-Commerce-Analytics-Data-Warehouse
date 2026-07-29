/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 09 - Load silver.product_category_name_translation
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads clean Product Category Translation data from Bronze into Silver.

Transformation Rules

• Trim leading/trailing spaces
• Convert blank strings to NULL
• Standardize category names to lowercase
• Remove duplicate translations
• No business transformations
• One English translation per Portuguese category

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Loading Silver Layer : Product Category Translation';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TABLE
==============================================================================*/

TRUNCATE TABLE silver.product_category_translation;
GO

/*==============================================================================
LOAD DATA
==============================================================================*/

;WITH Translation_CTE AS
(
    SELECT

        product_category_name =
            LOWER(NULLIF(TRIM(product_category_name),'')),

        product_category_name_english =
            LOWER(NULLIF(TRIM(product_category_name_english),'')),

        RN =
        ROW_NUMBER()
        OVER
        (
            PARTITION BY
                LOWER(NULLIF(TRIM(product_category_name),''))
            ORDER BY
                product_category_name
        )

    FROM bronze.product_category_name_translation
)

INSERT INTO silver.product_category_translation
(
      product_category_name
    , product_category_name_english
)

SELECT

      product_category_name
    , product_category_name_english

FROM Translation_CTE

WHERE RN = 1;
GO

PRINT 'Product Category Translation loaded successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/


PRINT 'Row Count';
GO

SELECT
COUNT(*) AS TotalRows
FROM silver.product_category_translation;
GO

PRINT 'Duplicate Check';
GO

SELECT

      product_category_name
    , COUNT(*) AS DuplicateCount

FROM silver.product_category_translation

GROUP BY product_category_name

HAVING COUNT(*) > 1;
GO

PRINT 'NULL Analysis';
GO

SELECT

SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS NullCategory,

SUM(CASE WHEN product_category_name_english IS NULL THEN 1 ELSE 0 END) AS NullEnglishCategory

FROM silver.product_category_translation;
GO

PRINT 'Distinct Counts';
GO

SELECT

COUNT(DISTINCT product_category_name) AS PortugueseCategories,

COUNT(DISTINCT product_category_name_english) AS EnglishCategories

FROM silver.product_category_translation;
GO

PRINT 'Category Mapping';
GO

SELECT
*
FROM silver.product_category_translation
ORDER BY product_category_name;
GO

PRINT 'Sample Records';
GO

SELECT TOP (20)
*
FROM silver.product_category_translation;
GO

PRINT '============================================================';
PRINT 'Silver Product Category Translation Loaded Successfully';
PRINT '============================================================';
GO