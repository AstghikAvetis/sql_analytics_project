-- Q05: What should we reorder, and how much will it cost?

WITH StockByProduct as (
  select 
    ProductID,
    sum(Quantity) as product_on_hand,
    max(ReorderLevel) as reorder_level
  from [dbo].[Inventory]
  group by ProductID 
)
select
  p.ProductID,
  p.PartNumber,
  p.ProductName,
  s.product_on_hand,
  s.reorder_level,
  (s.reorder_level - product_on_hand) as units_to_order,
  cast((s.reorder_level - s.product_on_hand) * p.CostPrice as decimal(18, 2)) as estimated_reorder_cost
from StockByProduct as s 
inner join [dbo].[Products] as p on s.ProductID=p.ProductID
where p.IsActive=1 and s.product_on_hand<=s.reorder_level
order by
  estimated_reorder_cost desc;