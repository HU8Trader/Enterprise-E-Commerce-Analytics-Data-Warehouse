/*
====================================================================================================
SECTION 5
DATE ANALYSIS
====================================================================================================

Purpose
-------
Analyze all date columns in Bronze Layer.

Checks Performed
----------------
• Minimum Date
• Maximum Date
• Total Records
• NULL Values
• Date Range
====================================================================================================
*/
USE EcommerceDW;
GO


PRINT '============================================================';
PRINT 'SECTION 5 - DATE ANALYSIS';
PRINT '============================================================';
GO

/****************************************************************************************************
bronze.orders
****************************************************************************************************/

PRINT 'Date Analysis : bronze.orders';

SELECT
    COUNT(*) AS TotalRows,

    MIN(order_purchase_timestamp) AS FirstPurchaseDate,
    MAX(order_purchase_timestamp) AS LastPurchaseDate,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS NullPurchaseDate,

    MIN(order_approved_at) AS FirstApprovalDate,
    MAX(order_approved_at) AS LastApprovalDate,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS NullApprovalDate,

    MIN(order_delivered_carrier_date) AS FirstCarrierDate,
    MAX(order_delivered_carrier_date) AS LastCarrierDate,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS NullCarrierDate,

    MIN(order_delivered_customer_date) AS FirstDeliveredDate,
    MAX(order_delivered_customer_date) AS LastDeliveredDate,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS NullDeliveredDate,

    MIN(order_estimated_delivery_date) AS FirstEstimatedDate,
    MAX(order_estimated_delivery_date) AS LastEstimatedDate,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS NullEstimatedDate

FROM bronze.orders;
GO
/****************************************************************************************************
bronze.order_items
****************************************************************************************************/

PRINT 'Date Analysis : bronze.order_items';

SELECT
    COUNT(*) AS TotalRows,

    MIN(shipping_limit_date) AS FirstShippingLimitDate,
    MAX(shipping_limit_date) AS LastShippingLimitDate,

    SUM(CASE
            WHEN shipping_limit_date IS NULL THEN 1
            ELSE 0
        END) AS NullShippingLimitDate

FROM bronze.order_items;
GO

/****************************************************************************************************
bronze.order_reviews
****************************************************************************************************/

PRINT 'Date Analysis : bronze.order_reviews';

SELECT
    COUNT(*) AS TotalRows,

    MIN(review_creation_date) AS FirstReviewDate,
    MAX(review_creation_date) AS LastReviewDate,
    SUM(CASE WHEN review_creation_date IS NULL THEN 1 ELSE 0 END) AS NullReviewCreationDate,

    MIN(review_answer_timestamp) AS FirstAnswerDate,
    MAX(review_answer_timestamp) AS LastAnswerDate,
    SUM(CASE WHEN review_answer_timestamp IS NULL THEN 1 ELSE 0 END) AS NullReviewAnswerDate

FROM bronze.order_reviews;
GO

PRINT '============================================================';
PRINT 'DATE ANALYSIS COMPLETED';
PRINT '============================================================';
GO

