# Analysis catalog

Queries are in `analysis/queries/`.

| ID | Query file | Object used | Output | Status |
|---|---|---|---|---|
| Q01 | Q01_sales_team_performance.sql | mart.usp_GetSalesByPerson | Table by month and sales person | Query done; dashboard to do |
| Q02 | Q02_slow_moving_stock.sql | none (tables) | Stock list with value | Query done; dashboard to do |
| Q03 | Q03_product_profitability.sql | mart.vw_ProductProfit | Top 10 bar chart | Query done; dashboard to do |
| Q04 | Q04_customer_debts.sql | mart.fn_OrderBalance | Debt table with limit status | Query done; dashboard to do |
| Q05 | Q05_reorder_report.sql | none (temp table) | Reorder list and supplier totals | Query done; dashboard to do |
| Q06 | Q06_delivery_time.sql | none (tables) | Delivery days table | Query done; dashboard to do |
| Q07 | Q07_sales_forecast.sql | none (CTE) | Line chart with forecast | Query done; dashboard to do |
