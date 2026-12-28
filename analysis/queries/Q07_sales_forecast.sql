
-- Q07: What sales can we expect in January 2027?

with MonthlySales as(
  select
    DATEFROMPARTS(year(so.OrderDate), month(so.OrderDate), 1) as sales_month,
    sum(sod.Quantity * sod.UnitPrice * (1 - sod.Discount)) as sales
  from [dbo].[SalesOrders] as so
  join [dbo].[SalesOrderDetails] as sod on so.SalesOrderID=sod.SalesOrderID
  where so.Status<>N'Cancelled' and so.OrderDate < '20261201'
  group by 
     DATEFROMPARTS(year(so.OrderDate), month(so.OrderDate), 1)
)
select
  sales_month,
  sales,
  cast(avg(sales) over(
   order by sales_month rows between 2 preceding and current row) as decimal (18,2)) moving_avg_3m
from MonthlySales
order by sales_month; 

