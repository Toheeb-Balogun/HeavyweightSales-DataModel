USE HeavyweightSales2026;
GO

/*
=============================================
IDEMPOTENT TABLE CREATION SCRIPT
Safe to re-run multiple times
=============================================
*/

--------------------------------------------------
-- RETURNS (DROP CHILD FIRST)
--------------------------------------------------
IF OBJECT_ID('Returns.ReturnItems', 'U') IS NOT NULL
    DROP TABLE Returns.ReturnItems;
GO

IF OBJECT_ID('Returns.ReturnDetails', 'U') IS NOT NULL
    DROP TABLE Returns.ReturnDetails;
GO

--------------------------------------------------
-- SUPPLIERS
--------------------------------------------------
IF OBJECT_ID('Suppliers.PurchaseOrderItems', 'U') IS NOT NULL
    DROP TABLE Suppliers.PurchaseOrderItems;
GO

IF OBJECT_ID('Suppliers.PurchaseOrders', 'U') IS NOT NULL
    DROP TABLE Suppliers.PurchaseOrders;
GO

IF OBJECT_ID('Suppliers.Supplier', 'U') IS NOT NULL
    DROP TABLE Suppliers.Supplier;
GO

--------------------------------------------------
-- INVENTORY
--------------------------------------------------
IF OBJECT_ID('Inventory.Transactions', 'U') IS NOT NULL
    DROP TABLE Inventory.Transactions;
GO

--------------------------------------------------
-- ORDERS
--------------------------------------------------
IF OBJECT_ID('Orders.OrderItems', 'U') IS NOT NULL
    DROP TABLE Orders.OrderItems;
GO

IF OBJECT_ID('Orders.OrderHeader', 'U') IS NOT NULL
    DROP TABLE Orders.OrderHeader;
GO

--------------------------------------------------
-- PRODUCTS
--------------------------------------------------
IF OBJECT_ID('Products.Prices', 'U') IS NOT NULL
    DROP TABLE Products.Prices;
GO

IF OBJECT_ID('Products.ProductVariant', 'U') IS NOT NULL
    DROP TABLE Products.ProductVariant;
GO

IF OBJECT_ID('Products.Product', 'U') IS NOT NULL
    DROP TABLE Products.Product;
GO

--------------------------------------------------
-- WEBSITE
--------------------------------------------------
IF OBJECT_ID('Website.SessionEvents', 'U') IS NOT NULL
    DROP TABLE Website.SessionEvents;
GO

IF OBJECT_ID('Website.Sessions', 'U') IS NOT NULL
    DROP TABLE Website.Sessions;
GO

--------------------------------------------------
-- CUSTOMER
--------------------------------------------------
IF OBJECT_ID('Customer.Details', 'U') IS NOT NULL
    DROP TABLE Customer.Details;
GO


--------------------------------------------------
-- CREATE TABLES (FRESH BUILD)
--------------------------------------------------

-- CUSTOMER
CREATE TABLE Customer.Details (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(200) NOT NULL,
    Phone VARCHAR(20) UNIQUE NOT NULL,
    EmailAddress VARCHAR(255) UNIQUE NOT NULL,
    CreatedDate DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- WEBSITE
CREATE TABLE Website.Sessions (
    SessionID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    StartTime DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    EndTime DATETIME2 NULL,
    DeviceType VARCHAR(30),

    FOREIGN KEY (CustomerID) REFERENCES Customer.Details(CustomerID)
);
GO

CREATE TABLE Website.SessionEvents (
    EventID INT IDENTITY(1,1) PRIMARY KEY,
    SessionID INT NOT NULL,
    EventType VARCHAR(50) NOT NULL,
    VariantID INT NULL,
    EventTime DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    FOREIGN KEY (SessionID) REFERENCES Website.Sessions(SessionID)
);
GO

-- PRODUCTS
CREATE TABLE Products.Product (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(200) NOT NULL,
    Category VARCHAR(100),
    IsActive BIT NOT NULL DEFAULT 1,
    CreatedDate DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

CREATE TABLE Products.ProductVariant (
    VariantID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    SKU VARCHAR(50) UNIQUE NOT NULL,
    Size VARCHAR(50),
    ProductFormat VARCHAR(50),
    CurrentPrice DECIMAL(18,2),

    FOREIGN KEY (ProductID) REFERENCES Products.Product(ProductID)
);
GO

CREATE TABLE Products.Prices (
    PriceID INT IDENTITY(1,1) PRIMARY KEY,
    VariantID INT NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NULL,

    FOREIGN KEY (VariantID) REFERENCES Products.ProductVariant(VariantID)
);
GO

-- ORDERS
CREATE TABLE Orders.OrderHeader (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    SessionID INT NOT NULL,
    OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    OrderStatus VARCHAR(50),
    TotalAmount DECIMAL(18,2),

    FOREIGN KEY (SessionID) REFERENCES Website.Sessions(SessionID)
);
GO

CREATE TABLE Orders.OrderItems (
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    VariantID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(18,2) NOT NULL,

    FOREIGN KEY (OrderID) REFERENCES Orders.OrderHeader(OrderID),
    FOREIGN KEY (VariantID) REFERENCES Products.ProductVariant(VariantID)
);
GO

-- INVENTORY
CREATE TABLE Inventory.Transactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    VariantID INT NOT NULL,
    QuantityChange INT NOT NULL,
    TransactionType VARCHAR(50) NOT NULL,
    ReferenceID INT NULL,
    TransactionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    FOREIGN KEY (VariantID) REFERENCES Products.ProductVariant(VariantID)
);
GO

-- SUPPLIERS
CREATE TABLE Suppliers.Supplier (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName VARCHAR(200) NOT NULL,
    ContactEmail VARCHAR(255),
    Phone VARCHAR(20),
    CreatedDate DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

CREATE TABLE Suppliers.PurchaseOrders (
    PurchaseOrderID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierID INT NOT NULL,
    OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Status VARCHAR(50),

    FOREIGN KEY (SupplierID) REFERENCES Suppliers.Supplier(SupplierID)
);
GO

CREATE TABLE Suppliers.PurchaseOrderItems (
    PurchaseOrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    PurchaseOrderID INT NOT NULL,
    VariantID INT NOT NULL,
    Quantity INT NOT NULL,
    CostPrice DECIMAL(18,2) NOT NULL,

    FOREIGN KEY (PurchaseOrderID) REFERENCES Suppliers.PurchaseOrders(PurchaseOrderID),
    FOREIGN KEY (VariantID) REFERENCES Products.ProductVariant(VariantID)
);
GO

-- RETURNS
CREATE TABLE Returns.ReturnDetails (
    ReturnID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ReturnDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Status VARCHAR(50),

    FOREIGN KEY (OrderID) REFERENCES Orders.OrderHeader(OrderID)
);
GO

CREATE TABLE Returns.ReturnItems (
    ReturnItemID INT IDENTITY(1,1) PRIMARY KEY,
    ReturnID INT NOT NULL,
    OrderItemID INT NOT NULL,
    Quantity INT NOT NULL,
    Outcome VARCHAR(60),

    FOREIGN KEY (ReturnID) REFERENCES Returns.ReturnDetails(ReturnID),
    FOREIGN KEY (OrderItemID) REFERENCES Orders.OrderItems(OrderItemID)
);
GO