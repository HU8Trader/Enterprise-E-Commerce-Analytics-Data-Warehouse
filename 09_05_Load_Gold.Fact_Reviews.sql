USE EcommerceDW;
GO

PRINT 'Loading gold.fact_reviews';
GO

DELETE FROM gold.fact_reviews;
GO

INSERT INTO gold.fact_reviews
(
      CustomerKey
    , OrderDateKey
    , ReviewDateKey
    , ReviewID
    , OrderID
    , ReviewScore
    , ReviewTitle
    , ReviewComment
    , ReviewAnsweredDate
)

SELECT

      dc.CustomerKey

    , od.DateKey

    , rd.DateKey

    , r.review_id

    , r.order_id

    , r.review_score

    , r.review_comment_title

    , r.review_comment_message

    , r.review_answer_timestamp

FROM silver.order_reviews r

INNER JOIN silver.orders o
ON r.order_id=o.order_id

INNER JOIN gold.dim_customers dc
ON o.customer_id=dc.CustomerID

INNER JOIN gold.dim_date od
ON CAST(o.order_purchase_timestamp AS DATE)=od.FullDate

LEFT JOIN gold.dim_date rd
ON CAST(r.review_creation_date AS DATE)=rd.FullDate;
GO