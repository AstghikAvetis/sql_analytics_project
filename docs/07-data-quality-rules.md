# Data quality rules

Run `tests/data-quality/dq_checks.sql`. Every rule must return 0 bad rows.

| Rule | Table | Rule | If it fails |
|---|---|---|---|
| DQ01 | Products | SalePrice is not below CostPrice | Report to Purchasing |
| DQ02 | SalesOrderDetails | Quantity is above 0 | Stop analysis |
| DQ03 | Shipments | DeliveryDate is not before ShipDate | Exclude and report |
| DQ04 | Shipments | ShipDate is not before OrderDate | Exclude and report |
| DQ05 | Shipments | Only Shipped orders may have no DeliveryDate | Check with Warehouse |
| DQ06 | Payments | Total paid is not above the order value (1 AED tolerance) | Check with Finance |
| DQ07 | SalesOrders | Cancelled orders have no payments or shipments | Check with Sales and Finance |
| DQ08 | SalesOrderDetails | Discount is between 0 and 1 (the column is `NOT NULL`) | Stop analysis |

Primary and foreign keys in the database already prevent duplicate IDs and missing references.
