/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Bronze (Raw Layer)
Script Name       : 03_Create_Bronze_Tables.sql
Version           : 2.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2022
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Bronze Layer stores raw source data exactly as received from the source systems.

Enterprise Bronze Layer Standards

✓ No Primary Keys
✓ No Foreign Keys
✓ No Unique Constraints
✓ No Business Rules
✓ No Data Cleansing
✓ No Transformations
✓ Preserve original source structure
✓ Preserve original column names
✓ One table per source file
✓ Suitable for Full Reloads

====================================================================================================
*/

USE EcommerceDW;
GO
SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO
PRINT '============================================================';
PRINT 'CREATING BRONZE LAYER';
PRINT '============================================================';
GO
/*******************************************************************************************************
SECTION ONE 
CUSTOMERS
********************************************************************************************************/
IF OBJECT_ID('bronze.customers','U') IS NOT NULL
DROP TABLE bronze.customers;
GO
CREATE TABLE bronze.customers
(
customer_id	NVARCHAR(100) NULL
,customer_unique_id NVARCHAR(100) NULL
,customer_zip_code_prefix INT NULL
,customer_city NVARCHAR(100) NULL
,customer_state NVARCHAR(100) NULL
);
GO


/********************************************************************************************************************
SECTION TWO
ORDERS DATASETS
************************************************************************************************************/
IF OBJECT_ID ('bronze.orders','U') IS NOT NULL
DROP TABLE IF EXISTS bronze.orders;
GO

CREATE TABLE bronze.orders
(
    order_id CHAR(32) NULL,
    customer_id CHAR(32) NULL,
    order_status NVARCHAR(30) NULL,
    order_purchase_timestamp DATETIME2 NULL,
    order_approved_at DATETIME2 NULL,
    order_delivered_carrier_date DATETIME2 NULL,
    order_delivered_customer_date DATETIME2 NULL,
    order_estimated_delivery_date DATETIME2 NULL
);
GO

/**********************************************************************************************
SECTION THREE
geolocation_datasets 
********************************************************************************************/

IF OBJECT_ID('bronze.geolocation','U') IS NOT NULL
    DROP TABLE bronze.geolocation;
GO

CREATE TABLE bronze.geolocation
(
    geolocation_zip_code_prefix    VARCHAR(10)      NULL,
    geolocation_lat                DECIMAL(18,15)   NULL,
    geolocation_lng                DECIMAL(18,15)   NULL,
    geolocation_city               NVARCHAR(150)    NULL,
    geolocation_state              NVARCHAR(10)     NULL
);
GO
/***********************************************************************************************
SECTION FOUR
**********************************************************************************************/

IF OBJECT_ID('bronze.order_itemS','U') IS NOT NULL
   DROP TABLE bronze.order_items;
GO
CREATE TABLE bronze.order_items
(
 order_id NVARCHAR(100) NULL,
order_item_id NVARCHAR(100) NULL,
product_id     NVARCHAR(100) NULL,
seller_id      NVARCHAR(100) NULL,
shipping_limit_date    NVARCHAR(100) NULL,
price      NVARCHAR(100) NULL,
freight_value  NVARCHAR(100)
);
GO

/****************************************************************************************************
SECTION FIFTH 
****************************************************************************************************/
IF OBJECT_ID('bronze.order_payments','U') IS NOT NULL
    DROP TABLE bronze.order_payments;
GO
CREATE TABLE bronze.order_payments
(
    order_id NVARCHAR(100) NULL,
    payment_sequential NVARCHAR(100) NULL,
    payment_type    NVARCHAR(100) NULL,
    payment_installments NVARCHAR(100) NULL,
    payment_value       NVARCHAR(100) NULL
);
GO

/*****************************************************************************************************
SECTION SIX
******************************************************************************************************/
IF OBJECT_ID('bronze.order_reviews','U') IS NOT NULL
DROP TABLE bronze.order_reviews;
GO
CREATE TABLE bronze.order_reviews
(
review_id NVARCHAR(100) NULL,
order_id NVARCHAR(100) NULL,
review_score NVARCHAR(100) NULL, 
review_comment_title NVARCHAR(1000) NULL,
review_comment_message NVARCHAR(1000)NULL,
review_creation_date NVARCHAR(100)NULL,
review_answer_timestamp NVARCHAR(100) NULL

);
GO



/*****************************************************************************************************
SECTION SEVEN
******************************************************************************************************/
IF OBJECT_ID('bronze.product_category_name_translation','U') IS NOT NULL
DROP TABLE bronze.product_category_name_translation;
GO
CREATE TABLE bronze.product_category_name_translation
(
product_category_name    NVARCHAR(500) NULL,
product_category_name_english NVARCHAR(500) NULL
);
GO

/*****************************************************************************************************
SECTION EIGHT
******************************************************************************************************/
IF OBJECT_ID('bronze.products','U') IS NOT NULL
DROP TABLE bronze.products;
GO

CREATE TABLE bronze.products
(
    product_id NVARCHAR(100) NULL,
    product_category_name NVARCHAR(100) NULL,
    product_name_lenght NVARCHAR(100) NULL,
    product_description_lenght NVARCHAR(100) NULL,
    product_photos_qty NVARCHAR(100) NULL,
    product_weight_g NVARCHAR(100) NULL,
    product_length_cm NVARCHAR(100) NULL,
    product_height_cm NVARCHAR(100) NULL,
    product_width_cm NVARCHAR(100) NULL
);

/*****************************************************************************************************
SECTION NINGTH
******************************************************************************************************/
IF OBJECT_ID('bronze.sellers','U') IS NOT NULL
DROP TABLE bronze.sellers;
GO
CREATE TABLE bronze.sellers
(
seller_id NVARCHAR(100) NULL,
seller_zip_code_prefix NVARCHAR(100) NULL,
seller_city NVARCHAR(100) NULL,
seller_state NVARCHAR(100) NULL
);
GO
