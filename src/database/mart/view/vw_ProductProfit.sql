
-- Q03: Which products make the most profit? (all years, excluding cancelled orders)

CREATE VIEW mart.vw_ProductProfit
AS
SELECT p.ProductID, p.PartNumber, p.ProductName,
       c.CategoryName, s.SupplierName,
       SUM(d.Quantity) AS quantity_sold,
       SUM(d.Quantity * d.UnitPrice * (1 - d.Discount)) AS sales,
       SUM(d.Quantity * p.CostPrice) AS cost
FROM dbo.Products AS p
JOIN dbo.Categories AS c ON p.CategoryID = c.CategoryID
JOIN dbo.Suppliers AS s ON p.SupplierID = s.SupplierID
JOIN dbo.SalesOrderDetails AS d ON p.ProductID = d.ProductID
JOIN dbo.SalesOrders AS so ON d.SalesOrderID = so.SalesOrderID
WHERE so.Status <> N'Cancelled'
GROUP BY p.ProductID, p.PartNumber, p.ProductName,
         c.CategoryName, s.SupplierName;
GO