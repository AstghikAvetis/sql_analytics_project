# Project charter: Spare Parts Export Analytics

## Problem
Management has data on sales, payments and stock, but no regular view of who is selling, which products are profitable, who owes money and what to reorder.

## Stakeholders
| Role | What they need |
|---|---|
| General Manager (decision maker) | Overall sales and profit |
| Sales Manager | Sales person performance |
| Finance Manager | Customer debts and credit limits |
| Purchasing Manager | Slow-moving stock and reorder list |
| Warehouse Manager | Stock levels by warehouse and delivery times |

## In scope
- Sales, products, customers, payments and inventory
- Shipments and delivery time
- A simple sales forecast for the next month /  A simple sales forecast for January 2027
- Sales data from January 2024 to 20 December 2026
- Business questions Q01–Q07

## Out of scope
- Loading data into SQL Server
- Advanced forecasting models

## Rules
- Sales = `Quantity * UnitPrice * (1 - Discount)`
- Cancelled orders are excluded
- Delivery days = `DeliveryDate - ShipDate`, delivered shipments only
- Forecast = average sales of the last 3 full months (September to November 2026)
- Cost and stock value use the product's current `CostPrice`
- No email addresses or contact names in results

## Success criteria
- Q01–Q07 are each answered by a tested query
- One dashboard shows the main results
- Findings are written down with evidence
