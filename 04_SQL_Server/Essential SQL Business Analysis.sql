-- 1. Monthly Sales and Profit Trend

SELECT YEAR(OrderDate) AS Sales_Year,
       MONTH(OrderDate) AS Sales_Month,
       COUNT(*) AS Total_Orders,
       SUM(NetAmount) AS Revenue,
       SUM(Order_Profit) AS Profit
FROM analytics.Fact_Sales
WHERE OrderStatus = 'Delivered'
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Sales_Year, Sales_Month;


-- 2. Category-wise Performance

SELECT P.Category,
       SUM(S.Quantity) AS Units_Sold,
       SUM(S.NetAmount) AS Revenue,
       SUM(S.Order_Profit) AS Profit
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Products P
ON S.ProductID = P.ProductID
WHERE S.OrderStatus = 'Delivered'
GROUP BY P.Category
ORDER BY Revenue DESC;


-- 3. Top 10 Products by Revenue

SELECT TOP 10 P.ProductID, P.ProductName,
       SUM(S.NetAmount) AS Revenue,
       SUM(S.Order_Profit) AS Profit
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Products P
ON S.ProductID = P.ProductID
WHERE S.OrderStatus = 'Delivered'
GROUP BY P.ProductID, P.ProductName
ORDER BY Revenue DESC;


-- 4. Brand-wise Performance

SELECT P.Brand,
       SUM(S.NetAmount) AS Revenue,
       SUM(S.Order_Profit) AS Profit
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Products P
ON S.ProductID = P.ProductID
WHERE S.OrderStatus = 'Delivered'
GROUP BY P.Brand
ORDER BY Revenue DESC;


-- 5. Top 10 Customers by Spending

SELECT TOP 10 C.CustomerID, C.CustomerName,
       COUNT(*) AS Total_Orders,
       SUM(S.NetAmount) AS Total_Spending
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Customers C
ON S.CustomerID = C.CustomerID
WHERE S.OrderStatus = 'Delivered'
GROUP BY C.CustomerID, C.CustomerName
ORDER BY Total_Spending DESC;


-- 6. Customer Segment Analysis

SELECT C.CustomerSegment,
       COUNT(DISTINCT S.CustomerID) AS Customers,
       COUNT(*) AS Total_Orders,
       SUM(S.NetAmount) AS Revenue
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Customers C
ON S.CustomerID = C.CustomerID
WHERE S.OrderStatus = 'Delivered'
GROUP BY C.CustomerSegment
ORDER BY Revenue DESC;


-- 7. Repeat Customer Analysis

WITH Customer_Orders AS
(
    SELECT CustomerID, COUNT(*) AS Total_Orders
    FROM analytics.Fact_Sales
    WHERE OrderStatus = 'Delivered'
    AND CustomerID IS NOT NULL
    GROUP BY CustomerID
)
SELECT
    CASE WHEN Total_Orders = 1
         THEN 'One-Time Customer'
         ELSE 'Repeat Customer'
    END AS Customer_Type,
    COUNT(*) AS Total_Customers
FROM Customer_Orders
GROUP BY CASE WHEN Total_Orders = 1
              THEN 'One-Time Customer'
              ELSE 'Repeat Customer' END;


-- 8. Top 10 Stores by Revenue

SELECT TOP 10 ST.StoreID, ST.StoreName, ST.City,
       COUNT(*) AS Total_Orders,
       SUM(S.NetAmount) AS Revenue,
       SUM(S.Order_Profit) AS Profit
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Stores ST
ON S.StoreID = ST.StoreID
WHERE S.OrderStatus = 'Delivered'
GROUP BY ST.StoreID, ST.StoreName, ST.City
ORDER BY Revenue DESC;


-- 9. City-wise Business Performance

SELECT ST.City,
       COUNT(*) AS Total_Orders,
       SUM(S.NetAmount) AS Revenue,
       SUM(S.Order_Profit) AS Profit
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Stores ST
ON S.StoreID = ST.StoreID
WHERE S.OrderStatus = 'Delivered'
GROUP BY ST.City
ORDER BY Revenue DESC;


-- 10. Delivery Performance by Store

SELECT ST.StoreID, ST.StoreName,
       AVG(CAST(S.DeliveryMinutes AS DECIMAL(10,2)))
           AS Avg_Delivery_Time,
       SUM(CASE WHEN S.DeliveryMinutes <= 20
           THEN 1 ELSE 0 END) * 100.0 /
           NULLIF(COUNT(*),0) AS On_Time_Pct
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Stores ST
ON S.StoreID = ST.StoreID
WHERE S.OrderStatus = 'Delivered'
AND S.DeliveryMinutes >= 0
GROUP BY ST.StoreID, ST.StoreName
ORDER BY On_Time_Pct DESC;


-- 11. Order Status Analysis

SELECT OrderStatus,
       COUNT(*) AS Total_Orders,
       COUNT(*) * 100.0 /
       SUM(COUNT(*)) OVER() AS Order_Percentage
FROM analytics.Fact_Sales
GROUP BY OrderStatus;


-- 12. Payment Method Analysis

SELECT P.PaymentMethod,
       COUNT(*) AS Total_Orders,
       SUM(S.NetAmount) AS Revenue
FROM analytics.Fact_Sales S
JOIN analytics.Dim_Payments P
ON S.PaymentID = P.PaymentID
WHERE S.OrderStatus = 'Delivered'
GROUP BY P.PaymentMethod
ORDER BY Total_Orders DESC;


-- 13. Promotion and Discount Analysis

SELECT COALESCE(P.PromotionType, 'Unspecified')
           AS PromotionType,
       COUNT(*) AS Total_Orders,
       SUM(S.DiscountAmount) AS Total_Discount,
       SUM(S.NetAmount) AS Revenue,
       SUM(S.Order_Profit) AS Profit
FROM analytics.Fact_Sales S
LEFT JOIN analytics.Dim_Promotions P
ON S.PromotionID = P.PromotionID
WHERE S.OrderStatus = 'Delivered'
GROUP BY COALESCE(P.PromotionType, 'Unspecified')
ORDER BY Revenue DESC;


-- 14. Peak Order Hours

SELECT DATEPART(HOUR, OrderDateTime) AS Order_Hour,
       COUNT(*) AS Total_Orders
FROM analytics.Fact_Sales
WHERE OrderDateTime IS NOT NULL
GROUP BY DATEPART(HOUR, OrderDateTime)
ORDER BY Total_Orders DESC;
