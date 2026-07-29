/*
====================================================================================================
SECTION 2
DUPLICATE ANALYSIS
====================================================================================================

Purpose
-------
Identify duplicate business records in each Bronze table.

Notes
-----
• Bronze Layer does NOT remove duplicates.
• This script only reports duplicate records.
• Duplicate removal is performed in the Silver Layer.

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'SECTION 2 - DUPLICATE ANALYSIS';
PRINT '============================================================';
GO

/****************************************************************************************************
bronze.customers
Business Key : customer_id
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.customers';
GO

SELECT
      customer_id
    , COUNT(*) AS DuplicateCount
FROM bronze.customers
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

/****************************************************************************************************
bronze.orders
Business Key : order_id
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.orders';
GO

SELECT
      order_id
    , COUNT(*) AS DuplicateCount
FROM bronze.orders
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

/****************************************************************************************************
bronze.order_items
Business Key : (order_id, order_item_id)
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.order_items';
GO

SELECT
      order_id
    , order_item_id
    , COUNT(*) AS DuplicateCount
FROM bronze.order_items
GROUP BY
      order_id
    , order_item_id
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

/****************************************************************************************************
bronze.order_payments
Business Key : (order_id, payment_sequential)
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.order_payments';
GO

SELECT
      order_id
    , payment_sequential
    , COUNT(*) AS DuplicateCount
FROM bronze.order_payments
GROUP BY
      order_id
    , payment_sequential
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

/****************************************************************************************************
bronze.order_reviews
Business Key : review_id
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.order_reviews';
GO

SELECT
      review_id
    , COUNT(*) AS DuplicateCount
FROM bronze.order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

/****************************************************************************************************
bronze.products
Business Key : product_id
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.products';
GO

SELECT
      product_id
    , COUNT(*) AS DuplicateCount
FROM bronze.products
GROUP BY product_id
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

/****************************************************************************************************
bronze.sellers
Business Key : seller_id
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.sellers';
GO

SELECT
      seller_id
    , COUNT(*) AS DuplicateCount
FROM bronze.sellers
GROUP BY seller_id
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

/****************************************************************************************************
bronze.geolocation
Business Key :
(zip_code_prefix, latitude, longitude)
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.geolocation';
GO

SELECT
      geolocation_zip_code_prefix
    , geolocation_lat
    , geolocation_lng
    , COUNT(*) AS DuplicateCount
FROM bronze.geolocation
GROUP BY
      geolocation_zip_code_prefix
    , geolocation_lat
    , geolocation_lng
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

/****************************************************************************************************
bronze.product_category_name_translation
Business Key : product_category_name
****************************************************************************************************/

PRINT 'Duplicate Check : bronze.product_category_name_translation';
GO

SELECT
      product_category_name
    , COUNT(*) AS DuplicateCount
FROM bronze.product_category_name_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;
GO

PRINT '============================================================';
PRINT 'DUPLICATE ANALYSIS COMPLETED';
PRINT '============================================================';
GO