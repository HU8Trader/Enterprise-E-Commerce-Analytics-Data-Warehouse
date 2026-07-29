/*
====================================================================================================
SECTION 4
DISTINCT VALUE ANALYSIS
====================================================================================================

Purpose
-------
Analyze unique values in important business columns.

Why
----
• Understand data cardinality
• Identify unique business entities
• Detect unexpected values
• Support data quality assessment
• Prepare Silver Layer transformations

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'SECTION 4 - DISTINCT VALUE ANALYSIS';
PRINT '============================================================';
GO

/****************************************************************************************************
bronze.customers
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.customers';

SELECT
      COUNT(DISTINCT customer_id)               AS DistinctCustomerID
    , COUNT(DISTINCT customer_unique_id)        AS DistinctUniqueCustomerID
    , COUNT(DISTINCT customer_zip_code_prefix)  AS DistinctZipCodes
    , COUNT(DISTINCT customer_city)             AS DistinctCities
    , COUNT(DISTINCT customer_state)            AS DistinctStates
FROM bronze.customers;
GO

/****************************************************************************************************
bronze.orders
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.orders';

SELECT
      COUNT(DISTINCT order_id)                  AS DistinctOrders
    , COUNT(DISTINCT customer_id)               AS DistinctCustomers
    , COUNT(DISTINCT order_status)              AS DistinctOrderStatus
FROM bronze.orders;
GO

/****************************************************************************************************
bronze.order_items
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.order_items';

SELECT
      COUNT(DISTINCT order_id)                  AS DistinctOrders
    , COUNT(DISTINCT product_id)                AS DistinctProducts
    , COUNT(DISTINCT seller_id)                 AS DistinctSellers
    , COUNT(DISTINCT order_item_id)             AS DistinctOrderItemNumbers
FROM bronze.order_items;
GO

/****************************************************************************************************
bronze.order_payments
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.order_payments';

SELECT
      COUNT(DISTINCT order_id)                  AS DistinctOrders
    , COUNT(DISTINCT payment_type)              AS DistinctPaymentTypes
    , COUNT(DISTINCT payment_installments)      AS DistinctInstallments
FROM bronze.order_payments;
GO

/****************************************************************************************************
bronze.order_reviews
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.order_reviews';

SELECT
      COUNT(DISTINCT review_id)                 AS DistinctReviews
    , COUNT(DISTINCT order_id)                  AS DistinctOrders
    , COUNT(DISTINCT review_score)              AS DistinctReviewScores
FROM bronze.order_reviews;
GO

/****************************************************************************************************
bronze.products
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.products';

SELECT
      COUNT(DISTINCT product_id)                AS DistinctProducts
    , COUNT(DISTINCT product_category_name)     AS DistinctCategories
FROM bronze.products;
GO

/****************************************************************************************************
bronze.sellers
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.sellers';

SELECT
      COUNT(DISTINCT seller_id)                 AS DistinctSellers
    , COUNT(DISTINCT seller_zip_code_prefix)    AS DistinctZipCodes
    , COUNT(DISTINCT seller_city)               AS DistinctCities
    , COUNT(DISTINCT seller_state)              AS DistinctStates
FROM bronze.sellers;
GO

/****************************************************************************************************
bronze.geolocation
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.geolocation';

SELECT
      COUNT(DISTINCT geolocation_zip_code_prefix) AS DistinctZipCodes
    , COUNT(DISTINCT geolocation_city)            AS DistinctCities
    , COUNT(DISTINCT geolocation_state)           AS DistinctStates
FROM bronze.geolocation;
GO

/****************************************************************************************************
bronze.product_category_name_translation
****************************************************************************************************/

PRINT 'Distinct Value Analysis : bronze.product_category_name_translation';

SELECT
      COUNT(DISTINCT product_category_name)          AS PortugueseCategories
    , COUNT(DISTINCT product_category_name_english)  AS EnglishCategories
FROM bronze.product_category_name_translation;
GO

PRINT '============================================================';
PRINT 'DISTINCT VALUE ANALYSIS COMPLETED';
PRINT '============================================================';
GO