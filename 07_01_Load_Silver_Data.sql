/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 01 - Load silver.customers
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads customer master data from Bronze into Silver.

Transformation Rules

• Remove duplicate customers
• Trim leading/trailing spaces
• Convert blank values to NULL
• Standardize state names to uppercase
• Standardize city names
• Safe datatype conversion
• No business calculations

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '===========================================================';
PRINT 'Loading Silver Layer : Customers';
PRINT '===========================================================';
GO

-------------------------------------------------------------
-- Remove Existing Data
-------------------------------------------------------------

DELETE FROM silver.customers;
GO

-------------------------------------------------------------
-- Load Clean Customer Data
-------------------------------------------------------------

;WITH Customer_CTE
AS
(
    SELECT

        customer_id =
            NULLIF(TRIM(customer_id),''),

        customer_unique_id =
            NULLIF(TRIM(customer_unique_id),''),

        customer_zip_code_prefix =
            TRY_CONVERT(INT,customer_zip_code_prefix),

        customer_city =
            NULLIF(UPPER(TRIM(customer_city)),''),

        customer_state =
            NULLIF(UPPER(TRIM(customer_state)),''),

        RN =
            ROW_NUMBER()
            OVER
            (
                PARTITION BY customer_id
                ORDER BY customer_id
            )

    FROM bronze.customers
)

INSERT INTO silver.customers
(
      customer_id
    , customer_unique_id
    , customer_zip_code_prefix
    , customer_city
    , customer_state
)

SELECT

      customer_id
    , customer_unique_id
    , customer_zip_code_prefix
    , customer_city
    , customer_state

FROM Customer_CTE

WHERE RN = 1;
GO

PRINT 'Customers loaded successfully.';
GO

-------------------------------------------------------------
-- Validation
-------------------------------------------------------------

PRINT 'Validation';
GO

SELECT
    COUNT(*) AS TotalRows
FROM silver.customers;
GO

SELECT
    COUNT(DISTINCT customer_id) AS DistinctCustomers
FROM silver.customers;
GO

SELECT
      SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS NullCustomerID
    , SUM(CASE WHEN customer_unique_id IS NULL THEN 1 ELSE 0 END) AS NullUniqueCustomerID
    , SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END) AS NullCity
    , SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END) AS NullState
FROM silver.customers;
GO

SELECT TOP (20)
*
FROM silver.customers;
GO

PRINT '===========================================================';
PRINT 'Silver Customers Loaded Successfully';
PRINT '===========================================================';
GO