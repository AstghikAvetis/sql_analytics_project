CREATE PROCEDURE mart.usp_GetSalesByPerson
    @Year INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT YEAR(so.OrderDate) AS sales_year,
           MONTH(so.OrderDate) AS sales_month,
           e.EmployeeID,
           e.FirstName + N' ' + e.LastName AS sales_person,
           SUM(sod.Quantity * sod.UnitPrice * (1 - sod.Discount)) AS sales,
           RANK() OVER (
               PARTITION BY YEAR(so.OrderDate), MONTH(so.OrderDate)
               ORDER BY SUM(sod.Quantity * sod.UnitPrice * (1 - sod.Discount)) DESC
           ) AS month_rank,
           SUM(SUM(sod.Quantity * sod.UnitPrice * (1 - sod.Discount))) OVER (
               PARTITION BY e.EmployeeID
               ORDER BY MONTH(so.OrderDate)
           ) AS running_total
    FROM dbo.SalesOrders AS so
    JOIN dbo.SalesOrderDetails AS sod ON so.SalesOrderID = sod.SalesOrderID
    JOIN dbo.Employees AS e ON so.SalesPersonID = e.EmployeeID
    WHERE so.OrderDate >= DATEFROMPARTS(@Year, 1, 1)
      AND so.OrderDate <  DATEFROMPARTS(@Year + 1, 1, 1)
      AND so.Status <> N'Cancelled'
    GROUP BY YEAR(so.OrderDate), MONTH(so.OrderDate),
             e.EmployeeID, e.FirstName, e.LastName
    ORDER BY sales_year, sales_month, sales DESC;
END;
GO

