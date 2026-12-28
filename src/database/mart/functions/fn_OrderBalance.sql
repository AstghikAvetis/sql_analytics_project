CREATE FUNCTION mart.fn_OrderBalance (@SalesOrderID INT)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @Total DECIMAL(18,2), @Paid DECIMAL(18,2);

    SELECT @Total = SUM(Quantity * UnitPrice * (1 - Discount))
    FROM dbo.SalesOrderDetails
    WHERE SalesOrderID = @SalesOrderID;

    SELECT @Paid = SUM(Amount)
    FROM dbo.Payments
    WHERE SalesOrderID = @SalesOrderID;

    RETURN ISNULL(@Total, 0) - ISNULL(@Paid, 0);
END;