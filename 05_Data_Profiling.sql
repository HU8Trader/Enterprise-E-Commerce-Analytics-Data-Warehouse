/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Bronze
Script Name       : 05_Data_Profiling.sql
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Profiles raw Bronze Layer data.

This script DOES NOT modify any data.

Purpose

• Verify successful data load
• Count records
• Detect NULL values
• Detect duplicates
• Examine distributions
• Prepare for Silver Layer cleansing

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '========================================================';
PRINT 'BRONZE DATA PROFILING';
PRINT '========================================================';
GO

PRINT 'Row Counts';
GO

SELECT 'customers' AS TableName, COUNT(*) AS TotalRows
FROM bronze.customers

UNION ALL

SELECT 'orders', COUNT(*)
FROM bronze.orders

UNION ALL

SELECT 'order_items', COUNT(*)
FROM bronze.order_items

UNION ALL

SELECT 'order_payments', COUNT(*)
FROM bronze.order_payments

UNION ALL

SELECT 'order_reviews', COUNT(*)
FROM bronze.order_reviews

UNION ALL

SELECT 'products', COUNT(*)
FROM bronze.products

UNION ALL

SELECT 'sellers', COUNT(*)
FROM bronze.sellers

UNION ALL

SELECT 'geolocation', COUNT(*)
FROM bronze.geolocation

UNION ALL

SELECT 'category_translation', COUNT(*)
FROM bronze.product_category_name_translation;

GO

PRINT 'Customers Profile';
GO

SELECT

COUNT(*) TotalRows,

COUNT(customer_id) CustomerID,

COUNT(DISTINCT customer_id) DistinctCustomerID,

COUNT(DISTINCT customer_unique_id) DistinctUniqueCustomer,

SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END) NullCity,

SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END) NullState

FROM bronze.customers;

GO
PRINT 'Orders Profile';
GO

SELECT

COUNT(*) TotalOrders,

COUNT(DISTINCT order_id) DistinctOrders,

COUNT(DISTINCT customer_id) DistinctCustomers,

MIN(order_purchase_timestamp) FirstOrder,

MAX(order_purchase_timestamp) LastOrder

FROM bronze.orders;

GO

PRINT 'Order Items Profile';
GO

SELECT

COUNT(*) TotalRows,

COUNT(DISTINCT order_id) Orders,

COUNT(DISTINCT product_id) Products,

COUNT(DISTINCT seller_id) Sellers

FROM bronze.order_items;

GO

PRINT 'Payments Profile';
GO

SELECT

payment_type,

COUNT(*) TotalPayments

FROM bronze.order_payments

GROUP BY payment_type

ORDER BY TotalPayments DESC;

GO

PRINT 'Review Score Distribution';
GO

SELECT

review_score,

COUNT(*) TotalReviews

FROM bronze.order_reviews

GROUP BY review_score

ORDER BY review_score;

GO

PRINT 'Products Profile';
GO

SELECT

COUNT(*) Products,

COUNT(DISTINCT product_category_name) Categories

FROM bronze.products;

GO

PRINT 'Seller Profile';
GO

SELECT

COUNT(*) Sellers,

COUNT(DISTINCT seller_city) Cities,

COUNT(DISTINCT seller_state) States

FROM bronze.sellers;

GO

PRINT 'Geolocation Profile';
GO

SELECT

COUNT(*) Locations,

COUNT(DISTINCT geolocation_zip_code_prefix) ZIPCodes,

COUNT(DISTINCT geolocation_city) Cities,

COUNT(DISTINCT geolocation_state) States

FROM bronze.geolocation;

GO

PRINT 'Duplicate Customer IDs';
GO

SELECT

customer_id,

COUNT(*) DuplicateCount

FROM bronze.customers

GROUP BY customer_id

HAVING COUNT(*) > 1;

GO

PRINT 'Duplicate Orders';
GO

SELECT

order_id,

COUNT(*) DuplicateCount

FROM bronze.orders

GROUP BY order_id

HAVING COUNT(*) > 1;

GO

PRINT 'Null Analysis - Orders';
GO

SELECT

SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS NullOrderID,

SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS NullCustomerID,

SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS NullStatus,

SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS NullPurchaseDate,

SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS NullDeliveredDate

FROM bronze.orders;

GO

PRINT '========================================================';
PRINT 'Bronze Data Profiling Completed Successfully';
PRINT '========================================================';
GO

