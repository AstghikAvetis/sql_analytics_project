--Q02: Products with stock on hand and no sales since July 2026(Cancelled status exluded)
select
  p.PartNumber,
  p.ProductName,
  sum(i.Quantity) as total_Quantity,
  sum(i.Quantity * p.CostPrice) as stock_value
from [dbo].[Products] as p
join [dbo].[Inventory] as i on p.ProductID=i.ProductID
where not exists (
  select 1
  from [dbo].[SalesOrderDetails] as sod
  join [dbo].[SalesOrders] as so on sod.SalesOrderID=so.SalesOrderID 
  where sod.ProductID=p.ProductID and so.OrderDate>='20260701' and so.Status<>N'Cancelled'
  )
GROUP BY
  p.ProductID,
  p.PartNumber,
  p.ProductName      
HAVING SUM(i.Quantity) > 0
ORDER BY stock_value DESC;