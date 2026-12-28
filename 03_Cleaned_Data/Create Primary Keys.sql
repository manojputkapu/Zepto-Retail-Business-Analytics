ALTER TABLE analytics.Dim_Customers
ALTER COLUMN CustomerID NVARCHAR(255) NOT NULL;

ALTER TABLE analytics.Dim_Customers
ADD CONSTRAINT PK_Customers PRIMARY KEY (CustomerID);

