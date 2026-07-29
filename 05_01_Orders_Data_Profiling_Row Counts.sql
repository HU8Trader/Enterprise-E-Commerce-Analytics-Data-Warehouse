/*
====================================================================================================
SECTION 1
ROW COUNT ANALYSIS
====================================================================================================

Purpose
-------
Counts the total number of records in every Bronze table.

Why
----
• Verify successful data load
• Compare with source file row counts
• Detect incomplete loads
• Validate ETL execution

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'SECTION 1 - ROW COUNT ANALYSIS';
PRINT '============================================================';
GO

SELECT
      'bronze.customers' AS TableName
    , COUNT(*)           AS TotalRows
FROM bronze.customers

UNION ALL

SELECT
      'bronze.orders'
    , COUNT(*)
FROM bronze.orders

UNION ALL

SELECT
      'bronze.order_items'
    , COUNT(*)
FROM bronze.order_items

UNION ALL

SELECT
      'bronze.order_payments'
    , COUNT(*)
FROM bronze.order_payments

UNION ALL

SELECT
      'bronze.order_reviews'
    , COUNT(*)
FROM bronze.order_reviews

UNION ALL

SELECT
      'bronze.products'
    , COUNT(*)
FROM bronze.products

UNION ALL

SELECT
      'bronze.sellers'
    , COUNT(*)
FROM bronze.sellers

UNION ALL

SELECT
      'bronze.geolocation'
    , COUNT(*)
FROM bronze.geolocation

UNION ALL

SELECT
      'bronze.product_category_name_translation'
    , COUNT(*)
FROM bronze.product_category_name_translation;

GO

PRINT '============================================================';
PRINT 'ROW COUNT ANALYSIS COMPLETED';
PRINT '============================================================';
GO

