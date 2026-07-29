/*==========================================================
    Create Bronze Schema
==========================================================*/
USE EcommerceDW;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.schemas
    WHERE name = 'bronze'
)
BEGIN
    EXEC ('CREATE SCHEMA bronze');
    PRINT 'Schema [bronze] created successfully.';
END
ELSE
BEGIN
    PRINT 'Schema [bronze] already exists.';
END
GO

/*==========================================================
    Create Silver Schema
==========================================================*/

IF NOT EXISTS
(
    SELECT 1
    FROM sys.schemas
    WHERE name = 'silver'
)
BEGIN
    EXEC ('CREATE SCHEMA silver');
    PRINT 'Schema [silver] created successfully.';
END
ELSE
BEGIN
    PRINT 'Schema [silver] already exists.';
END
GO

/*==========================================================
    Create Gold Schema
==========================================================*/

IF NOT EXISTS
(
    SELECT 1
    FROM sys.schemas
    WHERE name = 'gold'
)
BEGIN
    EXEC ('CREATE SCHEMA gold');
    PRINT 'Schema [gold] created successfully.';
END
ELSE
BEGIN
    PRINT 'Schema [gold] already exists.';
END
GO