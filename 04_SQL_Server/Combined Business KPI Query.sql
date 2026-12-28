SELECT
    COUNT(*) AS Total_Orders,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN 1 ELSE 0 END) AS Delivered_Orders,

    COUNT(DISTINCT CASE WHEN OrderStatus = 'Delivered'
        THEN CustomerID END) AS Purchasing_Customers,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN Quantity ELSE 0 END) AS Units_Sold,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN GrossAmount ELSE 0 END) AS Gross_Sales,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN DiscountAmount ELSE 0 END) AS Total_Discount,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN NetAmount ELSE 0 END) AS Net_Revenue,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN Order_Profit ELSE 0 END) AS Total_Profit,

    AVG(CASE WHEN OrderStatus = 'Delivered'
        THEN NetAmount END) AS AOV,

    AVG(CASE WHEN OrderStatus = 'Delivered'
        AND DeliveryMinutes >= 0
        THEN CAST(DeliveryMinutes AS DECIMAL(10,2))
        END) AS Avg_Delivery_Minutes,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*),0) AS Delivery_Success_Pct,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        AND DeliveryMinutes BETWEEN 0 AND 20
        THEN 1 ELSE 0 END) * 100.0 /
    NULLIF(SUM(CASE WHEN OrderStatus = 'Delivered'
        AND DeliveryMinutes >= 0
        THEN 1 ELSE 0 END),0) AS On_Time_Delivery_Pct,

    SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN Order_Profit ELSE 0 END) * 100.0 /
    NULLIF(SUM(CASE WHEN OrderStatus = 'Delivered'
        THEN NetAmount ELSE 0 END),0) AS Profit_Margin_Pct

FROM analytics.Fact_Sales;