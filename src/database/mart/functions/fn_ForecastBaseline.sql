CREATE FUNCTION mart.fn_ForecastBaseline ()
RETURNS TABLE
AS
RETURN
(
    SELECT
        OrderYear,
        OrderMonth,
        OrderYearMonth,
        COUNT(DISTINCT SalesOrderID) AS OrderCount,
        CAST(SUM(NetLineRevenue) AS decimal(18, 2)) AS NetRevenue,
        CAST(SUM(LineCost) AS decimal(18, 2)) AS TotalCost,
        CAST(SUM(LineGrossProfit) AS decimal(18, 2)) AS GrossProfit
    FROM mart.vw_SalesOrderLines
    WHERE OrderStatus <> N'Cancelled'
      AND OrderYearMonth IN (N'2026-09', N'2026-10', N'2026-11')
    GROUP BY
        OrderYear,
        OrderMonth,
        OrderYearMonth
);

/*
SELECT *
FROM mart.fn_ForecastBaseline()
ORDER BY OrderYearMonth;
*/