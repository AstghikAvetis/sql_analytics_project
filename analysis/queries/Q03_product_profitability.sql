-- Q03: Which products make the most profit? (excluding Cancelled orders)


IF SCHEMA_ID(N'mart') IS NULL EXEC(N'CREATE SCHEMA mart');
GO
CREATE OR ALTER VIEW mart.vw_ProductProfit
AS

SELECT 
  p.ProductID,
  p.PartNumber, 
  p.ProductName,
  c.CategoryName, 
  s.SupplierName,
  SUM(d.Quantity) AS quantity_sold,
  SUM(d.Quantity * d.UnitPrice * (1-d.Discount)) AS sales,
  SUM(d.Quantity * p.CostPrice) AS cost
FROM dbo.Products AS p
JOIN dbo.Categories AS c ON p.CategoryID=c.CategoryID
JOIN dbo.Suppliers AS s ON p.SupplierID=s.SupplierID
JOIN dbo.SalesOrderDetails AS d ON p.ProductID=d.ProductID
JOIN dbo.SalesOrders AS so ON d.SalesOrderID=so.SalesOrderID
WHERE so.Status <> N'Cancelled'
GROUP BY 
  p.ProductID,
  p.PartNumber, 
  p.ProductName,
  c.CategoryName, 
  s.SupplierName;
GO
SELECT TOP (10)
       PartNumber, ProductName, CategoryName, SupplierName,
       quantity_sold, sales, cost,
       sales - cost AS profit,
       CAST(100.0 * (sales - cost) / NULLIF(sales, 0) AS DECIMAL(5,2)) AS margin_pct
FROM mart.vw_ProductProfit
ORDER BY profit DESC;


/* -- more rows because of year filter and joins
SELECT
    ProductID,
    PartNumber,
    ProductName,
    SUM(Quantity) AS total_units_sold,
    CAST(SUM(NetLineRevenue) AS DECIMAL(18,2)) AS total_revenue,
    CAST(SUM(LineCost) AS DECIMAL(18,2)) AS total_cost,
    CAST(SUM(LineGrossProfit) AS DECIMAL(18,2)) AS total_profit,
    CAST(
        SUM(LineGrossProfit) / NULLIF(SUM(NetLineRevenue), 0) * 100
        AS DECIMAL(18,2)
    ) AS profit_margin_pct
FROM mart.vw_SalesOrderLines
WHERE OrderYear = 2026
  AND OrderStatus <> N'Cancelled'
GROUP BY
    ProductID,
    PartNumber,
    ProductName
ORDER BY
    total_profit DESC;

SELECT COUNT(DISTINCT ProductID) AS view_2026_products
FROM mart.vw_SalesOrderLines
WHERE OrderYear = 2026
  AND OrderStatus <> N'Cancelled';

SELECT COUNT(DISTINCT d.ProductID) AS raw_all_products
FROM dbo.SalesOrderDetails AS d
JOIN dbo.SalesOrders AS so ON d.SalesOrderID = so.SalesOrderID
WHERE so.Status <> N'Cancelled';
*/