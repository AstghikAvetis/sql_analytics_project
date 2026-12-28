USE SparePartsExport;
GO
EXEC tSQLt.NewTestClass 'test_mart';
GO
CREATE PROCEDURE test_mart.[test fn_OrderBalance subtracts payments]
AS
BEGIN
    EXEC tSQLt.FakeTable 'dbo.SalesOrderDetails';
    EXEC tSQLt.FakeTable 'dbo.Payments';
    INSERT dbo.SalesOrderDetails (SalesOrderID, ProductID, Quantity, UnitPrice, Discount)
    VALUES (1, 1, 2, 100, 0.10);
    INSERT dbo.Payments (SalesOrderID, Amount) VALUES (1, 50);

    DECLARE @actual DECIMAL(18,2) = mart.fn_OrderBalance(1);
    EXEC tSQLt.AssertEquals @Expected = 130, @Actual = @actual;
END;
GO
CREATE PROCEDURE test_mart.[test vw_ProductProfit excludes cancelled orders]
AS
BEGIN
    EXEC tSQLt.FakeTable 'dbo.Products';
    EXEC tSQLt.FakeTable 'dbo.Categories';
    EXEC tSQLt.FakeTable 'dbo.Suppliers';
    EXEC tSQLt.FakeTable 'dbo.SalesOrders';
    EXEC tSQLt.FakeTable 'dbo.SalesOrderDetails';
    INSERT dbo.Categories (CategoryID, CategoryName) VALUES (1, N'Brakes');
    INSERT dbo.Suppliers (SupplierID, SupplierName) VALUES (1, N'Test');
    INSERT dbo.Products (ProductID, CategoryID, SupplierID, CostPrice) VALUES (1, 1, 1, 60);
    INSERT dbo.SalesOrders (SalesOrderID, Status) VALUES (1, N'Delivered'), (2, N'Cancelled');
    INSERT dbo.SalesOrderDetails (SalesOrderID, ProductID, Quantity, UnitPrice, Discount)
    VALUES (1, 1, 2, 100, 0), (2, 1, 5, 100, 0);

    DECLARE @actual DECIMAL(18,2) = (SELECT sales - cost FROM mart.vw_ProductProfit);
    EXEC tSQLt.AssertEquals @Expected = 80, @Actual = @actual;
END;
GO
EXEC tSQLt.Run 'test_mart';
