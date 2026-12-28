# Data profiling report: SparePartsExport

## Row counts
15 tables, 1,050 rows. The counts match the load script.

## Missing values

| Table.Column | Rows | Missing | Missing % | Finding | Action |
|---|---|---|---|---|---|
| Customers.Email | 50 | 5 | 10.0 | Contact data gap | No effect on Q01–Q07; report to Sales |
| Suppliers.Email | 20 | 2 | 10.0 | Contact data gap | Report to Purchasing |
| Suppliers.Rating | 20 | 1 | 5.0 | Supplier not rated | Show as "Not rated" |
| Employees.ManagerID | 30 | 1 | 3.3 | Expected: General Manager has no manager | Use LEFT JOIN to keep this row |
| Employees.CommissionPct | 30 | 20 | 66.7 | Expected: only the 10 sales persons earn commission | Treat as 0 |
| Shipments.DeliveryDate | 109 | 3 | 2.8 | Checked: all 3 orders have status Shipped, so they are on the way | Exclude from delivery time analysis |
| PurchaseOrders.ReceivedDate | 40 | 0 | 0.0 | All purchase orders received | None |

## Impossible values

| Check | Bad rows | Result |
|---|---|---|
| Price below cost | 0 | Passed |
| Quantity zero or negative | 0 | Passed |
| Delivered before shipped | 0 | Passed |
| Shipped before ordered | 0 | Passed |

## Conclusion
No errors found in the checks above. The data is ready for analysis; the missing emails and one supplier rating are gaps to report.
