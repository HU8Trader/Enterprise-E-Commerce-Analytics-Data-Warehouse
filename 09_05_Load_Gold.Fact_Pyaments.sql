USE EcommerceDW;
GO

PRINT 'Loading gold.fact_payments';
GO

DELETE FROM gold.fact_payments;
GO

INSERT INTO gold.fact_payments
(
      CustomerKey
    , OrderDateKey
    , OrderID
    , PaymentSequential
    , PaymentType
    , PaymentInstallments
    , PaymentValue
)

SELECT

      dc.CustomerKey

    , dd.DateKey

    , o.order_id

    , op.payment_sequential

    , op.payment_type

    , op.payment_installments

    , op.payment_value

FROM silver.order_payments op

INNER JOIN silver.orders o
ON op.order_id=o.order_id

INNER JOIN gold.dim_customers dc
ON o.customer_id=dc.CustomerID

INNER JOIN gold.dim_date dd
ON CAST(o.order_purchase_timestamp AS DATE)=dd.FullDate;
GO