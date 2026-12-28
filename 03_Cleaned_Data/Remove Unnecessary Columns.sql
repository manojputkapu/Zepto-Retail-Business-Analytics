USE Zepto_Retail_Analytics;
GO

CREATE SCHEMA clean;
GO

SELECT
    StoreID,
    StoreName,
    City,
    OpeningYear,
    Employee_Count
INTO clean.Stores_Information
FROM dbo.Stores_Information;

SELECT
    PromotionID,
    PromotionType,
    DiscountPercent
INTO clean.Promotions_Information
FROM dbo.Promotions_Information;

SELECT TOP 10 *
FROM clean.Stores_Information;

SELECT TOP 10 *
FROM clean.Promotions_Information;