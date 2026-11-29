
/*
================================================================
Create Database and Schemas
================================================================

Script Purpose:
  This script creates a new database named 'Baraa_DW' after checking if it already exists.
  If the database exists, it is deoppped and recreated. Additionally, the script sets up three schemas within the database: ;'bronze', 'silver', and 'gold'.

WARNING:
  Running this script will drop the entire 'Baraa_DW' database if it exists already.
  All data in the database will be permanently deleted. Proceed with caution and ensure you have proper backups before running this script.
*/

USE master;

GO
-- Drop and recreate the 'Baraa_DW' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'Baraa_DW')
BEGIN
  ALTER DATABASE Baraa_DW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE Baraa_DW;
END;
GO

-- Create the 'Baraa_DW' database
CREATE DATABASE Baraa_DW;

USE Baraa_DW;
GO
  
CREATE SCHEMA bronze;
GO
  
CREATE SCHEMA silver;
GO
  
CREATE SCHEMA gold;
GO

