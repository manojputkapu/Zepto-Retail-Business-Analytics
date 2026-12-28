SELECT *
FROM clean.Products_Information
WHERE MRP <= 0
   OR BuyingPrice < 0
   OR BuyingPrice > MRP;

SELECT *
FROM clean.Sales_Data
WHERE Quantity <= 0
   OR UnitPrice <= 0;

SELECT OrderID, Quantity, UnitPrice, GrossAmount,
       Quantity * UnitPrice AS Expected_Gross
FROM clean.Sales_Data
WHERE ABS(GrossAmount - (Quantity * UnitPrice)) > 0.01;

SELECT *
FROM clean.Sales_Data
WHERE DiscountAmount < 0
   OR DiscountAmount > GrossAmount;

SELECT OrderID, GrossAmount, DiscountAmount,
       OperationCharges, NetAmount,
       GrossAmount - DiscountAmount -
       OperationCharges AS Expected_Net
FROM clean.Sales_Data
WHERE ABS(NetAmount -
      (GrossAmount - DiscountAmount -
       OperationCharges)) > 0.02;

SELECT *
FROM clean.Customers_Information
WHERE FirstOrderDate < SignupDate;

SELECT *
FROM clean.Promotions_Information
WHERE DiscountPercent < 0
   OR DiscountPercent > 100;

SELECT *
FROM clean.Sales_Data
WHERE DeliveryMinutes < 0
   OR (OrderStatus = 'Delivered'
       AND DeliveryMinutes = 0);

SELECT OrderStatus, COUNT(*) AS Total_Orders
FROM clean.Sales_Data
GROUP BY OrderStatus;

SELECT *
FROM clean.Sales_Data
WHERE Order_Profit < 0;

