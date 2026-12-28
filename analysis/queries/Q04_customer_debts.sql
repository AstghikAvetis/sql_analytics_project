
-- Q04: Which customers owe us money? (excluding cancelled orders)

WITH OrderDebt AS (
    SELECT
     CustomerID,
     mart.fn_OrderBalance(SalesOrderID) AS balance
    FROM dbo.SalesOrders
    WHERE Status <> N'Cancelled'
)
SELECT
    c.CompanyName,
    SUM(od.balance) AS total_debt,
    c.CreditLimit,
    CASE
        WHEN SUM(od.balance) > c.CreditLimit THEN N'Over limit'
        ELSE N'Within limit'
    END AS limit_status
FROM OrderDebt AS od
INNER JOIN dbo.Customers AS c
    ON od.CustomerID = c.CustomerID
WHERE od.balance >= 1
GROUP BY
    c.CustomerID,
    c.CompanyName,
    c.CreditLimit
ORDER BY total_debt DESC;