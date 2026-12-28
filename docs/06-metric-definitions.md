# Metric definitions

Cancelled orders are excluded from all sales, profit and debt metrics. Currency: AED.

| Metric | Definition | Formula | Used in | Owner |
|---|---|---|---|---|
| Sales | Value of ordered goods after discount | `SUM(Quantity * UnitPrice * (1 - Discount))` | Q01, Q03, Q04, Q07 | Sales Manager |
| Cost | Cost of the goods sold, at current cost price | `SUM(Quantity * CostPrice)` | Q03 | Finance Manager |
| Profit | Sales minus cost (freight not included) | `Sales - Cost` | Q03 | Finance Manager |
| Margin % | Share of sales kept as profit | `100.0 * Profit / NULLIF(Sales, 0)` | Q03 | Finance Manager |
| Stock value | Value of goods in stock at cost | `SUM(Quantity * CostPrice)` | Q02 | Warehouse Manager |
| Debt | Unpaid amount of an order; below 1 AED counts as paid | `Sales - ISNULL(Paid, 0)` | Q04 | Finance Manager |
| Reorder quantity | Units missing to reach the reorder level | `ReorderLevel - Quantity`, where `Quantity < ReorderLevel` | Q05 | Purchasing Manager |
| Delivery days | Days from shipping to delivery, delivered shipments only | `AVG(1.0 * DATEDIFF(day, ShipDate, DeliveryDate))` | Q06 | Warehouse Manager |
| Forecast | Expected sales for January 2027 | Average monthly Sales, September to November 2026 | Q07 | Sales Manager |
