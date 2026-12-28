--01 Salesperson performance month by month(excluding Cancelled orders) 

select
  year(so.OrderDate) as sales_year,
  month(so.OrderDate) as sales_month,
  e.EmployeeID,
  e.FirstName + N' ' + e.LastName as sales_person,
  cast(sum(sod.Quantity * sod.UnitPrice * (1 - sod.Discount)) as decimal(18,2)) as sales,
  rank() over (
      partition by year(so.OrderDate), month(so.OrderDate)
      order by sum(sod.Quantity * sod.UnitPrice * (1 - sod.Discount)) desc
  ) as month_rank,
  cast(sum(sum(sod.Quantity * sod.UnitPrice * (1 - sod.Discount))) over (
      partition by e.EmployeeID
      order by year(so.OrderDate),month(so.OrderDate)
  ) as decimal(18,2)
  ) as running_total  
from [dbo].[SalesOrders] as so
join [dbo].[SalesOrderDetails] as sod on so.SalesOrderID=sod.SalesOrderID
join [dbo].[Employees] as e on so.SalesPersonID=e.EmployeeID
where so.OrderDate>='20260101' and so.OrderDate<'20270101' and so.Status<>N'Cancelled'
GROUP BY 
  year(so.OrderDate),
  MONTH(so.OrderDate), 
  e.EmployeeID, 
  e.FirstName, 
  e.LastName
ORDER BY
  sales_year,
  sales_month,
  sales DESC;