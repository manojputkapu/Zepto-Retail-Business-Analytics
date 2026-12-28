SELECT S.OrderID, S.CustomerID
FROM clean.Sales_Data S
LEFT JOIN clean.Customers_Information C
ON S.CustomerID = C.CustomerID
WHERE C.CustomerID IS NULL;

SELECT S.OrderID, S.ProductID
FROM clean.Sales_Data S
LEFT JOIN clean.Products_Information P
ON S.ProductID = P.ProductID
WHERE P.ProductID IS NULL;

SELECT S.OrderID, S.StoreID
FROM clean.Sales_Data S
LEFT JOIN clean.Stores_Information ST
ON S.StoreID = ST.StoreID
WHERE ST.StoreID IS NULL;

SELECT S.OrderID, S.PaymentID
FROM clean.Sales_Data S
LEFT JOIN clean.Payments_Information P
ON S.PaymentID = P.PaymentID
WHERE P.PaymentID IS NULL;

SELECT S.OrderID, S.PromotionID
FROM clean.Sales_Data S
LEFT JOIN clean.Promotions_Information P
ON S.PromotionID = P.PromotionID
WHERE P.PromotionID IS NULL;

SELECT 'CustomerID' AS Foreign_Key,
       COUNT(*) AS Unmatched_Records
FROM clean.Sales_Data S
LEFT JOIN clean.Customers_Information C
ON S.CustomerID = C.CustomerID
WHERE C.CustomerID IS NULL

UNION ALL

SELECT 'ProductID', COUNT(*)
FROM clean.Sales_Data S
LEFT JOIN clean.Products_Information P
ON S.ProductID = P.ProductID
WHERE P.ProductID IS NULL

UNION ALL

SELECT 'StoreID', COUNT(*)
FROM clean.Sales_Data S
LEFT JOIN clean.Stores_Information ST
ON S.StoreID = ST.StoreID
WHERE ST.StoreID IS NULL

UNION ALL

SELECT 'PaymentID', COUNT(*)
FROM clean.Sales_Data S
LEFT JOIN clean.Payments_Information P
ON S.PaymentID = P.PaymentID
WHERE P.PaymentID IS NULL

UNION ALL

SELECT 'PromotionID', COUNT(*)
FROM clean.Sales_Data S
LEFT JOIN clean.Promotions_Information P
ON S.PromotionID = P.PromotionID
WHERE P.PromotionID IS NULL;