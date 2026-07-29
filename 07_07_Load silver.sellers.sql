/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 07 - Load silver.sellers
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads clean Seller Master data from Bronze into Silver.

Transformation Rules

• Trim leading and trailing spaces
• Convert blank strings to NULL
• Safe datatype conversion using TRY_CONVERT()
• Standardize city names
• Standardize state codes
• Preserve ZIP Code formatting
• Remove duplicate sellers
• No business calculations
• No aggregations

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Loading Silver Layer : Sellers';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TABLE
==============================================================================*/

TRUNCATE TABLE silver.sellers;
GO

/*==============================================================================
LOAD DATA
==============================================================================*/

;WITH Sellers_CTE AS
(
    SELECT

        seller_id =
            NULLIF(TRIM(seller_id),''),

        seller_zip_code_prefix =
            TRY_CONVERT(INT,seller_zip_code_prefix),

        seller_city =
            LOWER(NULLIF(TRIM(seller_city),'')),

        seller_state =
            UPPER(NULLIF(TRIM(seller_state),'')),

        RN =
        ROW_NUMBER()
        OVER
        (
            PARTITION BY seller_id
            ORDER BY seller_id
        )

    FROM bronze.sellers
)

INSERT INTO silver.sellers
(
      seller_id
    , seller_zip_code_prefix
    , seller_city
    , seller_state
)

SELECT

      seller_id
    , seller_zip_code_prefix
    , seller_city
    , seller_state

FROM Sellers_CTE

WHERE RN = 1;
GO

PRINT 'Sellers loaded successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Row Count';
GO

SELECT
COUNT(*) AS TotalRows
FROM silver.sellers;
GO

PRINT 'Duplicate Check';
GO

SELECT

      seller_id
    , COUNT(*) AS DuplicateCount

FROM silver.sellers

GROUP BY seller_id

HAVING COUNT(*) > 1;
GO

PRINT 'NULL Analysis';
GO

SELECT

SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS NullSellerID,

SUM(CASE WHEN seller_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS NullZIPCode,

SUM(CASE WHEN seller_city IS NULL THEN 1 ELSE 0 END) AS NullCity,

SUM(CASE WHEN seller_state IS NULL THEN 1 ELSE 0 END) AS NullState

FROM silver.sellers;
GO

PRINT 'Distinct Counts';
GO

SELECT

COUNT(DISTINCT seller_id) AS Sellers,

COUNT(DISTINCT seller_zip_code_prefix) AS ZIPCodes,

COUNT(DISTINCT seller_city) AS Cities,

COUNT(DISTINCT seller_state) AS States

FROM silver.sellers;
GO

PRINT 'State Distribution';
GO

SELECT

      seller_state
    , COUNT(*) AS TotalSellers

FROM silver.sellers

GROUP BY seller_state

ORDER BY TotalSellers DESC;
GO

PRINT 'Top 20 Cities';
GO

SELECT TOP (20)

      seller_city
    , COUNT(*) AS TotalSellers

FROM silver.sellers

GROUP BY seller_city

ORDER BY TotalSellers DESC;
GO

PRINT 'ZIP Code Statistics';
GO

SELECT

MIN(seller_zip_code_prefix) AS MinimumZIPCode,

MAX(seller_zip_code_prefix) AS MaximumZIPCode,

AVG(CAST(seller_zip_code_prefix AS FLOAT)) AS AverageZIPCode

FROM silver.sellers;
GO

PRINT 'Sample Records';
GO

SELECT TOP (20)
*
FROM silver.sellers;
GO

PRINT '============================================================';
PRINT 'Silver Sellers Loaded Successfully';
PRINT '============================================================';
GO