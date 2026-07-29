/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Cleaned Layer)
Script Name       : 06_Create_Silver_Tables.sql
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Silver Layer stores cleaned, standardized and validated data.

Silver Layer Standards

✓ Correct SQL Server Data Types
✓ Primary Keys
✓ Standardized Columns
✓ Trimmed Text
✓ NULL Handling
✓ Duplicate Removal
✓ Data Type Conversion
✓ Business Ready

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

PRINT '==========================================================';
PRINT 'Creating Silver Layer Tables';
PRINT '==========================================================';
GO

IF OBJECT_ID('silver.customers','U') IS NOT NULL
DROP TABLE silver.customers;
GO

CREATE TABLE silver.customers
(
    customer_id                 CHAR(32)        NOT NULL,
    customer_unique_id          CHAR(32)        NOT NULL,
    customer_zip_code_prefix    INT             NULL,
    customer_city               NVARCHAR(100)   NULL,
    customer_state              CHAR(2)         NULL,

    CONSTRAINT PK_silver_customers
    PRIMARY KEY(customer_id)
);
GO

IF OBJECT_ID('silver.orders','U') IS NOT NULL
DROP TABLE silver.orders;
GO

CREATE TABLE silver.orders
(
    order_id                            CHAR(32)        NOT NULL,
    customer_id                         CHAR(32)        NOT NULL,

    order_status                        NVARCHAR(20)    NULL,

    order_purchase_timestamp            DATETIME2(0)    NULL,
    order_approved_at                   DATETIME2(0)    NULL,

    order_delivered_carrier_date        DATETIME2(0)    NULL,

    order_delivered_customer_date       DATETIME2(0)    NULL,

    order_estimated_delivery_date       DATETIME2(0)    NULL,

    CONSTRAINT PK_silver_orders
    PRIMARY KEY(order_id)
);
GO

IF OBJECT_ID('silver.order_items','U') IS NOT NULL
DROP TABLE silver.order_items;
GO

CREATE TABLE silver.order_items
(
    order_id                CHAR(32)        NOT NULL,

    order_item_id           INT             NOT NULL,

    product_id              CHAR(32)        NOT NULL,

    seller_id               CHAR(32)        NOT NULL,

    shipping_limit_date     DATETIME2(0)    NULL,

    price                   DECIMAL(10,2)   NULL,

    freight_value           DECIMAL(10,2)   NULL,

    CONSTRAINT PK_silver_order_items
    PRIMARY KEY(order_id,order_item_id)
);
GO

IF OBJECT_ID('silver.order_payments','U') IS NOT NULL
DROP TABLE silver.order_payments;
GO

CREATE TABLE silver.order_payments
(
    order_id                    CHAR(32)        NOT NULL,

    payment_sequential          TINYINT         NOT NULL,

    payment_type                NVARCHAR(30)    NULL,

    payment_installments        TINYINT         NULL,

    payment_value               DECIMAL(10,2)   NULL,

    CONSTRAINT PK_silver_order_payments
    PRIMARY KEY(order_id,payment_sequential)
);
GO

IF OBJECT_ID('silver.order_reviews','U') IS NOT NULL
DROP TABLE silver.order_reviews;
GO

CREATE TABLE silver.order_reviews
(
    review_id                   CHAR(32)            NOT NULL,

    order_id                    CHAR(32)            NOT NULL,

    review_score                TINYINT             NULL,

    review_comment_title        NVARCHAR(255)       NULL,

    review_comment_message      NVARCHAR(MAX)       NULL,

    review_creation_date        DATETIME2(0)        NULL,

    review_answer_timestamp     DATETIME2(0)        NULL,

    CONSTRAINT PK_silver_order_reviews
    PRIMARY KEY(review_id)
);
GO

IF OBJECT_ID('silver.products','U') IS NOT NULL
DROP TABLE silver.products;
GO

CREATE TABLE silver.products
(
    product_id                      CHAR(32)        NOT NULL,

    product_category_name           NVARCHAR(100)   NULL,

    product_name_lenght             SMALLINT        NULL,

    product_description_lenght      SMALLINT        NULL,

    product_photos_qty              SMALLINT        NULL,

    product_weight_g                DECIMAL(10,2)   NULL,

    product_length_cm               DECIMAL(10,2)   NULL,

    product_height_cm               DECIMAL(10,2)   NULL,

    product_width_cm                DECIMAL(10,2)   NULL,

    CONSTRAINT PK_silver_products
    PRIMARY KEY(product_id)
);
GO

IF OBJECT_ID('silver.sellers','U') IS NOT NULL
DROP TABLE silver.sellers;
GO

CREATE TABLE silver.sellers
(
    seller_id                   CHAR(32)        NOT NULL,

    seller_zip_code_prefix      INT             NULL,

    seller_city                 NVARCHAR(100)   NULL,

    seller_state                CHAR(2)         NULL,

    CONSTRAINT PK_silver_sellers
    PRIMARY KEY(seller_id)
);
GO

IF OBJECT_ID('silver.sellers','U') IS NOT NULL
DROP TABLE silver.sellers;
GO

CREATE TABLE silver.sellers
(
    seller_id                   CHAR(32)        NOT NULL,

    seller_zip_code_prefix      INT             NULL,

    seller_city                 NVARCHAR(100)   NULL,

    seller_state                CHAR(2)         NULL,

    CONSTRAINT PK_silver_sellers
    PRIMARY KEY(seller_id)
);
GO

IF OBJECT_ID('silver.geolocation','U') IS NOT NULL
DROP TABLE silver.geolocation;
GO

CREATE TABLE silver.geolocation
(
    geolocation_zip_code_prefix     CHAR(5)         NOT NULL,

    geolocation_lat                 DECIMAL(18,15)  NULL,

    geolocation_lng                 DECIMAL(18,15)  NULL,

    geolocation_city                NVARCHAR(100)   NULL,

    geolocation_state               CHAR(2)         NULL
);
GO

