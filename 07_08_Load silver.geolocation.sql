/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Silver (Clean Layer)
Script Name       : 07_Load_Silver_Data.sql
Section           : 08 - Load silver.geolocation
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition

====================================================================================================
DESCRIPTION
====================================================================================================

Loads clean Geolocation data from Bronze into Silver.

Transformation Rules

• Trim leading/trailing spaces
• Convert blank values to NULL
• Safe datatype conversion using TRY_CONVERT()
• Standardize city names
• Standardize state codes
• Preserve ZIP code values
• Remove duplicate geolocations
• No business transformations

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Loading Silver Layer : Geolocation';
PRINT '============================================================';
GO

/*==============================================================================
TRUNCATE TABLE
==============================================================================*/

TRUNCATE TABLE silver.geolocation;
GO

/*==============================================================================
LOAD DATA
==============================================================================*/

;WITH Geolocation_CTE AS
(
    SELECT

        geolocation_zip_code_prefix =
            TRY_CONVERT(INT,geolocation_zip_code_prefix),

        geolocation_lat =
            TRY_CONVERT(DECIMAL(18,15),geolocation_lat),

        geolocation_lng =
            TRY_CONVERT(DECIMAL(18,15),geolocation_lng),

        geolocation_city =
            LOWER(NULLIF(TRIM(geolocation_city),'')),

        geolocation_state =
            UPPER(NULLIF(TRIM(geolocation_state),'')),

        RN =
        ROW_NUMBER()
        OVER
        (
            PARTITION BY
                  TRY_CONVERT(INT,geolocation_zip_code_prefix)
                , TRY_CONVERT(DECIMAL(18,15),geolocation_lat)
                , TRY_CONVERT(DECIMAL(18,15),geolocation_lng)
                , LOWER(NULLIF(TRIM(geolocation_city),''))
                , UPPER(NULLIF(TRIM(geolocation_state),''))
            ORDER BY
                geolocation_zip_code_prefix
        )

    FROM bronze.geolocation
)

INSERT INTO silver.geolocation
(
      geolocation_zip_code_prefix
    , geolocation_lat
    , geolocation_lng
    , geolocation_city
    , geolocation_state
)

SELECT

      geolocation_zip_code_prefix
    , geolocation_lat
    , geolocation_lng
    , geolocation_city
    , geolocation_state

FROM Geolocation_CTE

WHERE RN = 1;
GO

PRINT 'Geolocation loaded successfully.';
GO

/*==============================================================================
VALIDATION
==============================================================================*/

PRINT 'Row Count';
GO

SELECT
COUNT(*) AS TotalRows
FROM silver.geolocation;
GO

PRINT 'Duplicate Check';
GO

SELECT

      geolocation_zip_code_prefix
    , geolocation_lat
    , geolocation_lng
    , geolocation_city
    , geolocation_state
    , COUNT(*) AS DuplicateCount

FROM silver.geolocation

GROUP BY

      geolocation_zip_code_prefix
    , geolocation_lat
    , geolocation_lng
    , geolocation_city
    , geolocation_state

HAVING COUNT(*) > 1;
GO

PRINT 'NULL Analysis';
GO

SELECT

SUM(CASE WHEN geolocation_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS NullZIPCode,

SUM(CASE WHEN geolocation_lat IS NULL THEN 1 ELSE 0 END) AS NullLatitude,

SUM(CASE WHEN geolocation_lng IS NULL THEN 1 ELSE 0 END) AS NullLongitude,

SUM(CASE WHEN geolocation_city IS NULL THEN 1 ELSE 0 END) AS NullCity,

SUM(CASE WHEN geolocation_state IS NULL THEN 1 ELSE 0 END) AS NullState

FROM silver.geolocation;
GO

PRINT 'Distinct Counts';
GO

SELECT

COUNT(DISTINCT geolocation_zip_code_prefix) AS ZIPCodes,

COUNT(DISTINCT geolocation_city) AS Cities,

COUNT(DISTINCT geolocation_state) AS States

FROM silver.geolocation;
GO

PRINT 'Coordinate Statistics';
GO

SELECT

MIN(geolocation_lat) AS MinimumLatitude,
MAX(geolocation_lat) AS MaximumLatitude,
AVG(geolocation_lat) AS AverageLatitude,

MIN(geolocation_lng) AS MinimumLongitude,
MAX(geolocation_lng) AS MaximumLongitude,
AVG(geolocation_lng) AS AverageLongitude

FROM silver.geolocation;
GO

PRINT 'Top 20 Cities';
GO

SELECT TOP (20)

      geolocation_city
    , COUNT(*) AS TotalLocations

FROM silver.geolocation

GROUP BY geolocation_city

ORDER BY TotalLocations DESC;
GO

PRINT 'State Distribution';
GO

SELECT

      geolocation_state
    , COUNT(*) AS TotalLocations

FROM silver.geolocation

GROUP BY geolocation_state

ORDER BY TotalLocations DESC;
GO

PRINT 'Sample Records';
GO

SELECT TOP (20)
*
FROM silver.geolocation;
GO

PRINT '============================================================';
PRINT 'Silver Geolocation Loaded Successfully';
PRINT '============================================================';
GO