USE Zepto_Retail_Analytics;
GO

CREATE SCHEMA analytics;
GO

SELECT *
INTO analytics.Dim_Customers
FROM clean.Customers_Information;

SELECT *
INTO analytics.Dim_Products
FROM clean.Products_Information;

SELECT *
INTO analytics.Dim_Stores
FROM clean.Stores_Information;

SELECT *
INTO analytics.Dim_Payments
FROM clean.Payments_Information;

SELECT *
INTO analytics.Dim_Promotions
FROM clean.Promotions_Information;

SELECT *,
       CAST(OrderDateTime AS DATE) AS OrderDate
INTO analytics.Fact_Sales
FROM clean.Sales_Data;

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'analytics';

SELECT 'Dim_Customers' AS TableName,
       COUNT(*) AS Total_Rows
FROM analytics.Dim_Customers

UNION ALL
SELECT 'Dim_Products', COUNT(*)
FROM analytics.Dim_Products

UNION ALL
SELECT 'Dim_Stores', COUNT(*)
FROM analytics.Dim_Stores

UNION ALL
SELECT 'Dim_Payments', COUNT(*)
FROM analytics.Dim_Payments

UNION ALL
SELECT 'Dim_Promotions', COUNT(*)
FROM analytics.Dim_Promotions

UNION ALL
SELECT 'Fact_Sales', COUNT(*)
FROM analytics.Fact_Sales;