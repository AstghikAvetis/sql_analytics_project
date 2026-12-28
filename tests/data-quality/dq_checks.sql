USE SparePartsExport;
GO
SELECT 'DQ01' AS rule_id, COUNT(*) AS bad_rows FROM dbo.Products WHERE SalePrice < CostPrice
UNION ALL
SELECT 'DQ02', COUNT(*) FROM dbo.SalesOrderDetails WHERE Quantity <= 0
UNION ALL
SELECT 'DQ03', COUNT(*) FROM dbo.Shipments WHERE DeliveryDate < ShipDate
UNION ALL
SELECT 'DQ04', COUNT(*)
FROM dbo.Shipments AS sh
JOIN dbo.SalesOrders AS so ON so.SalesOrderID = sh.SalesOrderID
WHERE sh.ShipDate < so.OrderDate
UNION ALL
SELECT 'DQ05', COUNT(*)
FROM dbo.Shipments AS sh
JOIN dbo.SalesOrders AS so ON so.SalesOrderID = sh.SalesOrderID
WHERE sh.DeliveryDate IS NULL AND so.Status <> N'Shipped'
UNION ALL
SELECT 'DQ06', COUNT(*)
FROM (SELECT SalesOrderID, SUM(Amount) AS Paid FROM dbo.Payments GROUP BY SalesOrderID) AS p
JOIN (SELECT SalesOrderID, SUM(Quantity * UnitPrice * (1 - Discount)) AS Total
      FROM dbo.SalesOrderDetails GROUP BY SalesOrderID) AS o
  ON o.SalesOrderID = p.SalesOrderID
WHERE p.Paid > o.Total + 1
UNION ALL
SELECT 'DQ07', COUNT(*)
FROM dbo.SalesOrders AS so
WHERE so.Status = N'Cancelled'
  AND (EXISTS (SELECT 1 FROM dbo.Payments AS p WHERE p.SalesOrderID = so.SalesOrderID)
    OR EXISTS (SELECT 1 FROM dbo.Shipments AS s WHERE s.SalesOrderID = so.SalesOrderID))
UNION ALL
SELECT 'DQ08', COUNT(*) FROM dbo.SalesOrderDetails WHERE Discount < 0 OR Discount > 1;
