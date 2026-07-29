/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 02 - Load silver.orders
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads clean order transaction data from Bronze to Silver.

Transformation Rules

• Remove leading/trailing spaces
• Convert blank strings to NULL
• Standardize order_status
• Safe datatype conversion using TRY_CONVERT()
• Remove duplicate Order IDs
• Preserve NULL values
• No business calculations

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Loading Silver Layer : Orders';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TABLE
==============================================================================*/

DELETE FROM silver.orders;
GO

/*==============================================================================
LOAD DATA
==============================================================================*/

;WITH Orders_CTE
AS
(
    SELECT

        order_id =
            NULLIF(TRIM(order_id),''),

        customer_id =
            NULLIF(TRIM(customer_id),''),

        order_status =
            UPPER(NULLIF(TRIM(order_status),'')),

        order_purchase_timestamp =
            TRY_CONVERT(DATETIME2(0),order_purchase_timestamp),

        order_approved_at =
            TRY_CONVERT(DATETIME2(0),order_approved_at),

        order_delivered_carrier_date =
            TRY_CONVERT(DATETIME2(0),order_delivered_carrier_date),

        order_delivered_customer_date =
            TRY_CONVERT(DATETIME2(0),order_delivered_customer_date),

        order_estimated_delivery_date =
            TRY_CONVERT(DATETIME2(0),order_estimated_delivery_date),

        RN =
        ROW_NUMBER()
        OVER
        (
            PARTITION BY order_id
            ORDER BY order_purchase_timestamp
        )

    FROM bronze.orders
)

INSERT INTO silver.orders
(
      order_id
    , customer_id
    , order_status
    , order_purchase_timestamp
    , order_approved_at
    , order_delivered_carrier_date
    , order_delivered_customer_date
    , order_estimated_delivery_date
)

SELECT

      order_id
    , customer_id
    , order_status
    , order_purchase_timestamp
    , order_approved_at
    , order_delivered_carrier_date
    , order_delivered_customer_date
    , order_estimated_delivery_date

FROM Orders_CTE

WHERE RN = 1;
GO

PRINT 'Orders loaded successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Row Count';
GO

SELECT
COUNT(*) AS TotalRows
FROM silver.orders;
GO

PRINT 'Duplicate Orders';
GO

SELECT

order_id,
COUNT(*) DuplicateCount

FROM silver.orders

GROUP BY order_id

HAVING COUNT(*)>1;
GO

PRINT 'NULL Analysis';
GO

SELECT

SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS NullOrderID,

SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS NullCustomerID,

SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS NullStatus,

SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS NullPurchaseDate,

SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS NullApprovedDate,

SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS NullCarrierDate,

SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS NullDeliveredDate,

SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS NullEstimatedDate

FROM silver.orders;
GO

PRINT 'Order Status Distribution';
GO

SELECT

order_status,

COUNT(*) AS TotalOrders

FROM silver.orders

GROUP BY order_status

ORDER BY TotalOrders DESC;
GO

PRINT 'Date Range';
GO

SELECT

MIN(order_purchase_timestamp) AS FirstOrder,

MAX(order_purchase_timestamp) AS LastOrder,

MIN(order_estimated_delivery_date) AS FirstEstimatedDelivery,

MAX(order_estimated_delivery_date) AS LastEstimatedDelivery

FROM silver.orders;
GO

PRINT 'Sample Records';
GO

SELECT TOP (20)
*
FROM silver.orders;
GO

PRINT '============================================================';
PRINT 'Silver Orders Loaded Successfully';
PRINT '============================================================';
GO