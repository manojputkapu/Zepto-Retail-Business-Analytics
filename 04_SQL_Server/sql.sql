CREATE DATABASE Zepto_Retail_Analytics;
GO

USE Zepto_Retail_Analytics;
GO

USE Zepto_Retail_Analytics;
GO

CREATE SCHEMA stg;
GO

-- 1. Customers Table

CREATE TABLE stg.Customers_Information
(
    CustomerID NVARCHAR(50),
    CustomerName NVARCHAR(150),
    City NVARCHAR(100),
    SignupDate NVARCHAR(50),
    CustomerSegment NVARCHAR(50),
    FirstOrderDate NVARCHAR(50)
);

-- 2. Products Table

CREATE TABLE stg.Products_Information
(
    ProductID NVARCHAR(50),
    ProductName NVARCHAR(250),
    Category NVARCHAR(150),
    Brand NVARCHAR(100),
    MRP NVARCHAR(50),
    BuyingPrice NVARCHAR(50)
);

-- 3. Stores Table

CREATE TABLE stg.Stores_Information
(
    [Unnamed: 0] NVARCHAR(50),
    StoreID NVARCHAR(50),
    StoreName NVARCHAR(150),
    City NVARCHAR(100),
    OpeningYear NVARCHAR(50),
    Employee_Count NVARCHAR(50)
);

-- 4. Payments Table

CREATE TABLE stg.Payments_Information
(
    PaymentID NVARCHAR(50),
    PaymentMethod NVARCHAR(100)
);

-- 5. Promotions Table

CREATE TABLE stg.Promotions_Information
(
    [Unnamed: 0.1] NVARCHAR(50),
    [Unnamed: 0] NVARCHAR(50),
    PromotionID NVARCHAR(50),
    PromotionType NVARCHAR(100),
    DiscountPercent NVARCHAR(50)
);

-- 6. Sales Table

CREATE TABLE stg.Sales_Data
(
    OrderID NVARCHAR(50),
    OrderDateTime NVARCHAR(50),
    CustomerID NVARCHAR(50),
    ProductID NVARCHAR(50),
    StoreID NVARCHAR(50),
    PaymentID NVARCHAR(50),
    PromotionID NVARCHAR(50),
    Quantity NVARCHAR(50),
    UnitPrice NVARCHAR(50),
    GrossAmount NVARCHAR(50),
    DiscountAmount NVARCHAR(50),
    NetAmount NVARCHAR(50),
    DeliveryMinutes NVARCHAR(50),
    OrderStatus NVARCHAR(50),
    OperationCharges NVARCHAR(50),
    Order_Profit NVARCHAR(50)
);
GO

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'stg';