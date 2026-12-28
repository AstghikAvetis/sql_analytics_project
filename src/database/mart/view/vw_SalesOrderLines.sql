
CREATE VIEW mart.vw_SalesOrderLines
AS
SELECT
    so.SalesOrderID,
    so.CustomerID,
    so.SalesPersonID,
    so.OrderDate,
    YEAR(so.OrderDate) AS OrderYear,
    MONTH(so.OrderDate) AS OrderMonth,
    CONVERT(char(7), so.OrderDate, 120) AS OrderYearMonth,
    so.Status AS OrderStatus,
    sod.ProductID,
    p.PartNumber,
    p.ProductName,
    p.CategoryID,
    p.SupplierID,
    p.CarBrand,
    sod.Quantity,
    sod.UnitPrice,
    sod.Discount,
    CAST(
        sod.Quantity * sod.UnitPrice * (1.0 - sod.Discount)
        AS decimal(18, 2)
    ) AS NetLineRevenue,
    CAST(
        sod.Quantity * p.CostPrice
        AS decimal(18, 2)
    ) AS LineCost,
    CAST(
        (sod.Quantity * sod.UnitPrice * (1.0 - sod.Discount)) - (sod.Quantity * p.CostPrice)
        AS decimal(18, 2)
    ) AS LineGrossProfit
FROM dbo.SalesOrders AS so
INNER JOIN dbo.SalesOrderDetails AS sod
    ON sod.SalesOrderID = so.SalesOrderID
INNER JOIN dbo.Products AS p
    ON p.ProductID = sod.ProductID;
GO