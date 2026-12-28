CREATE TABLE dbo.Countries (
  CountryID INT PRIMARY KEY, CountryName NVARCHAR(60) NOT NULL UNIQUE, Region NVARCHAR(30) NOT NULL
);
GO
CREATE TABLE dbo.Departments (
  DepartmentID INT PRIMARY KEY, DepartmentName NVARCHAR(50) NOT NULL
);
GO
CREATE TABLE dbo.Employees (
  EmployeeID INT PRIMARY KEY, FirstName NVARCHAR(40) NOT NULL, LastName NVARCHAR(40) NOT NULL,
  DepartmentID INT NOT NULL REFERENCES Departments, JobTitle NVARCHAR(50) NOT NULL, ManagerID INT NULL REFERENCES Employees,
  HireDate DATE NOT NULL, Salary DECIMAL(10,2) NOT NULL, CommissionPct DECIMAL(4,2) NULL
);
GO
CREATE TABLE dbo.Warehouses (
  WarehouseID INT PRIMARY KEY, WarehouseName NVARCHAR(50) NOT NULL, City NVARCHAR(40) NOT NULL
);
GO
CREATE TABLE dbo.Categories (
  CategoryID INT PRIMARY KEY, CategoryName NVARCHAR(50) NOT NULL
);
GO
CREATE TABLE dbo.Suppliers (
  SupplierID INT PRIMARY KEY, SupplierName NVARCHAR(80) NOT NULL, CountryID INT NOT NULL REFERENCES Countries,
  Email NVARCHAR(100) NULL, Rating INT NULL CHECK (Rating BETWEEN 1 AND 5)
);
GO
CREATE TABLE dbo.Products (
  ProductID INT PRIMARY KEY, PartNumber NVARCHAR(20) NOT NULL UNIQUE, ProductName NVARCHAR(80) NOT NULL,
  CategoryID INT NOT NULL REFERENCES Categories, SupplierID INT NOT NULL REFERENCES Suppliers, CarBrand NVARCHAR(30) NOT NULL,
  CostPrice DECIMAL(10,2) NOT NULL, SalePrice DECIMAL(10,2) NOT NULL, IsActive BIT NOT NULL
);
GO
CREATE TABLE dbo.Customers (
  CustomerID INT PRIMARY KEY, CompanyName NVARCHAR(80) NOT NULL, CountryID INT NOT NULL REFERENCES Countries,
  ContactName NVARCHAR(80) NOT NULL, Email NVARCHAR(100) NULL, CreditLimit DECIMAL(12,2) NOT NULL, RegisteredDate DATE NOT NULL
);
GO
CREATE TABLE dbo.Inventory (
  WarehouseID INT NOT NULL REFERENCES Warehouses, ProductID INT NOT NULL REFERENCES Products,
  Quantity INT NOT NULL, ReorderLevel INT NOT NULL, PRIMARY KEY (WarehouseID, ProductID)
);
GO
CREATE TABLE dbo.PurchaseOrders (
  PurchaseOrderID INT PRIMARY KEY, SupplierID INT NOT NULL REFERENCES Suppliers, EmployeeID INT NOT NULL REFERENCES Employees,
  WarehouseID INT NOT NULL REFERENCES Warehouses, OrderDate DATE NOT NULL, ReceivedDate DATE NULL
);
GO
CREATE TABLE dbo.PurchaseOrderDetails (
  PurchaseOrderID INT NOT NULL REFERENCES PurchaseOrders, ProductID INT NOT NULL REFERENCES Products,
  Quantity INT NOT NULL, UnitCost DECIMAL(10,2) NOT NULL, PRIMARY KEY (PurchaseOrderID, ProductID)
);
GO
CREATE TABLE dbo.SalesOrders (
  SalesOrderID INT PRIMARY KEY, CustomerID INT NOT NULL REFERENCES Customers, SalesPersonID INT NOT NULL REFERENCES Employees,
  OrderDate DATE NOT NULL, Status NVARCHAR(20) NOT NULL CHECK (Status IN (N'New', N'Shipped', N'Delivered', N'Cancelled'))
);
GO
CREATE TABLE dbo.SalesOrderDetails (
  SalesOrderID INT NOT NULL REFERENCES SalesOrders, ProductID INT NOT NULL REFERENCES Products,
  Quantity INT NOT NULL, UnitPrice DECIMAL(10,2) NOT NULL, Discount DECIMAL(4,2) NOT NULL, PRIMARY KEY (SalesOrderID, ProductID)
);
GO
CREATE TABLE dbo.Shipments (
  ShipmentID INT PRIMARY KEY, SalesOrderID INT NOT NULL REFERENCES SalesOrders, WarehouseID INT NOT NULL REFERENCES Warehouses,
  EmployeeID INT NOT NULL REFERENCES Employees, ShipDate DATE NOT NULL, DeliveryDate DATE NULL,
  ShippingMethod NVARCHAR(10) NOT NULL, FreightCost DECIMAL(10,2) NOT NULL
);
GO
CREATE TABLE dbo.Payments (
  PaymentID INT PRIMARY KEY, SalesOrderID INT NOT NULL REFERENCES SalesOrders, PaymentDate DATE NOT NULL,
  Amount DECIMAL(12,2) NOT NULL, Method NVARCHAR(20) NOT NULL
);
GO
