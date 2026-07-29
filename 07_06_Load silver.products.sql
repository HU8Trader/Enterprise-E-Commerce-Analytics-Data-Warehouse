/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 06 - Load silver.products
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads clean Product Master data from Bronze into Silver.

Transformation Rules

• Trim leading/trailing spaces
• Convert blank strings to NULL
• Safe datatype conversion using TRY_CONVERT()
• Standardize category names
• Remove duplicate products
• No business transformations

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Loading Silver Layer : Products';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TABLE
==============================================================================*/

TRUNCATE TABLE silver.products;
GO

/*==============================================================================
LOAD DATA
==============================================================================*/

;WITH Products_CTE AS
(
    SELECT

        product_id =
            NULLIF(TRIM(product_id),''),

        product_category_name =
            LOWER(NULLIF(TRIM(product_category_name),'')),

        product_name_lenght =
            TRY_CONVERT(INT,product_name_lenght),

        product_description_lenght =
            TRY_CONVERT(INT,product_description_lenght),

        product_photos_qty =
            TRY_CONVERT(INT,product_photos_qty),

        product_weight_g =
            TRY_CONVERT(DECIMAL(10,2),product_weight_g),

        product_length_cm =
            TRY_CONVERT(DECIMAL(10,2),product_length_cm),

        product_height_cm =
            TRY_CONVERT(DECIMAL(10,2),product_height_cm),

        product_width_cm =
            TRY_CONVERT(DECIMAL(10,2),product_width_cm),

        RN =
        ROW_NUMBER()
        OVER
        (
            PARTITION BY product_id
            ORDER BY product_id
        )

    FROM bronze.products
)

INSERT INTO silver.products
(
      product_id
    , product_category_name
    , product_name_lenght
    , product_description_lenght
    , product_photos_qty
    , product_weight_g
    , product_length_cm
    , product_height_cm
    , product_width_cm
)

SELECT

      product_id
    , product_category_name
    , product_name_lenght
    , product_description_lenght
    , product_photos_qty
    , product_weight_g
    , product_length_cm
    , product_height_cm
    , product_width_cm

FROM Products_CTE

WHERE RN = 1;
GO

PRINT 'Products loaded successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Row Count';
GO

SELECT
COUNT(*) AS TotalRows
FROM silver.products;
GO

PRINT 'Duplicate Check';
GO

SELECT

product_id,
COUNT(*) AS DuplicateCount

FROM silver.products

GROUP BY product_id

HAVING COUNT(*) > 1;
GO

PRINT 'NULL Analysis';
GO

SELECT

SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS NullProductID,

SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS NullCategory,

SUM(CASE WHEN product_name_lenght IS NULL THEN 1 ELSE 0 END) AS NullNameLength,

SUM(CASE WHEN product_description_lenght IS NULL THEN 1 ELSE 0 END) AS NullDescriptionLength,

SUM(CASE WHEN product_photos_qty IS NULL THEN 1 ELSE 0 END) AS NullPhotosQty,

SUM(CASE WHEN product_weight_g IS NULL THEN 1 ELSE 0 END) AS NullWeight,

SUM(CASE WHEN product_length_cm IS NULL THEN 1 ELSE 0 END) AS NullLength,

SUM(CASE WHEN product_height_cm IS NULL THEN 1 ELSE 0 END) AS NullHeight,

SUM(CASE WHEN product_width_cm IS NULL THEN 1 ELSE 0 END) AS NullWidth

FROM silver.products;
GO

PRINT 'Category Distribution';
GO

SELECT

product_category_name,
COUNT(*) AS TotalProducts

FROM silver.products

GROUP BY product_category_name

ORDER BY TotalProducts DESC;
GO

PRINT 'Numeric Statistics';
GO

SELECT

MIN(product_weight_g) AS MinWeight,
MAX(product_weight_g) AS MaxWeight,
AVG(product_weight_g) AS AvgWeight,

MIN(product_length_cm) AS MinLength,
MAX(product_length_cm) AS MaxLength,
AVG(product_length_cm) AS AvgLength,

MIN(product_height_cm) AS MinHeight,
MAX(product_height_cm) AS MaxHeight,
AVG(product_height_cm) AS AvgHeight,

MIN(product_width_cm) AS MinWidth,
MAX(product_width_cm) AS MaxWidth,
AVG(product_width_cm) AS AvgWidth

FROM silver.products;
GO

PRINT 'Distinct Counts';
GO

SELECT

COUNT(DISTINCT product_id) AS Products,

COUNT(DISTINCT product_category_name) AS Categories

FROM silver.products;
GO

PRINT 'Sample Records';
GO

SELECT TOP (20)
*
FROM silver.products;
GO

PRINT '============================================================';
PRINT 'Silver Products Loaded Successfully';
PRINT '============================================================';
GO