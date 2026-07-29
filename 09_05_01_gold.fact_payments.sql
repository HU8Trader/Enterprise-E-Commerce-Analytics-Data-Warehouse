/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 08_Create_Gold_Tables.sql
Section           : 6 - Create gold.fact_payments
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Payment Fact Table

Grain
-----
One Row = One Payment Transaction

Source
------
silver.order_payments
silver.orders
gold.dim_customers
gold.dim_date

====================================================================================================
*/
USE EcommerceDW;
GO


PRINT '============================================================';
PRINT 'Creating Gold Fact : fact_payments';
PRINT '============================================================';
GO

IF OBJECT_ID('gold.fact_payments','U') IS NOT NULL
DROP TABLE gold.fact_payments;
GO

CREATE TABLE gold.fact_payments
(
    --------------------------------------------------------------------------
    -- Surrogate Key
    --------------------------------------------------------------------------

    PaymentKey BIGINT IDENTITY(1,1) NOT NULL,

    --------------------------------------------------------------------------
    -- Dimension Keys
    --------------------------------------------------------------------------

    CustomerKey INT NOT NULL,

    OrderDateKey INT NOT NULL,

    --------------------------------------------------------------------------
    -- Business Keys
    --------------------------------------------------------------------------

    OrderID NVARCHAR(100) NOT NULL,

    PaymentSequential INT NOT NULL,

    --------------------------------------------------------------------------
    -- Payment Attributes
    --------------------------------------------------------------------------

    PaymentType NVARCHAR(100) NULL,

    PaymentInstallments INT NULL,

    PaymentValue DECIMAL(18,2) NULL,

    --------------------------------------------------------------------------
    -- Constraints
    --------------------------------------------------------------------------

    CONSTRAINT PK_fact_payments
        PRIMARY KEY CLUSTERED (PaymentKey),

    CONSTRAINT FK_fact_payments_Customers
        FOREIGN KEY(CustomerKey)
        REFERENCES gold.dim_customers(CustomerKey),

    CONSTRAINT FK_fact_payments_OrderDate
        FOREIGN KEY(OrderDateKey)
        REFERENCES gold.dim_date(DateKey)
);
GO

PRINT 'gold.fact_payments created successfully.';
GO