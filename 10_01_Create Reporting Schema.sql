/*
====================================================================================================
Project Name      : Enterprise E-Commerce Analytics Data Warehouse
Database          : EcommerceDW
Architecture      : Medallion Architecture
Layer             : Reporting
Script Name       : 10_Create_Views.sql
Section           : 1 - Create Reporting Schema
Version           : 1.0

Author            : Himansh Upadhyay
Platform          : Microsoft SQL Server 2025 Enterprise Developer Edition
Environment       : Development

====================================================================================================
DESCRIPTION
====================================================================================================

Creates the Reporting schema.

Purpose
-------
• Store business reporting views
• Separate reporting objects from Gold Layer
• Provide a semantic layer for BI tools
• Simplify Power BI, Tableau, and Excel reporting

Objects Stored
--------------
• Reporting Views
• Analytical Views
• Executive Dashboard Views

====================================================================================================
*/

USE EcommerceDW;
GO

SET NOCOUNT ON;
GO

PRINT '============================================================';
PRINT 'Creating Reporting Schema';
PRINT '============================================================';
GO

/*==============================================================================
CREATE REPORTING SCHEMA
==============================================================================*/

IF NOT EXISTS
(
    SELECT 1
    FROM sys.schemas
    WHERE name = 'reporting'
)
BEGIN

    EXEC ('CREATE SCHEMA reporting');

    PRINT 'Schema [reporting] created successfully.';

END

ELSE
BEGIN

    PRINT 'Schema [reporting] already exists.';

END;
GO

/*==============================================================================
VALIDATION
==============================================================================*/

SELECT
      schema_id
    , name AS SchemaName
FROM sys.schemas
WHERE name = 'reporting';
GO

PRINT '============================================================';
PRINT 'Reporting Schema Ready';
PRINT '============================================================';
GO