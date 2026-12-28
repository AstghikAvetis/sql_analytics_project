-- Q06: How long does delivery take, by shipping method and country?

select
  sh.ShippingMethod,
  co.CountryName,
  count(*) as shipments,
  cast(avg(1.0 * datediff(day, sh.ShipDate, sh.DeliveryDate)) as decimal (5,1)) as avg_days,
  min(datediff(day, sh.ShipDate, sh.DeliveryDate)) as min_days,
  max(datediff(day, sh.ShipDate, sh.DeliveryDate)) as max_days,
  cast(avg(sh.FreightCost) as decimal (18,2)) as avg_freight
from [dbo].[Shipments] as sh
join [dbo].[SalesOrders] as so on sh.SalesOrderID=so.SalesOrderID
join [dbo].[Customers] as c on so.CustomerID=c.CustomerID
join [dbo].[Countries] as co on c.CountryID=co.CountryID
where sh.DeliveryDate is not null
group by 
  sh.ShippingMethod,
  co.CountryName
order by 
  sh.ShippingMethod,
  avg_days desc;