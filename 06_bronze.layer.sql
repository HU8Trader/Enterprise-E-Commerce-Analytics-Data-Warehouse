/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Cleansed & Typed Layer)
Script Name       : 06_Create_Silver_Tables.sql
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the Silver Layer tables used for standardized, typed, and validated data.

Silver Layer Standards

• Strong data types
• Primary Keys
• Foreign Keys
• Standardized column names
• Cleaned business-ready data
• No aggregations
• Supports Gold star schema creation

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

PRINT '============================================================';
PRINT 'CREATING SILVER LAYER';
PRINT '============================================================';
GO

/*==============================================================================
SECTION 1 : CUSTOMERS
==============================================================================*/

DROP TABLE IF EXISTS silver.customers;
GO

CREATE TABLE silver.customers
(
    customer_id              CHAR(32)       NOT NULL,
    customer_unique_id       CHAR(32)       NOT NULL,
    zip_code_prefix          CHAR(5)        NULL,
    customer_city            NVARCHAR(100)  NULL,
    customer_state           CHAR(2)        NULL,

    CONSTRAINT PK_silver_customers
        PRIMARY KEY (customer_id)
);
GO

/*==============================================================================
SECTION 2 : ORDERS
==============================================================================*/

DROP TABLE IF EXISTS silver.orders;
GO

CREATE TABLE silver.orders
(
    order_id                         CHAR(32)       NOT NULL,
    customer_id                      CHAR(32)       NOT NULL,
    order_status                     NVARCHAR(30)   NOT NULL,
    order_purchase_timestamp         DATETIME2(0)   NOT NULL,
    order_approved_at                DATETIME2(0)   NULL,
    order_delivered_carrier_date     DATETIME2(0)   NULL,
    order_delivered_customer_date    DATETIME2(0)   NULL,
    order_estimated_delivery_date    DATETIME2(0)   NULL,

    CONSTRAINT PK_silver_orders
        PRIMARY KEY (order_id),

    CONSTRAINT FK_silver_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES silver.customers(customer_id)
);
GO

/*==============================================================================
SECTION 3 : PRODUCTS
==============================================================================*/

DROP TABLE IF EXISTS silver.products;
GO

CREATE TABLE silver.products
(
    product_id                     CHAR(32)       NOT NULL,
    product_category_name          NVARCHAR(100)  NULL,
    product_name_length            INT            NULL,
    product_description_length     INT            NULL,
    product_photos_qty             INT            NULL,
    product_weight_g               DECIMAL(10,2)  NULL,
    product_length_cm              DECIMAL(10,2)  NULL,
    product_height_cm              DECIMAL(10,2)  NULL,
    product_width_cm               DECIMAL(10,2)  NULL,

    CONSTRAINT PK_silver_products
        PRIMARY KEY (product_id)
);
GO

/*==============================================================================
SECTION 4 : SELLERS
==============================================================================*/

DROP TABLE IF EXISTS silver.sellers;
GO

CREATE TABLE silver.sellers
(
    seller_id               CHAR(32)       NOT NULL,
    seller_zip_code_prefix  CHAR(5)        NULL,
    seller_city             NVARCHAR(100)  NULL,
    seller_state            CHAR(2)        NULL,

    CONSTRAINT PK_silver_sellers
        PRIMARY KEY (seller_id)
);
GO

/*==============================================================================
SECTION 5 : ORDER ITEMS
==============================================================================*/

DROP TABLE IF EXISTS silver.order_items;
GO

CREATE TABLE silver.order_items
(
    order_id                CHAR(32)       NOT NULL,
    order_item_id           INT            NOT NULL,
    product_id              CHAR(32)       NOT NULL,
    seller_id               CHAR(32)       NOT NULL,
    shipping_limit_date     DATETIME2(0)   NULL,
    price                   DECIMAL(10,2)  NOT NULL,
    freight_value           DECIMAL(10,2)  NOT NULL,

    CONSTRAINT PK_silver_order_items
        PRIMARY KEY (order_id, order_item_id),

    CONSTRAINT FK_silver_order_items_orders
        FOREIGN KEY (order_id)
        REFERENCES silver.orders(order_id),

    CONSTRAINT FK_silver_order_items_products
        FOREIGN KEY (product_id)
        REFERENCES silver.products(product_id),

    CONSTRAINT FK_silver_order_items_sellers
        FOREIGN KEY (seller_id)
        REFERENCES silver.sellers(seller_id)
);
GO

/*==============================================================================
SECTION 6 : ORDER PAYMENTS
==============================================================================*/

DROP TABLE IF EXISTS silver.order_payments;
GO

CREATE TABLE silver.order_payments
(
    order_id                CHAR(32)       NOT NULL,
    payment_sequential      INT            NOT NULL,
    payment_type            NVARCHAR(50)   NOT NULL,
    payment_installments    INT            NULL,
    payment_value           DECIMAL(10,2)  NOT NULL,

    CONSTRAINT PK_silver_order_payments
        PRIMARY KEY (order_id, payment_sequential),

    CONSTRAINT FK_silver_order_payments_orders
        FOREIGN KEY (order_id)
        REFERENCES silver.orders(order_id)
);
GO

/*==============================================================================
SECTION 7 : ORDER REVIEWS
==============================================================================*/

DROP TABLE IF EXISTS silver.order_reviews;
GO

CREATE TABLE silver.order_reviews
(
    review_id                   CHAR(32)        NOT NULL,
    order_id                    CHAR(32)        NOT NULL,
    review_score                TINYINT         NOT NULL,
    review_comment_title        NVARCHAR(255)   NULL,
    review_comment_message      NVARCHAR(MAX)   NULL,
    review_creation_date        DATE            NULL,
    review_answer_timestamp     DATETIME2(0)    NULL,

    CONSTRAINT PK_silver_order_reviews
        PRIMARY KEY (review_id),

    CONSTRAINT FK_silver_order_reviews_orders
        FOREIGN KEY (order_id)
        REFERENCES silver.orders(order_id)
);
GO

/*==============================================================================
SECTION 8 : GEOLOCATION
==============================================================================*/

DROP TABLE IF EXISTS silver.geolocation;
GO

CREATE TABLE silver.geolocation
(
    geolocation_zip_code_prefix     CHAR(5)         NOT NULL,
    geolocation_lat                 DECIMAL(10,8)   NOT NULL,
    geolocation_lng                 DECIMAL(11,8)   NOT NULL,
    geolocation_city                NVARCHAR(150)   NULL,
    geolocation_state               CHAR(2)         NULL
);
GO

/*==============================================================================
SECTION 9 : PRODUCT CATEGORY TRANSLATION
==============================================================================*/

DROP TABLE IF EXISTS silver.product_category_translation;
GO

CREATE TABLE silver.product_category_translation
(
    product_category_name             NVARCHAR(100)  NOT NULL,
    product_category_name_english     NVARCHAR(100)  NOT NULL,

    CONSTRAINT PK_silver_product_category_translation
        PRIMARY KEY (product_category_name)
);
GO

PRINT '============================================================';
PRINT 'SILVER LAYER CREATED SUCCESSFULLY';
PRINT '============================================================';
GO

