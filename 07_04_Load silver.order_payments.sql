/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 04 - Load silver.order_payments
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads clean Order Payments data from Bronze into Silver.

Transformation Rules

• Trim leading/trailing spaces
• Convert blank values to NULL
• Safe datatype conversion using TRY_CONVERT()
• Remove duplicate payment records
• Standardize payment_type
• No business calculations
• No aggregations

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Loading Silver Layer : Order Payments';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TABLE
==============================================================================*/

DELETE FROM silver.order_payments;
GO

/*==============================================================================
LOAD DATA
==============================================================================*/

;WITH Payments_CTE AS
(
    SELECT

        order_id =
            NULLIF(TRIM(order_id),''),

        payment_sequential =
            TRY_CONVERT(INT,payment_sequential),

        payment_type =
            LOWER(NULLIF(TRIM(payment_type),'')),

        payment_installments =
            TRY_CONVERT(INT,payment_installments),

        payment_value =
            TRY_CONVERT(DECIMAL(10,2),payment_value),

        RN =
        ROW_NUMBER()
        OVER
        (
            PARTITION BY
                order_id,
                payment_sequential,
                payment_type,
                payment_value
            ORDER BY
                order_id
        )

    FROM bronze.order_payments
)

INSERT INTO silver.order_payments
(
      order_id
    , payment_sequential
    , payment_type
    , payment_installments
    , payment_value
)

SELECT

      order_id
    , payment_sequential
    , payment_type
    , payment_installments
    , payment_value

FROM Payments_CTE

WHERE RN = 1;
GO

PRINT 'Order Payments loaded successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Row Count';
GO

SELECT
COUNT(*) AS TotalRows
FROM silver.order_payments;
GO

PRINT 'Duplicate Check';
GO

SELECT

      order_id
    , payment_sequential
    , payment_type
    , payment_value
    , COUNT(*) AS DuplicateCount

FROM silver.order_payments

GROUP BY

      order_id
    , payment_sequential
    , payment_type
    , payment_value

HAVING COUNT(*) > 1;
GO

PRINT 'NULL Analysis';
GO

SELECT

SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS NullOrderID,

SUM(CASE WHEN payment_sequential IS NULL THEN 1 ELSE 0 END) AS NullPaymentSequential,

SUM(CASE WHEN payment_type IS NULL THEN 1 ELSE 0 END) AS NullPaymentType,

SUM(CASE WHEN payment_installments IS NULL THEN 1 ELSE 0 END) AS NullInstallments,

SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS NullPaymentValue

FROM silver.order_payments;
GO

PRINT 'Payment Type Distribution';
GO

SELECT

payment_type,
COUNT(*) AS TotalPayments

FROM silver.order_payments

GROUP BY payment_type

ORDER BY TotalPayments DESC;
GO

PRINT 'Numeric Statistics';
GO

SELECT

MIN(payment_value) AS MinimumPayment,

MAX(payment_value) AS MaximumPayment,

AVG(payment_value) AS AveragePayment,

MIN(payment_installments) AS MinimumInstallments,

MAX(payment_installments) AS MaximumInstallments,

AVG(payment_installments) AS AverageInstallments

FROM silver.order_payments;
GO

PRINT 'Distinct Counts';
GO

SELECT

COUNT(DISTINCT order_id) AS Orders,

COUNT(DISTINCT payment_type) AS PaymentTypes

FROM silver.order_payments;
GO

PRINT 'Sample Records';
GO

SELECT TOP (20)
*
FROM silver.order_payments;
GO

PRINT '============================================================';
PRINT 'Silver Order Payments Loaded Successfully';
PRINT '============================================================';
GO