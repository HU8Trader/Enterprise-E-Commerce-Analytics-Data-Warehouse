USE EcommerceDW;
GO

PRINT 'Loading gold.fact_sales';
GO

DELETE FROM gold.fact_sales;
GO

INSERT INTO gold.fact_sales
(
      CustomerKey
    , ProductKey
    , SellerKey
    , OrderDateKey
    , DeliveryDateKey
    , OrderID
    , OrderItemID
    , Quantity
    , UnitPrice
    , FreightValue
    , OrderStatus
)

SELECT

      dc.CustomerKey

    , dp.ProductKey

    , ds.SellerKey

    , dd1.DateKey

    , dd2.DateKey

    , o.order_id

    , TRY_CONVERT(INT,oi.order_item_id)

    , 1

    , oi.price

    , oi.freight_value

    , o.order_status

FROM silver.orders o

INNER JOIN silver.order_items oi
ON o.order_id=oi.order_id

INNER JOIN gold.dim_customers dc
ON o.customer_id=dc.CustomerID

INNER JOIN gold.dim_products dp
ON oi.product_id=dp.ProductID

INNER JOIN gold.dim_sellers ds
ON oi.seller_id=ds.SellerID

INNER JOIN gold.dim_date dd1
ON CAST(o.order_purchase_timestamp AS DATE)=dd1.FullDate

LEFT JOIN gold.dim_date dd2
ON CAST(o.order_delivered_customer_date AS DATE)=dd2.FullDate;
GO


