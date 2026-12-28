USE Zepto_Retail_Analytics;
GO

SELECT *
FROM dbo.Sales_Data
WHERE OrderStatus IS NULL
   OR LTRIM(RTRIM(OrderStatus)) = '';

SELECT OrderID,
       COALESCE(
           NULLIF(LTRIM(RTRIM(OrderStatus)), ''),
           'Unknown'
       ) AS Clean_OrderStatus
FROM dbo.Sales_Data;

SELECT
    COALESCE(
        NULLIF(LTRIM(RTRIM(OrderStatus)), ''),
        'Unknown'
    ) AS OrderStatus,
    COUNT(*) AS Total_Orders
FROM dbo.Sales_Data
GROUP BY COALESCE(
    NULLIF(LTRIM(RTRIM(OrderStatus)), ''),
    'Unknown'
);