# Data dictionary: SparePartsExport

All tables are in the `dbo` schema. PK = primary key, FK = foreign key. PII = personal data; do not show it in results.

## Countries

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| CountryID | int | No | PK | Unique country ID | 1 |
| CountryName | nvarchar(60) | No |  | Country name | United Arab Emirates |
| Region | nvarchar(30) | No |  | World region, used for market analysis | Middle East |

## Departments

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| DepartmentID | int | No | PK | Unique department ID | 1 |
| DepartmentName | nvarchar(50) | No |  | Department name | Management |

## Employees

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| EmployeeID | int | No | PK | Unique employee ID | 1 |
| FirstName | nvarchar(40) | No |  | First name | Ahmed |
| LastName | nvarchar(40) | No |  | Last name | Sharma |
| DepartmentID | int | No | FK → Departments | Department the employee works in | 1 |
| JobTitle | nvarchar(50) | No |  | Job title | General Manager |
| ManagerID | int | Yes | FK → Employees | The employee's manager (empty for the General Manager) | 1 |
| HireDate | date | No |  | Date hired | 2021-08-19 |
| Salary | decimal(10,2) | No |  | Monthly salary in AED | 45000 |
| CommissionPct | decimal(4,2) | Yes |  | Commission as % of sales (sales persons only) | 2.0 |

## Warehouses

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| WarehouseID | int | No | PK | Unique warehouse ID | 1 |
| WarehouseName | nvarchar(50) | No |  | Warehouse name | Jebel Ali Main |
| City | nvarchar(40) | No |  | City of the warehouse | Dubai |

## Categories

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| CategoryID | int | No | PK | Unique category ID | 1 |
| CategoryName | nvarchar(50) | No |  | Product group, such as Engine or Brakes | Engine |

## Suppliers

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| SupplierID | int | No | PK | Unique supplier ID | 1 |
| SupplierName | nvarchar(80) | No |  | Supplier company name | Sakura Motors Supply |
| CountryID | int | No | FK → Countries | Supplier's country | 16 |
| Email | nvarchar(100) | Yes |  | Contact email (PII) | (masked) |
| Rating | int | Yes |  | Supplier rating from 1 (low) to 5 (high) | 5 |

## Products

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| ProductID | int | No | PK | Unique product ID | 1 |
| PartNumber | nvarchar(20) | No |  | Part number used in the business | ENG-1001 |
| ProductName | nvarchar(80) | No |  | Part name and car brand | Piston Set BMW |
| CategoryID | int | No | FK → Categories | Product group | 1 |
| SupplierID | int | No | FK → Suppliers | Supplier of the part | 1 |
| CarBrand | nvarchar(30) | No |  | Car brand the part is for | BMW |
| CostPrice | decimal(10,2) | No |  | Current purchase cost per unit, AED | 818 |
| SalePrice | decimal(10,2) | No |  | Current list selling price per unit, AED | 1370.92 |
| IsActive | bit | No |  | 1 = still sold, 0 = discontinued | 1 |

## Customers

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| CustomerID | int | No | PK | Unique customer ID | 1 |
| CompanyName | nvarchar(80) | No |  | Customer company name | Caspian Motors |
| CountryID | int | No | FK → Countries | Customer's country | 4 |
| ContactName | nvarchar(80) | No |  | Contact person (PII) | (masked) |
| Email | nvarchar(100) | Yes |  | Contact email (PII) | (masked) |
| CreditLimit | decimal(12,2) | No |  | Maximum debt allowed, AED | 50000 |
| RegisteredDate | date | No |  | Date the customer was registered | 2024-09-24 |

## Inventory

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| WarehouseID | int | No | PK, FK → Warehouses | Warehouse holding the stock | 1 |
| ProductID | int | No | PK, FK → Products | Product in stock | 1 |
| Quantity | int | No |  | Units currently in stock | 40 |
| ReorderLevel | int | No |  | Stock level used to decide when to reorder | 30 |

## PurchaseOrders

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| PurchaseOrderID | int | No | PK | Unique purchase order ID | 1 |
| SupplierID | int | No | FK → Suppliers | Supplier ordered from | 10 |
| EmployeeID | int | No | FK → Employees | Employee who placed the order | 25 |
| WarehouseID | int | No | FK → Warehouses | Warehouse receiving the goods | 1 |
| OrderDate | date | No |  | Date ordered | 2024-03-10 |
| ReceivedDate | date | Yes |  | Date goods arrived (empty if not yet received) | 2024-04-01 |

## PurchaseOrderDetails

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| PurchaseOrderID | int | No | PK, FK → PurchaseOrders | Purchase order | 1 |
| ProductID | int | No | PK, FK → Products | Product ordered | 29 |
| Quantity | int | No |  | Units ordered | 186 |
| UnitCost | decimal(10,2) | No |  | Cost per unit on this order, AED | 393 |

## SalesOrders

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| SalesOrderID | int | No | PK | Unique sales order ID | 1 |
| CustomerID | int | No | FK → Customers | Customer who ordered | 28 |
| SalesPersonID | int | No | FK → Employees | Sales person responsible | 10 |
| OrderDate | date | No |  | Date ordered | 2024-01-03 |
| Status | nvarchar(20) | No |  | New, Shipped, Delivered or Cancelled | Delivered |

## SalesOrderDetails

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| SalesOrderID | int | No | PK, FK → SalesOrders | Sales order | 1 |
| ProductID | int | No | PK, FK → Products | Product sold | 22 |
| Quantity | int | No |  | Units sold | 42 |
| UnitPrice | decimal(10,2) | No |  | Price per unit before discount, AED | 880.03 |
| Discount | decimal(4,2) | No |  | Discount as a fraction (0.05 = 5%) | 0 |

## Shipments

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| ShipmentID | int | No | PK | Unique shipment ID | 1 |
| SalesOrderID | int | No | FK → SalesOrders | Sales order shipped | 1 |
| WarehouseID | int | No | FK → Warehouses | Warehouse shipped from | 2 |
| EmployeeID | int | No | FK → Employees | Warehouse employee who handled it | 19 |
| ShipDate | date | No |  | Date shipped | 2024-01-08 |
| DeliveryDate | date | Yes |  | Date delivered (empty if on the way) | 2024-01-29 |
| ShippingMethod | nvarchar(10) | No |  | Sea, Air or Road | Sea |
| FreightCost | decimal(10,2) | No |  | Shipping cost, AED | 738 |

## Payments

| Column | Type | Nullable | Key | Business meaning | Example |
|---|---|---|---|---|---|
| PaymentID | int | No | PK | Unique payment ID | 1 |
| SalesOrderID | int | No | FK → SalesOrders | Sales order being paid | 1 |
| PaymentDate | date | No |  | Date paid | 2024-01-23 |
| Amount | decimal(12,2) | No |  | Amount paid, AED | 48895.05 |
| Method | nvarchar(20) | No |  | Bank Transfer, Letter of Credit, Cash or Cheque | Cash |
