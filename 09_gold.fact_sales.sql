USE EcommerceDW;
GO

;WITH
/*==============================================================================
Payment Summary
==============================================================================*/
PaymentSummary AS
(
    SELECT
          op.order_id
        , SUM(op.payment_value) AS TotalPaymentValue
        , SUM(op.payment_installments) AS TotalInstallments
        , COUNT(*) AS PaymentCount
    FROM silver.order_payments op
    GROUP BY op.order_id
),

PrimaryPaymentType AS
(
    SELECT
          order_id
        , payment_type
        , ROW_NUMBER() OVER
        (
            PARTITION BY order_id
            ORDER BY COUNT(*) DESC, payment_type
        ) AS rn
    FROM silver.order_payments
    GROUP BY
          order_id
        , payment_type
),

PaymentCTE AS
(
    SELECT
          ps.order_id
        , ps.TotalPaymentValue
        , ps.TotalInstallments
        , ps.PaymentCount
        , ppt.payment_type AS PrimaryPaymentType
    FROM PaymentSummary ps
    LEFT JOIN PrimaryPaymentType ppt
           ON ps.order_id = ppt.order_id
          AND ppt.rn = 1
),

/*==============================================================================
Review Summary
==============================================================================*/
ReviewSummary AS
(
    SELECT
          order_id
        , MAX(review_score) AS ReviewScore
        , MAX(review_creation_date) AS ReviewCreationDate
        , MAX(review_answer_timestamp) AS ReviewAnswerTimestamp
    FROM silver.order_reviews
    GROUP BY order_id
),

LatestReview AS
(
    SELECT
          order_id
        , review_comment_title
        , review_comment_message
        , ROW_NUMBER() OVER
        (
            PARTITION BY order_id
            ORDER BY
                  review_creation_date DESC,
                  review_answer_timestamp DESC,
                  review_id DESC
        ) AS rn
    FROM silver.order_reviews
),

ReviewCTE AS
(
    SELECT
          rs.order_id
        , rs.ReviewScore
        , lr.review_comment_title
        , lr.review_comment_message
        , rs.ReviewCreationDate
        , rs.ReviewAnswerTimestamp
    FROM ReviewSummary rs
    LEFT JOIN LatestReview lr
           ON rs.order_id = lr.order_id
          AND lr.rn = 1
),

/*==============================================================================
Final Fact Source
==============================================================================*/
FactSource AS
(
    SELECT

          dc.CustomerKey
        , dp.ProductKey
        , ds.SellerKey

        , dd1.DateKey AS OrderDateKey
        , dd2.DateKey AS DeliveryDateKey

        , o.order_id
        , oi.order_item_id

        , CAST(1 AS SMALLINT) AS Quantity

        , oi.price AS UnitPrice
        , oi.freight_value AS FreightValue

        , pay.TotalPaymentValue AS PaymentValue

        , rev.ReviewScore

        , o.order_status

        , pay.PrimaryPaymentType AS PaymentType
        , pay.TotalInstallments AS PaymentInstallments

    FROM silver.orders o

    INNER JOIN silver.order_items oi
            ON o.order_id = oi.order_id

    LEFT JOIN PaymentCTE pay
           ON o.order_id = pay.order_id

    LEFT JOIN ReviewCTE rev
           ON o.order_id = rev.order_id

    INNER JOIN gold.dim_customers dc
            ON o.customer_id = dc.CustomerID

    INNER JOIN gold.dim_products dp
            ON oi.product_id = dp.ProductID

    INNER JOIN gold.dim_sellers ds
            ON oi.seller_id = ds.SellerID

    INNER JOIN gold.dim_date dd1
            ON CAST(o.order_purchase_timestamp AS DATE) = dd1.FullDate

    LEFT JOIN gold.dim_date dd2
           ON CAST(o.order_delivered_customer_date AS DATE) = dd2.FullDate
)

SELECT *
FROM FactSource;
GO

