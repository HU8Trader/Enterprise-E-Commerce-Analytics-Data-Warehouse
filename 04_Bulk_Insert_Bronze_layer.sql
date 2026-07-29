/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Bronze
Script Name       : 04_Load_Bronze_Data.sql
Version           : 1.0

Author            : Himansh Upadhyay

Purpose
-------
Loads raw CSV files into Bronze tables.

Bronze Rules

• Full Reload
• No Transformations
• No Data Cleaning
• No Business Logic
• Load Exactly As Source
====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT 'Loading bronze.customers...';

TRUNCATE TABLE bronze.customers;
GO
BULK INSERT bronze.customers
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\customers_dataset.csv'
WITH
(
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    ROWTERMINATOR='0x0A',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS
);

PRINT 'Customers Loaded';
GO

/***************************************************************************
Section TWO 
Orders CSV File Buld Insert 
**************************************************************************/

TRUNCATE TABLE bronze.orders;
GO
BULK INSERT bronze.orders
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\orders_dataset.csv'
WITH
(
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    ROWTERMINATOR='0x0A',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS
);

PRINT 'Orders Loaded';
GO

/*******************************************************************************************************
SECTION THREE
********************************************************************************************************/
TRUNCATE TABLE bronze.geolocation;
GO

BULK INSERT bronze.geolocation
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\geolocation_dataset.csv'
WITH
(
     FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    ROWTERMINATOR='0x0A',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS,
    MAXERRORS=1000
   
);
GO

/**********************************************************************************************************
SECTION FOUR
************************************************************************************************************/
TRUNCATE TABLE bronze.order_items;
GO
BULK INSERT bronze.order_items
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\order_items_dataset.csv'
WITH 
(
        FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    ROWTERMINATOR='0x0A',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS,
    MAXERRORS=1000
   
);

GO

/**********************************************************************************************************
SECTION fIVE
************************************************************************************************************/
TRUNCATE TABLE bronze.order_payments;
GO
BULK INSERT bronze.order_payments
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\order_payments_dataset.csv'
WITH 
(
        FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    ROWTERMINATOR='0x0A',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS,
    MAXERRORS=1000
   
);

GO

/****************************************************************************************************************
SECTION SIX 
*****************************************************************************************************************/
TRUNCATE TABLE bronze.order_reviews;
GO
BULK INSERT bronze.order_reviews
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\order_reviews_dataset.csv'
WITH 
(         
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS
    
);
GO

/****************************************************************************************************************
SECTION SEVEN
*****************************************************************************************************************/
TRUNCATE TABLE bronze.product_category_name_translation;
GO
BULK INSERT bronze.product_category_name_translation
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\product_category_name_translation.csv'
WITH 
(         
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS
    
);
GO
/****************************************************************************************************************
SECTION EIGHT
*****************************************************************************************************************/

TRUNCATE TABLE bronze.products;
GO
BULK INSERT bronze.products
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\products_dataset.csv'
WITH 
(         
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    ROWTERMINATOR = '0x0A',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS
);
GO

/****************************************************************************************************************
SECTION EIGHT
*****************************************************************************************************************/

TRUNCATE TABLE bronze.sellers;
GO
BULK INSERT bronze.sellers
FROM 'C:\Users\pc\Documents\HiLyst E-Commerce\sellers_dataset.csv'
WITH 
(         
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    ROWTERMINATOR = '0x0A',
    CODEPAGE='65001',
    TABLOCK,
    KEEPNULLS
);
GO

