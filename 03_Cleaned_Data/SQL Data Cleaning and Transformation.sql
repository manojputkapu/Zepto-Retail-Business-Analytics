USE Zepto_Retail_Analytics;
GO

SELECT 'Customers' AS TableName, COUNT(*) AS Total_Rows
FROM dbo.Customers_Information
UNION ALL
SELECT 'Products', COUNT(*) FROM dbo.Products_Information
UNION ALL
SELECT 'Stores', COUNT(*) FROM dbo.Stores_Information
UNION ALL
SELECT 'Payments', COUNT(*) FROM dbo.Payments_Information
UNION ALL
SELECT 'Promotions', COUNT(*) FROM dbo.Promotions_Information
UNION ALL
SELECT 'Sales', COUNT(*) FROM dbo.Sales_Data;

USE Zepto_Retail_Analytics;
GO

SELECT TABLE_NAME,
       COLUMN_NAME,
       DATA_TYPE,
       IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- Customers
SELECT CustomerID, COUNT(*) AS Duplicate_Count
FROM dbo.Customers_Information
GROUP BY CustomerID
HAVING COUNT(*) > 1;

-- Products
SELECT ProductID, COUNT(*) AS Duplicate_Count
FROM dbo.Products_Information
GROUP BY ProductID
HAVING COUNT(*) > 1;

-- Stores
SELECT StoreID, COUNT(*) AS Duplicate_Count
FROM dbo.Stores_Information
GROUP BY StoreID
HAVING COUNT(*) > 1;

-- Payments
SELECT PaymentID, COUNT(*) AS Duplicate_Count
FROM dbo.Payments_Information
GROUP BY PaymentID
HAVING COUNT(*) > 1;

-- Promotions
SELECT PromotionID, COUNT(*) AS Duplicate_Count
FROM dbo.Promotions_Information
GROUP BY PromotionID
HAVING COUNT(*) > 1;

-- Sales
SELECT OrderID, COUNT(*) AS Duplicate_Count
FROM dbo.Sales_Data
GROUP BY OrderID
HAVING COUNT(*) > 1;

-- Customers
SELECT
    COUNT(*) - COUNT(CustomerID) AS Null_ID,
    COUNT(*) - COUNT(CustomerName) AS Null_Name,
    COUNT(*) - COUNT(City) AS Null_City,
    COUNT(*) - COUNT(SignupDate) AS Null_SignupDate,
    COUNT(*) - COUNT(CustomerSegment) AS Null_Segment,
    COUNT(*) - COUNT(FirstOrderDate) AS Null_FirstOrder
FROM dbo.Customers_Information;

-- Products
SELECT
    COUNT(*) - COUNT(ProductID) AS Null_ID,
    COUNT(*) - COUNT(ProductName) AS Null_Name,
    COUNT(*) - COUNT(Category) AS Null_Category,
    COUNT(*) - COUNT(Brand) AS Null_Brand,
    COUNT(*) - COUNT(MRP) AS Null_MRP,
    COUNT(*) - COUNT(BuyingPrice) AS Null_BuyingPrice
FROM dbo.Products_Information;

-- Stores
SELECT
    COUNT(*) - COUNT(StoreID) AS Null_ID,
    COUNT(*) - COUNT(StoreName) AS Null_Name,
    COUNT(*) - COUNT(City) AS Null_City,
    COUNT(*) - COUNT(OpeningYear) AS Null_Year,
    COUNT(*) - COUNT(Employee_Count) AS Null_Employees
FROM dbo.Stores_Information;

-- Payments
SELECT
    COUNT(*) - COUNT(PaymentID) AS Null_ID,
    COUNT(*) - COUNT(PaymentMethod) AS Null_Method
FROM dbo.Payments_Information;

-- Promotions
SELECT
    COUNT(*) - COUNT(PromotionID) AS Null_ID,
    COUNT(*) - COUNT(PromotionType) AS Null_Type,
    COUNT(*) - COUNT(DiscountPercent) AS Null_Discount
FROM dbo.Promotions_Information;

-- Sales
SELECT
    COUNT(*) - COUNT(OrderID) AS Null_OrderID,
    COUNT(*) - COUNT(OrderDateTime) AS Null_Date,
    COUNT(*) - COUNT(CustomerID) AS Null_Customer,
    COUNT(*) - COUNT(ProductID) AS Null_Product,
    COUNT(*) - COUNT(StoreID) AS Null_Store,
    COUNT(*) - COUNT(PaymentID) AS Null_Payment,
    COUNT(*) - COUNT(PromotionID) AS Null_Promotion,
    COUNT(*) - COUNT(Quantity) AS Null_Quantity,
    COUNT(*) - COUNT(UnitPrice) AS Null_Price,
    COUNT(*) - COUNT(GrossAmount) AS Null_Gross,
    COUNT(*) - COUNT(DiscountAmount) AS Null_Discount,
    COUNT(*) - COUNT(NetAmount) AS Null_Net,
    COUNT(*) - COUNT(DeliveryMinutes) AS Null_Delivery,
    COUNT(*) - COUNT(OrderStatus) AS Null_Status,
    COUNT(*) - COUNT(OperationCharges) AS Null_Charges,
    COUNT(*) - COUNT(Order_Profit) AS Null_Profit
FROM dbo.Sales_Data;