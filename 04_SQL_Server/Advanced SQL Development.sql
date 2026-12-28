USE Zepto_Retail_Analytics;
GO

-- 1. Business KPI View

CREATE OR ALTER VIEW analytics.vw_Business_KPI
AS
SELECT
    COUNT(*) AS Total_Orders,
    COUNT(DISTINCT CustomerID) AS Total_Customers,
    SUM(Quantity) AS Units_Sold,
    SUM(GrossAmount) AS Gross_Sales,
    SUM(DiscountAmount) AS Total_Discount,
    SUM(OperationCharges) AS Operation_Charges,
    SUM(NetAmount) AS Net_Revenue,
    SUM(Order_Profit) AS Total_Profit,
    AVG(NetAmount) AS AOV,
    SUM(Order_Profit) * 100.0 /
        NULLIF(SUM(NetAmount),0) AS Profit_Margin_Pct
FROM analytics.Fact_Sales
WHERE OrderStatus = 'Delivered';
GO


-- 2. Monthly Sales View

CREATE OR ALTER VIEW analytics.vw_Monthly_Sales
AS
SELECT
    YEAR(OrderDate) AS Sales_Year,
    MONTH(OrderDate) AS Sales_Month,
    COUNT(*) AS Total_Orders,
    SUM(NetAmount) AS Revenue,
    SUM(Order_Profit) AS Profit
FROM analytics.Fact_Sales
WHERE OrderStatus = 'Delivered'
GROUP BY YEAR(OrderDate), MONTH(OrderDate);
GO


-- 3. Detailed Sales View for Python and Excel

CREATE OR ALTER VIEW analytics.vw_Sales_Details
AS
SELECT
    S.*,
    C.CustomerName,
    C.CustomerSegment,
    C.City AS CustomerCity,
    P.ProductName,
    P.Category,
    P.Brand,
    ST.StoreName,
    ST.City AS StoreCity,
    PY.PaymentMethod,
    PR.PromotionType
FROM analytics.Fact_Sales S
LEFT JOIN analytics.Dim_Customers C
    ON S.CustomerID = C.CustomerID
LEFT JOIN analytics.Dim_Products P
    ON S.ProductID = P.ProductID
LEFT JOIN analytics.Dim_Stores ST
    ON S.StoreID = ST.StoreID
LEFT JOIN analytics.Dim_Payments PY
    ON S.PaymentID = PY.PaymentID
LEFT JOIN analytics.Dim_Promotions PR
    ON S.PromotionID = PR.PromotionID;
GO


-- 4. CTE and Product Ranking

WITH Product_Sales AS
(
    SELECT ProductID,
           SUM(NetAmount) AS Revenue
    FROM analytics.Fact_Sales
    WHERE OrderStatus = 'Delivered'
    GROUP BY ProductID
)
SELECT ProductID, Revenue,
       ROW_NUMBER() OVER(ORDER BY Revenue DESC, ProductID)
           AS Row_Num,
       RANK() OVER(ORDER BY Revenue DESC)
           AS Sales_Rank,
       DENSE_RANK() OVER(ORDER BY Revenue DESC)
           AS Dense_Rank
FROM Product_Sales;
GO


-- 5. Monthly Revenue Growth using LAG

WITH Monthly_Revenue AS
(
    SELECT Sales_Year, Sales_Month, Revenue,
           LAG(Revenue) OVER(
               ORDER BY Sales_Year, Sales_Month
           ) AS Previous_Revenue
    FROM analytics.vw_Monthly_Sales
)
SELECT *,
       (Revenue - Previous_Revenue) * 100.0 /
       NULLIF(Previous_Revenue,0) AS Growth_Pct
FROM Monthly_Revenue
ORDER BY Sales_Year, Sales_Month;
GO


-- 6. Running Total Revenue

SELECT Sales_Year, Sales_Month, Revenue,
       SUM(Revenue) OVER(
           ORDER BY Sales_Year, Sales_Month
           ROWS UNBOUNDED PRECEDING
       ) AS Running_Revenue
FROM analytics.vw_Monthly_Sales;
GO


-- 7. Parameterized Stored Procedure

CREATE OR ALTER PROCEDURE analytics.sp_Sales_Report
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SET NOCOUNT ON;

    IF @StartDate IS NULL OR @EndDate IS NULL
       OR @StartDate > @EndDate
    BEGIN
        PRINT 'Invalid Date Range';
        RETURN;
    END;

    SELECT
        COUNT(*) AS Total_Orders,
        SUM(Quantity) AS Units_Sold,
        SUM(NetAmount) AS Revenue,
        SUM(Order_Profit) AS Profit
    FROM analytics.Fact_Sales
    WHERE OrderDate BETWEEN @StartDate AND @EndDate
    AND OrderStatus = 'Delivered';
END;
GO


-- 8. Indexes for Query Performance

CREATE NONCLUSTERED INDEX IX_Sales_OrderDate
ON analytics.Fact_Sales(OrderDate);

CREATE NONCLUSTERED INDEX IX_Sales_CustomerID
ON analytics.Fact_Sales(CustomerID);

CREATE NONCLUSTERED INDEX IX_Sales_ProductID
ON analytics.Fact_Sales(ProductID);

CREATE NONCLUSTERED INDEX IX_Sales_StoreID
ON analytics.Fact_Sales(StoreID);
GO

SELECT * FROM analytics.vw_Business_KPI;

SELECT * FROM analytics.vw_Monthly_Sales
ORDER BY Sales_Year, Sales_Month;

SELECT TOP 10 *
FROM analytics.vw_Sales_Details;

DECLARE @Start DATE, @End DATE;

SELECT @Start = MIN(OrderDate),
       @End = MAX(OrderDate)
FROM analytics.Fact_Sales;

EXEC analytics.sp_Sales_Report
     @StartDate = @Start,
     @EndDate = @End;

