USE HeavyweightSales2026;
GO

/*
    =============================================
    Schema Creation Script
    Purpose: Organise database objects into logical domains
    =============================================
*/

-- Customer domain
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Customer')
BEGIN
    EXEC('CREATE SCHEMA Customer');
END
GO

-- Orders domain
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Orders')
BEGIN
    EXEC('CREATE SCHEMA Orders');
END
GO

-- Products domain
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Products')
BEGIN
    EXEC('CREATE SCHEMA Products');
END
GO

-- Inventory domain
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Inventory')
BEGIN
    EXEC('CREATE SCHEMA Inventory');
END
GO

-- Returns domain
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Returns')
BEGIN
    EXEC('CREATE SCHEMA Returns');
END
GO

-- Suppliers domain
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Suppliers')
BEGIN
    EXEC('CREATE SCHEMA Suppliers');
END
GO

-- Website domain
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Website')
BEGIN
    EXEC('CREATE SCHEMA Website');
END
GO
