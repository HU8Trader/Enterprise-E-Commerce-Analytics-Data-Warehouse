/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 09_Load_Gold_Data.sql
Section           : 1 - Load gold.dim_customers
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Loads the Customer Dimension from the Silver Layer.

Business Rules
--------------
• Full Refresh
• One record per customer
• CustomerKey generated automatically (IDENTITY)
• CustomerID retained as Business Key
• No transformations required
• Source data already cleaned in Silver Layer

Source
------
silver.customers

Target
------
gold.dim_customers

====================================================================================================
*/
use EcommerceDW;
go

PRINT '============================================================';
PRINT 'Loading Gold Dimension : dim_customers';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TARGET TABLE
==============================================================================*/

DELETE FROM gold.dim_customers;
GO

/*==============================================================================
LOAD DIMENSION
==============================================================================*/

INSERT INTO gold.dim_customers
(
      CustomerID
    , CustomerUniqueID
    , ZipCodePrefix
    , CustomerCity
    , CustomerState
)

SELECT

      customer_id
    , customer_unique_id
    , customer_zip_code_prefix
    , customer_city
    , customer_state

FROM silver.customers;

GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating gold.dim_customers';
GO

SELECT
      COUNT(*) AS TotalCustomers
FROM gold.dim_customers;
GO

SELECT TOP (10)
      CustomerKey
    , CustomerID
    , CustomerUniqueID
    , ZipCodePrefix
    , CustomerCity
    , CustomerState
FROM gold.dim_customers
ORDER BY CustomerKey;
GO

PRINT '============================================================';
PRINT 'gold.dim_customers loaded successfully.';
PRINT '============================================================';
GO