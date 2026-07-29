/*==============================================================================
Indexes
==============================================================================*/
USE EcommerceDW;
GO 

CREATE NONCLUSTERED INDEX IX_fact_reviews_OrderID
ON gold.fact_reviews(OrderID);
GO

CREATE NONCLUSTERED INDEX IX_fact_reviews_ReviewID
ON gold.fact_reviews(ReviewID);
GO

CREATE NONCLUSTERED INDEX IX_fact_reviews_Customer
ON gold.fact_reviews(CustomerKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_reviews_OrderDate
ON gold.fact_reviews(OrderDateKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_reviews_ReviewDate
ON gold.fact_reviews(ReviewDateKey);
GO

CREATE NONCLUSTERED INDEX IX_fact_reviews_ReviewScore
ON gold.fact_reviews(ReviewScore);
GO

PRINT 'Indexes created successfully.';
GO