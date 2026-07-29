/*
====================================================================================================
SECTION 3
NULL ANALYSIS
====================================================================================================

Purpose
-------
Analyze NULL values in every Bronze table.

Why
----
• Identify missing data
• Estimate data completeness
• Prepare Silver Layer cleansing
• Support business rule implementation

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'SECTION 3 - NULL ANALYSIS';
PRINT '============================================================';
GO

/****************************************************************************************************
bronze.customers
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.customers';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS customer_id
    , SUM(CASE WHEN customer_unique_id IS NULL THEN 1 ELSE 0 END) AS customer_unique_id
    , SUM(CASE WHEN customer_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS customer_zip_code_prefix
    , SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END) AS customer_city
    , SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END) AS customer_state
FROM bronze.customers;
GO

/****************************************************************************************************
bronze.orders
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.orders';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id
    , SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS customer_id
    , SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS order_status
    , SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS order_purchase_timestamp
    , SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS order_approved_at
    , SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS order_delivered_carrier_date
    , SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS order_delivered_customer_date
    , SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS order_estimated_delivery_date
FROM bronze.orders;
GO

/****************************************************************************************************
bronze.order_items
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.order_items';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id
    , SUM(CASE WHEN order_item_id IS NULL THEN 1 ELSE 0 END) AS order_item_id
    , SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS product_id
    , SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS seller_id
    , SUM(CASE WHEN shipping_limit_date IS NULL THEN 1 ELSE 0 END) AS shipping_limit_date
    , SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS price
    , SUM(CASE WHEN freight_value IS NULL THEN 1 ELSE 0 END) AS freight_value
FROM bronze.order_items;
GO

/****************************************************************************************************
bronze.order_payments
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.order_payments';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id
    , SUM(CASE WHEN payment_sequential IS NULL THEN 1 ELSE 0 END) AS payment_sequential
    , SUM(CASE WHEN payment_type IS NULL THEN 1 ELSE 0 END) AS payment_type
    , SUM(CASE WHEN payment_installments IS NULL THEN 1 ELSE 0 END) AS payment_installments
    , SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS payment_value
FROM bronze.order_payments;
GO

/****************************************************************************************************
bronze.order_reviews
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.order_reviews';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS review_id
    , SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id
    , SUM(CASE WHEN review_score IS NULL THEN 1 ELSE 0 END) AS review_score
    , SUM(CASE WHEN review_comment_title IS NULL THEN 1 ELSE 0 END) AS review_comment_title
    , SUM(CASE WHEN review_comment_message IS NULL THEN 1 ELSE 0 END) AS review_comment_message
    , SUM(CASE WHEN review_creation_date IS NULL THEN 1 ELSE 0 END) AS review_creation_date
    , SUM(CASE WHEN review_answer_timestamp IS NULL THEN 1 ELSE 0 END) AS review_answer_timestamp
FROM bronze.order_reviews;
GO

/****************************************************************************************************
bronze.products_dataset
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.products';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS product_id
    , SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS product_category_name
    , SUM(CASE WHEN product_name_lenght IS NULL THEN 1 ELSE 0 END) AS product_name_lenght
    , SUM(CASE WHEN product_description_lenght IS NULL THEN 1 ELSE 0 END) AS product_description_lenght
    , SUM(CASE WHEN product_photos_qty IS NULL THEN 1 ELSE 0 END) AS product_photos_qty
    , SUM(CASE WHEN product_weight_g IS NULL THEN 1 ELSE 0 END) AS product_weight_g
    , SUM(CASE WHEN product_length_cm IS NULL THEN 1 ELSE 0 END) AS product_lenght_cm
    , SUM(CASE WHEN product_height_cm IS NULL THEN 1 ELSE 0 END) AS product_height_cm
    , SUM(CASE WHEN product_width_cm IS NULL THEN 1 ELSE 0 END) AS product_width_cm
FROM bronze.products;
GO

/****************************************************************************************************
bronze.sellers
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.sellers';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS seller_id
    , SUM(CASE WHEN seller_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS seller_zip_code_prefix
    , SUM(CASE WHEN seller_city IS NULL THEN 1 ELSE 0 END) AS seller_city
    , SUM(CASE WHEN seller_state IS NULL THEN 1 ELSE 0 END) AS seller_state
FROM bronze.sellers;
GO

/****************************************************************************************************
bronze.geolocation
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.geolocation';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN geolocation_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS geolocation_zip_code_prefix
    , SUM(CASE WHEN geolocation_lat IS NULL THEN 1 ELSE 0 END) AS geolocation_lat
    , SUM(CASE WHEN geolocation_lng IS NULL THEN 1 ELSE 0 END) AS geolocation_lng
    , SUM(CASE WHEN geolocation_city IS NULL THEN 1 ELSE 0 END) AS geolocation_city
    , SUM(CASE WHEN geolocation_state IS NULL THEN 1 ELSE 0 END) AS geolocation_state
FROM  bronze.geolocation;
GO

/****************************************************************************************************
bronze.product_category_name_translation
****************************************************************************************************/

PRINT 'NULL Analysis : bronze.product_category_name_translation';

SELECT
      COUNT(*) AS TotalRows
    , SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS product_category_name
    , SUM(CASE WHEN product_category_name_english IS NULL THEN 1 ELSE 0 END) AS product_category_name_english
FROM bronze.product_category_name_translation;
GO

PRINT '============================================================';
PRINT 'NULL ANALYSIS COMPLETED';
PRINT '============================================================';
GO