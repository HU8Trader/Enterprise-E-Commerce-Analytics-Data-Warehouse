/*
===============================================================================
Project      : Enterprise E-Commerce Analytics Data Warehouse
Database     : EcommerceDW
Author       : Himansh Upadhyay
Environment  : Development
SQL Server   : SQL Server 2022

Purpose:
Creates the EcommerceDW database and initializes the Medallion Architecture
(Bronze, Silver, Gold schemas).

Version      : 1.0
===============================================================================
*/

----------------------------------------------------------
-- OPTIONAL RESET DATABASE (Development Only)
----------------------------------------------------------

IF DB_ID('EcommerceDW') IS NOT NULL
BEGIN
    PRINT 'Dropping existing database...';

    ALTER DATABASE EcommerceDW
    SET SINGLE_USER
    WITH ROLLBACK IMMEDIATE;

    DROP DATABASE EcommerceDW;

    PRINT 'Database dropped successfully.';
END
GO

----------------------------------------------------------
-- CREATE DATABASE
----------------------------------------------------------

PRINT 'Creating EcommerceDW database...';

CREATE DATABASE EcommerceDW;
GO

----------------------------------------------------------
-- VERIFY DATABASE
----------------------------------------------------------

PRINT 'Verifying database creation...';

SELECT
    name,
    create_date
FROM sys.databases
WHERE name='EcommerceDW';
GO

----------------------------------------------------------
-- USE DATABASE
----------------------------------------------------------

USE EcommerceDW;
GO

PRINT 'Connected to EcommerceDW.';
GO