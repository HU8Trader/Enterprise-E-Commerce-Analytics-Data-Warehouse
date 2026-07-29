/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 05 - Load silver.order_reviews
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads clean Order Reviews data from Bronze into Silver.

Transformation Rules

• Trim leading/trailing spaces
• Convert blank strings to NULL
• Safe datatype conversion using TRY_CONVERT()
• Standardize review text
• Remove duplicate reviews
• No sentiment analysis
• No business transformations

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Loading Silver Layer : Order Reviews';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TABLE
==============================================================================*/

TRUNCATE TABLE silver.order_reviews;
GO

/*==============================================================================
LOAD DATA
==============================================================================*/

;WITH Reviews_CTE AS
(
    SELECT

        review_id =
            NULLIF(TRIM(review_id),''),

        order_id =
            NULLIF(TRIM(order_id),''),

        review_score =
            TRY_CONVERT(TINYINT,review_score),

        review_comment_title =
            NULLIF(TRIM(review_comment_title),''),

        review_comment_message =
            NULLIF(TRIM(review_comment_message),''),

        review_creation_date =
            TRY_CONVERT(DATETIME2(0),review_creation_date),

        review_answer_timestamp =
            TRY_CONVERT(DATETIME2(0),review_answer_timestamp),

        RN =
        ROW_NUMBER()
        OVER
        (
            PARTITION BY
                review_id
            ORDER BY
                review_creation_date
        )

    FROM bronze.order_reviews
)

INSERT INTO silver.order_reviews
(
      review_id
    , order_id
    , review_score
    , review_comment_title
    , review_comment_message
    , review_creation_date
    , review_answer_timestamp
)

SELECT

      review_id
    , order_id
    , review_score
    , review_comment_title
    , review_comment_message
    , review_creation_date
    , review_answer_timestamp

FROM Reviews_CTE

WHERE RN = 1;
GO

PRINT 'Order Reviews loaded successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Row Count';
GO

SELECT
COUNT(*) AS TotalRows
FROM silver.order_reviews;
GO

PRINT 'Duplicate Check';
GO

SELECT

review_id,
COUNT(*) AS DuplicateCount

FROM silver.order_reviews

GROUP BY review_id

HAVING COUNT(*) > 1;
GO

PRINT 'NULL Analysis';
GO

SELECT

SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS NullReviewID,

SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS NullOrderID,

SUM(CASE WHEN review_score IS NULL THEN 1 ELSE 0 END) AS NullReviewScore,

SUM(CASE WHEN review_comment_title IS NULL THEN 1 ELSE 0 END) AS NullReviewTitle,

SUM(CASE WHEN review_comment_message IS NULL THEN 1 ELSE 0 END) AS NullReviewMessage,

SUM(CASE WHEN review_creation_date IS NULL THEN 1 ELSE 0 END) AS NullCreationDate,

SUM(CASE WHEN review_answer_timestamp IS NULL THEN 1 ELSE 0 END) AS NullAnswerTimestamp

FROM silver.order_reviews;
GO

PRINT 'Review Score Distribution';
GO

SELECT

review_score,
COUNT(*) AS TotalReviews

FROM silver.order_reviews

GROUP BY review_score

ORDER BY review_score;
GO

PRINT 'Date Range';
GO

SELECT

MIN(review_creation_date) AS FirstReview,

MAX(review_creation_date) AS LastReview,

MIN(review_answer_timestamp) AS FirstAnswer,

MAX(review_answer_timestamp) AS LastAnswer

FROM silver.order_reviews;
GO

PRINT 'Distinct Counts';
GO

SELECT

COUNT(DISTINCT review_id) AS Reviews,

COUNT(DISTINCT order_id) AS Orders,

COUNT(DISTINCT review_score) AS Scores

FROM silver.order_reviews;
GO

PRINT 'Sample Records';
GO

SELECT TOP (20)
*
FROM silver.order_reviews;
GO

PRINT '============================================================';
PRINT 'Silver Order Reviews Loaded Successfully';
PRINT '============================================================';
GO