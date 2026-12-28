SELECT 'Dim_Customers' AS TableName, COUNT(*) AS Total_Rows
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