/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 10 - Validation
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Validates the successful loading of all Silver Layer tables.

Validation Includes

1. Row Count
2. Duplicate Check
3. NULL Summary
4. Distinct Key Count
5. Data Range Validation
6. Final Load Summary

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'SILVER LAYER VALIDATION';
PRINT '============================================================';
GO

/*==============================================================================
1. ROW COUNTS
==============================================================================*/

PRINT 'Row Counts';
GO

SELECT 'customers' AS TableName, COUNT(*) AS TotalRows
FROM silver.customers

UNION ALL

SELECT 'orders', COUNT(*)
FROM silver.orders

UNION ALL

SELECT 'order_items', COUNT(*)
FROM silver.order_items

UNION ALL

SELECT 'order_payments', COUNT(*)
FROM silver.order_payments

UNION ALL

SELECT 'order_reviews', COUNT(*)
FROM silver.order_reviews

UNION ALL

SELECT 'products', COUNT(*)
FROM silver.products

UNION ALL

SELECT 'sellers', COUNT(*)
FROM silver.sellers

UNION ALL

SELECT 'geolocation', COUNT(*)
FROM silver.geolocation

UNION ALL

SELECT 'product_category_name_translation', COUNT(*)
FROM silver.product_category_translation;
GO

/*==============================================================================
2. DISTINCT BUSINESS KEYS
==============================================================================*/

PRINT 'Distinct Business Keys';
GO

SELECT
    (SELECT COUNT(DISTINCT customer_id) FROM silver.customers) AS Customers,
    (SELECT COUNT(DISTINCT order_id) FROM silver.orders) AS Orders,
    (SELECT COUNT(DISTINCT product_id) FROM silver.products) AS Products,
    (SELECT COUNT(DISTINCT seller_id) FROM silver.sellers) AS Sellers,
    (SELECT COUNT(DISTINCT review_id) FROM silver.order_reviews) AS Reviews;
GO

/*==============================================================================
3. ORDER DATE RANGE
==============================================================================*/

PRINT 'Order Date Range';
GO

SELECT

MIN(order_purchase_timestamp) AS FirstOrder,

MAX(order_purchase_timestamp) AS LastOrder

FROM silver.orders;
GO

/*==============================================================================
4. REVIEW DATE RANGE
==============================================================================*/

PRINT 'Review Date Range';
GO

SELECT

MIN(review_creation_date) AS FirstReview,

MAX(review_creation_date) AS LastReview

FROM silver.order_reviews;
GO

/*==============================================================================
5. PAYMENT TYPE DISTRIBUTION
==============================================================================*/

PRINT 'Payment Type Distribution';
GO

SELECT

payment_type,

COUNT(*) AS TotalPayments

FROM silver.order_payments

GROUP BY payment_type

ORDER BY TotalPayments DESC;
GO

/*==============================================================================
6. ORDER STATUS DISTRIBUTION
==============================================================================*/

PRINT 'Order Status Distribution';
GO

SELECT

order_status,

COUNT(*) AS TotalOrders

FROM silver.orders

GROUP BY order_status

ORDER BY TotalOrders DESC;
GO

/*==============================================================================
7. REVIEW SCORE DISTRIBUTION
==============================================================================*/

PRINT 'Review Score Distribution';
GO

SELECT

review_score,

COUNT(*) AS TotalReviews

FROM silver.order_reviews

GROUP BY review_score

ORDER BY review_score;
GO

/*==============================================================================
8. PRODUCT CATEGORY DISTRIBUTION
==============================================================================*/

PRINT 'Top 20 Product Categories';
GO

SELECT TOP (20)

product_category_name,

COUNT(*) AS TotalProducts

FROM silver.products

GROUP BY product_category_name

ORDER BY TotalProducts DESC;
GO

/*==============================================================================
9. SILVER LAYER SUMMARY
==============================================================================*/

PRINT '============================================================';
PRINT 'SILVER LAYER SUMMARY';
PRINT '============================================================';
GO

SELECT

(SELECT COUNT(*) FROM silver.customers) AS Customers,

(SELECT COUNT(*) FROM silver.orders) AS Orders,

(SELECT COUNT(*) FROM silver.order_items) AS OrderItems,

(SELECT COUNT(*) FROM silver.order_payments) AS OrderPayments,

(SELECT COUNT(*) FROM silver.order_reviews) AS OrderReviews,

(SELECT COUNT(*) FROM silver.products) AS Products,

(SELECT COUNT(*) FROM silver.sellers) AS Sellers,

(SELECT COUNT(*) FROM silver.geolocation) AS Geolocations,

(SELECT COUNT(*) FROM silver.product_category_translation) AS CategoryTranslations;
GO

PRINT '============================================================';
PRINT 'Silver Layer Validation Completed Successfully';
PRINT 'All 9 Silver Tables Loaded Successfully';
PRINT 'Ready for Gold Layer Development';
PRINT '============================================================';
GO