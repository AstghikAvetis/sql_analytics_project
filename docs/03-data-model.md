# Data model

All tables are in the `dbo` schema. Columns are described in `04-data-dictionary.md`.

```mermaid
erDiagram
    Countries ||--o{ Customers : CountryID
    Countries ||--o{ Suppliers : CountryID
    Departments ||--o{ Employees : DepartmentID
    Employees ||--o{ Employees : ManagerID
    Categories ||--o{ Products : CategoryID
    Suppliers ||--o{ Products : SupplierID
    Customers ||--o{ SalesOrders : CustomerID
    Employees ||--o{ SalesOrders : SalesPersonID
    SalesOrders ||--o{ SalesOrderDetails : SalesOrderID
    Products ||--o{ SalesOrderDetails : ProductID
    SalesOrders ||--o{ Shipments : SalesOrderID
    Warehouses ||--o{ Shipments : WarehouseID
    Employees ||--o{ Shipments : EmployeeID
    SalesOrders ||--o{ Payments : SalesOrderID
    Warehouses ||--o{ Inventory : WarehouseID
    Products ||--o{ Inventory : ProductID
    Suppliers ||--o{ PurchaseOrders : SupplierID
    Employees ||--o{ PurchaseOrders : EmployeeID
    Warehouses ||--o{ PurchaseOrders : WarehouseID
    PurchaseOrders ||--o{ PurchaseOrderDetails : PurchaseOrderID
    Products ||--o{ PurchaseOrderDetails : ProductID
```

## Grain (what one row means)

| Table | One row is |
|---|---|
| SalesOrders | one customer order |
| SalesOrderDetails | one product on one sales order |
| PurchaseOrderDetails | one product on one purchase order |
| Inventory | one product in one warehouse, current stock |
| Shipments | one shipment of a sales order |
| Payments | one payment for a sales order |
