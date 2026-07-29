/*==============================================================================
Validation
==============================================================================*/
USE EcommerceDW;
GO 

PRINT 'Validating gold.fact_reviews';
GO

SELECT
      COLUMN_NAME
    , DATA_TYPE
    , CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA='gold'
AND TABLE_NAME='fact_reviews'
ORDER BY ORDINAL_POSITION;
GO

PRINT '============================================================';
PRINT 'gold.fact_reviews created successfully.';
PRINT '============================================================';
GO