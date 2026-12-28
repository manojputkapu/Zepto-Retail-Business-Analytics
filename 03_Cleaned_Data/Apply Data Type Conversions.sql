ALTER TABLE clean.Customers_Information
ALTER COLUMN SignupDate DATE;

ALTER TABLE clean.Customers_Information
ALTER COLUMN FirstOrderDate DATE;

ALTER TABLE clean.Products_Information
ALTER COLUMN MRP DECIMAL(18,2);

ALTER TABLE clean.Products_Information
ALTER COLUMN BuyingPrice DECIMAL(18,2);

ALTER TABLE clean.Stores_Information
ALTER COLUMN OpeningYear INT;

ALTER TABLE clean.Stores_Information
ALTER COLUMN Employee_Count INT;

ALTER TABLE clean.Promotions_Information
ALTER COLUMN DiscountPercent DECIMAL(10,2);

SELECT Quantity, DeliveryMinutes
FROM clean.Sales_Data
WHERE
    (Quantity IS NOT NULL AND
     (TRY_CONVERT(DECIMAL(18,4), Quantity) IS NULL
      OR TRY_CONVERT(DECIMAL(18,4), Quantity) % 1 <> 0))
OR
    (DeliveryMinutes IS NOT NULL AND
     (TRY_CONVERT(DECIMAL(18,4), DeliveryMinutes) IS NULL
      OR TRY_CONVERT(DECIMAL(18,4), DeliveryMinutes) % 1 <> 0));

ALTER TABLE clean.Sales_Data
ALTER COLUMN OrderDateTime DATETIME2;

ALTER TABLE clean.Sales_Data
ALTER COLUMN Quantity INT;

ALTER TABLE clean.Sales_Data
ALTER COLUMN UnitPrice DECIMAL(18,2);

ALTER TABLE clean.Sales_Data
ALTER COLUMN GrossAmount DECIMAL(18,2);

ALTER TABLE clean.Sales_Data
ALTER COLUMN DiscountAmount DECIMAL(18,2);

ALTER TABLE clean.Sales_Data
ALTER COLUMN NetAmount DECIMAL(18,2);

ALTER TABLE clean.Sales_Data
ALTER COLUMN DeliveryMinutes INT;

ALTER TABLE clean.Sales_Data
ALTER COLUMN OperationCharges DECIMAL(18,2);

ALTER TABLE clean.Sales_Data
ALTER COLUMN Order_Profit DECIMAL(18,2);

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'clean'
ORDER BY TABLE_NAME, ORDINAL_POSITION;



