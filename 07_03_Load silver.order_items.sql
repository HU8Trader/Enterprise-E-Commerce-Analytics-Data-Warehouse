/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 03 - Load silver.order_items
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads clean Order Items data from Bronze into Silver.

Transformation Rules

• Trim spaces
• Convert blank values to NULL
• Safe datatype conversion using TRY_CONVERT()
• Remove duplicate Order Items
• Standardize IDs
• No business calculations

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Loading Silver Layer : Order Items';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TABLE
==============================================================================*/

DELETE FROM silver.order_items;
GO

/*==============================================================================
LOAD DATA
==============================================================================*/

;WITH OrderItems_CTE AS
(
    SELECT

        order_id =
            NULLIF(TRIM(order_id),''),

        order_item_id =
            TRY_CONVERT(INT,order_item_id),

        product_id =
            NULLIF(TRIM(product_id),''),

        seller_id =
            NULLIF(TRIM(seller_id),''),

        shipping_limit_date =
            TRY_CONVERT(DATETIME2(0),shipping_limit_date),

        price =
            TRY_CONVERT(DECIMAL(10,2),price),

        freight_value =
            TRY_CONVERT(DECIMAL(10,2),freight_value),

        RN =
        ROW_NUMBER()
        OVER
        (
            PARTITION BY
                order_id,
                order_item_id
            ORDER BY
                order_item_id
        )

    FROM bronze.order_items
)

INSERT INTO silver.order_items
(
      order_id
    , order_item_id
    , product_id
    , seller_id
    , shipping_limit_date
    , price
    , freight_value
)

SELECT

      order_id
    , order_item_id
    , product_id
    , seller_id
    , shipping_limit_date
    , price
    , freight_value

FROM OrderItems_CTE

WHERE RN = 1;
GO

PRINT 'Order Items loaded successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Row Count';
GO

SELECT
COUNT(*) AS TotalRows
FROM silver.order_items;
GO

PRINT 'Duplicate Check';
GO

SELECT

order_id,
order_item_id,
COUNT(*) AS DuplicateCount

FROM silver.order_items

GROUP BY
order_id,
order_item_id

HAVING COUNT(*) > 1;
GO

PRINT 'NULL Analysis';
GO

SELECT

SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS NullOrderID,

SUM(CASE WHEN order_item_id IS NULL THEN 1 ELSE 0 END) AS NullOrderItemID,

SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS NullProductID,

SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS NullSellerID,

SUM(CASE WHEN shipping_limit_date IS NULL THEN 1 ELSE 0 END) AS NullShippingLimitDate,

SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS NullPrice,

SUM(CASE WHEN freight_value IS NULL THEN 1 ELSE 0 END) AS NullFreightValue

FROM silver.order_items;
GO

PRINT 'Numeric Statistics';
GO

SELECT

MIN(price) AS MinimumPrice,
MAX(price) AS MaximumPrice,
AVG(price) AS AveragePrice,

MIN(freight_value) AS MinimumFreight,
MAX(freight_value) AS MaximumFreight,
AVG(freight_value) AS AverageFreight

FROM silver.order_items;
GO

PRINT 'Distinct Counts';
GO

SELECT

COUNT(DISTINCT order_id) AS Orders,

COUNT(DISTINCT product_id) AS Products,

COUNT(DISTINCT seller_id) AS Sellers

FROM silver.order_items;
GO

PRINT 'Sample Records';
GO

SELECT TOP (20)
*
FROM silver.order_items;
GO

PRINT '============================================================';
PRINT 'Silver Order Items Loaded Successfully';
PRINT '============================================================';
GO