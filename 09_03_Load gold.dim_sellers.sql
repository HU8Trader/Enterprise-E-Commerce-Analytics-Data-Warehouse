/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 09_Load_Gold_Data.sql
Section           : 3 - Load gold.dim_sellers
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Loads Seller Dimension from Silver Layer.

Business Rules
--------------
• Full Refresh
• SellerKey generated automatically (IDENTITY)
• SellerID retained as Business Key
• One row per seller
• Source data already cleaned in Silver Layer

Source
------
silver.sellers

Target
------
gold.dim_sellers

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'Loading Gold Dimension : dim_sellers';
PRINT '============================================================';
GO

/*==============================================================================
DELETE EXISTING DATA
==============================================================================*/

DELETE FROM gold.dim_sellers;
GO

/*==============================================================================
LOAD DIMENSION
==============================================================================*/

INSERT INTO gold.dim_sellers
(
      SellerID
    , SellerZipCodePrefix
    , SellerCity
    , SellerState
)
SELECT
      seller_id
    , seller_zip_code_prefix
    , seller_city
    , seller_state
FROM silver.sellers;
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating gold.dim_sellers';
GO

SELECT
    COUNT(*) AS TotalSellers
FROM gold.dim_sellers;
GO

SELECT TOP (10)
      SellerKey
    , SellerID
    , SellerZipCodePrefix
    , SellerCity
    , SellerState
FROM gold.dim_sellers
ORDER BY SellerKey;
GO

PRINT '============================================================';
PRINT 'gold.dim_sellers loaded successfully.';
PRINT '============================================================';
GO