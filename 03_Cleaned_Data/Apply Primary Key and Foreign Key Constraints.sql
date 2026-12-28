USE Zepto_Retail_Analytics;
GO

SELECT TABLE_NAME, COLUMN_NAME,
       DATA_TYPE, CHARACTER_MAXIMUM_LENGTH,
       IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'analytics'
AND COLUMN_NAME IN (
    'OrderID', 'CustomerID', 'ProductID',
    'StoreID', 'PaymentID', 'PromotionID'
)
ORDER BY TABLE_NAME;

SELECT 'Customers' AS TableName, COUNT(*) AS Missing_IDs
FROM analytics.Dim_Customers
WHERE CustomerID IS NULL OR TRIM(CustomerID) = ''

UNION ALL
SELECT 'Products', COUNT(*)
FROM analytics.Dim_Products
WHERE ProductID IS NULL OR TRIM(ProductID) = ''

UNION ALL
SELECT 'Stores', COUNT(*)
FROM analytics.Dim_Stores
WHERE StoreID IS NULL OR TRIM(StoreID) = ''

UNION ALL
SELECT 'Payments', COUNT(*)
FROM analytics.Dim_Payments
WHERE PaymentID IS NULL OR TRIM(PaymentID) = ''

UNION ALL
SELECT 'Promotions', COUNT(*)
FROM analytics.Dim_Promotions
WHERE PromotionID IS NULL OR TRIM(PromotionID) = ''

UNION ALL
SELECT 'Sales', COUNT(*)
FROM analytics.Fact_Sales
WHERE OrderID IS NULL OR TRIM(OrderID) = '';