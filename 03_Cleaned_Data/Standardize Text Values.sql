SELECT
    CustomerID,
    LTRIM(RTRIM(CustomerName)) AS CustomerName,
    COALESCE(NULLIF(TRIM(City), ''), 'Unknown') AS City,
    SignupDate,
    COALESCE(NULLIF(TRIM(CustomerSegment), ''), 
    'Unknown') AS CustomerSegment,
    FirstOrderDate
INTO clean.Customers_Information
FROM dbo.Customers_Information;

SELECT
    ProductID,
    LTRIM(RTRIM(ProductName)) AS ProductName,
    COALESCE(NULLIF(TRIM(Category), ''), 
    'Unknown') AS Category,
    COALESCE(NULLIF(TRIM(Brand), ''), 
    'Unknown') AS Brand,
    MRP,
    BuyingPrice
INTO clean.Products_Information
FROM dbo.Products_Information;

UPDATE clean.Stores_Information
SET StoreName = TRIM(StoreName),
    City = COALESCE(NULLIF(TRIM(City), ''), 'Unknown');

SELECT
    PaymentID,
    COALESCE(NULLIF(TRIM(PaymentMethod), ''),
    'Unknown') AS PaymentMethod
INTO clean.Payments_Information
FROM dbo.Payments_Information;

UPDATE clean.Promotions_Information
SET PromotionType = COALESCE(
    NULLIF(TRIM(PromotionType), ''), 'Unknown');

SELECT
    OrderID,
    OrderDateTime,
    CustomerID,
    ProductID,
    StoreID,
    PaymentID,
    PromotionID,
    Quantity,
    UnitPrice,
    GrossAmount,
    DiscountAmount,
    NetAmount,
    DeliveryMinutes,
    COALESCE(NULLIF(TRIM(OrderStatus), ''),
    'Unknown') AS OrderStatus,
    OperationCharges,
    Order_Profit
INTO clean.Sales_Data
FROM dbo.Sales_Data;

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'clean';