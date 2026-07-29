/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 08_Create_Gold_Tables.sql
Section           : 4 - Create gold.dim_date
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the Date Dimension.

Business Purpose
----------------
• Stores one record per calendar date.
• Used by all Fact tables.
• Supports Year, Quarter, Month, Week, and Day analysis.
• Eliminates repetitive date calculations in Power BI.

Source
------
Generated using SQL Server.

====================================================================================================
*/
USE EcommerceDW;
GO

PRINT '============================================================';
PRINT 'Creating Gold Dimension : dim_date';
PRINT '============================================================';
GO

/*==============================================================================
DROP TABLE
==============================================================================*/

IF OBJECT_ID('gold.dim_date','U') IS NOT NULL
BEGIN
    DROP TABLE gold.dim_date;
END;
GO

/*==============================================================================
CREATE TABLE
==============================================================================*/

CREATE TABLE gold.dim_date
(
    ----------------------------------------------------------------------------
    -- Surrogate / Smart Key
    ----------------------------------------------------------------------------

    DateKey                 INT             NOT NULL,

    ----------------------------------------------------------------------------
    -- Date
    ----------------------------------------------------------------------------

    FullDate                DATE            NOT NULL,

    ----------------------------------------------------------------------------
    -- Calendar Attributes
    ----------------------------------------------------------------------------

    CalendarYear            SMALLINT        NOT NULL,

    CalendarQuarter         TINYINT         NOT NULL,

    QuarterName             VARCHAR(2)      NOT NULL,

    MonthNumber             TINYINT         NOT NULL,

    MonthName               VARCHAR(20)     NOT NULL,

    MonthShortName          CHAR(3)         NOT NULL,

    WeekNumber              TINYINT         NOT NULL,

    DayNumber               TINYINT         NOT NULL,

    DayName                 VARCHAR(20)     NOT NULL,

    DayShortName            CHAR(3)         NOT NULL,

    DayOfYear               SMALLINT        NOT NULL,

    IsWeekend               BIT             NOT NULL,

    ----------------------------------------------------------------------------
    -- Constraints
    ----------------------------------------------------------------------------

    CONSTRAINT PK_dim_date
        PRIMARY KEY CLUSTERED (DateKey)
);
GO

PRINT 'gold.dim_date created successfully.';
GO

/*==============================================================================
INDEXES
==============================================================================*/

CREATE NONCLUSTERED INDEX IX_dim_date_Year
ON gold.dim_date(CalendarYear);
GO

CREATE NONCLUSTERED INDEX IX_dim_date_Month
ON gold.dim_date(MonthNumber);
GO

CREATE NONCLUSTERED INDEX IX_dim_date_Quarter
ON gold.dim_date(CalendarQuarter);
GO

CREATE NONCLUSTERED INDEX IX_dim_date_FullDate
ON gold.dim_date(FullDate);
GO

PRINT 'Indexes created successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating gold.dim_date';
GO

SELECT
      COLUMN_NAME
    , DATA_TYPE
    , CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'gold'
AND TABLE_NAME = 'dim_date'
ORDER BY ORDINAL_POSITION;
GO

PRINT '============================================================';
PRINT 'gold.dim_date created successfully.';
PRINT '============================================================';
GO