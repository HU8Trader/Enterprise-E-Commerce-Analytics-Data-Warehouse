/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Gold
Script Name       : 09_Load_Gold_Data.sql
Section           : 4 - Load gold.dim_date
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Loads the Date Dimension.

Business Rules
--------------
• Full Refresh
• Calendar generated automatically
• Date range derived from silver.orders
• One row per calendar date

Source
------
silver.orders

Target
------
gold.dim_date

====================================================================================================
*/
USE EcommerceDW;
GO


PRINT '============================================================';
PRINT 'Loading Gold Dimension : dim_date';
PRINT '============================================================';
GO

/*==============================================================================
DELETE EXISTING DATA
==============================================================================*/

DELETE FROM gold.dim_date;
GO

/*==============================================================================
DECLARE VARIABLES
==============================================================================*/

DECLARE @StartDate DATE;
DECLARE @EndDate   DATE;

SELECT
    @StartDate = MIN(CAST(order_purchase_timestamp AS DATE)),
    @EndDate   = MAX(CAST(order_purchase_timestamp AS DATE))
FROM silver.orders;

PRINT 'Start Date : ' + CONVERT(VARCHAR(20),@StartDate,120);
PRINT 'End Date   : ' + CONVERT(VARCHAR(20),@EndDate,120);

/*==============================================================================
GENERATE CALENDAR
==============================================================================*/

;WITH DateSeries AS
(
    SELECT @StartDate AS CalendarDate

    UNION ALL

    SELECT DATEADD(DAY,1,CalendarDate)

    FROM DateSeries

    WHERE CalendarDate < @EndDate
)

INSERT INTO gold.dim_date
(
      DateKey
    , FullDate
    , CalendarYear
    , CalendarQuarter
    , QuarterName
    , MonthNumber
    , MonthName
    , MonthShortName
    , WeekNumber
    , DayNumber
    , DayName
    , DayShortName
    , DayOfYear
    , IsWeekend
)

SELECT

      YEAR(CalendarDate) * 10000
    + MONTH(CalendarDate) * 100
    + DAY(CalendarDate)                       AS DateKey

    , CalendarDate                           AS FullDate

    , YEAR(CalendarDate)                     AS CalendarYear

    , DATEPART(QUARTER,CalendarDate)         AS CalendarQuarter

    , CONCAT('Q',DATEPART(QUARTER,CalendarDate))
                                             AS QuarterName

    , MONTH(CalendarDate)                    AS MonthNumber

    , DATENAME(MONTH,CalendarDate)           AS MonthName

    , LEFT(DATENAME(MONTH,CalendarDate),3)   AS MonthShortName

    , DATEPART(ISO_WEEK,CalendarDate)        AS WeekNumber

    , DAY(CalendarDate)                      AS DayNumber

    , DATENAME(WEEKDAY,CalendarDate)         AS DayName

    , LEFT(DATENAME(WEEKDAY,CalendarDate),3) AS DayShortName

    , DATEPART(DAYOFYEAR,CalendarDate)       AS DayOfYear

    , CASE
          WHEN DATENAME(WEEKDAY,CalendarDate) IN ('Saturday','Sunday')
          THEN 1
          ELSE 0
      END                                    AS IsWeekend

FROM DateSeries

OPTION (MAXRECURSION 0);
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Validating gold.dim_date';
GO

SELECT
    COUNT(*) AS TotalDates
FROM gold.dim_date;
GO

SELECT TOP (10)
      DateKey
    , FullDate
    , CalendarYear
    , QuarterName
    , MonthName
    , DayName
    , IsWeekend
FROM gold.dim_date
ORDER BY FullDate;
GO

PRINT '============================================================';
PRINT 'gold.dim_date loaded successfully.';
PRINT '============================================================';
GO