USE master;
GO

-- Drop database if it already exists (safe reset for development)
IF DB_ID('HeavyweightSales2026') IS NOT NULL
BEGIN
    ALTER DATABASE HeavyweightSales2026 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE HeavyweightSales2026;
END
GO

-- Create new database
CREATE DATABASE HeavyweightSales2026;
GO

-- Switch context to the new database
USE HeavyweightSales2026;
GO
