/*
Create Database and Schemas

Script Purpose:
	This script creates a new database after checking if it already exists.
	If the database exists, it is dropped and recreated. Additionally, the script set up three schemas
	within the database: 'bronze', 'silver', 'gold'

WARNING:
	Running this script will drop the entire database if it exists.
	All data in the database will be permanently deleted. Proceed with caution
	and ensure you have proper backups before running this script

*/

USE master;
GO

-- Drop and recreate the DWH-Medallion database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DWH_Medallion')
BEGIN
	ALTER DATABASE DWH_Medallion SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DWH_Medallion;
END;
GO

-- Create Database
CREATE DATABASE DWH_Medallion;

USE DWH_Medallion;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO