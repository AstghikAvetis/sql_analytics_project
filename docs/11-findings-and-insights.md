# Findings and insights

The data is invented for practice, so these findings show the method, not a real business. Amounts are in AED.

| ID | Finding | Evidence | Confidence | Recommendation |
|---|---|---|---|---|
| Q01 | 2026 sales are 1,388,180. Anna Qureshi leads (301,795), then Karen Smith (219,832) and Nour Aziz (217,973); Ali Ibrahim is lowest (16,007) | `usp_GetSalesByPerson` for 2026, to 20 December | Medium: December is not complete | Review the workload and customers of the lowest sellers before judging performance |
| Q02 | 33 of 60 products in stock had no sales since 1 July 2026; their stock value is 4,212,762 at cost | `Q02_slow_moving_stock.sql` | Medium: uses current cost price | Pause reordering these items and plan how to sell the highest-value ones |
| Q03 | Rack Boot Mercedes earns the most profit (142,498). Three of the top 10 have margins of only 20–24% | `vw_ProductProfit`, all years, freight excluded | Medium: uses current cost price | Review prices and supplier costs of the low-margin items |
| Q04 | 27 customers owe 1,437,572; 13 are over their credit limit | `fn_OrderBalance`, `Q04_customer_debts.sql` | High for this data | Follow up the largest debts and hold new credit for customers over the limit |
| Q05 | 15 warehouse items are below reorder level; topping up costs 233,109 from 11 suppliers | `Q05_reorder_report.sql` | Medium: stock is a single snapshot | Check transfers between warehouses before buying |
| Q06 | Average delivery: Sea 14.7 days, Air 15.1, Road 17.4 | 106 delivered shipments | Low: the data is random | Do not choose a shipping method from these results |
| Q07 | Forecast for January 2027 is 110,782 | 3-month average, September to November 2026 | Low: monthly sales vary widely | Use as a rough guide and compare with actual sales |
