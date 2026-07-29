USE EcommerceDW;
GO 

CREATE NONCLUSTERED INDEX IX_fact_payments_OrderID
ON gold.fact_payments(OrderID);
GO

CREATE NONCLUSTERED INDEX IX_fact_payments_Customer
ON gold.fact_payments(CustomerKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_payments_Date
ON gold.fact_payments(OrderDateKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_payments_Type
ON gold.fact_payments(PaymentType);
GO

PRINT 'Indexes created successfully.';
GO