CREATE TABLE Customers (
  CustomerID int,
  CustomerName varchar(255),
  ContactName varchar(255),
  Country varchar(255),
  City varchar(255)
);

CREATE TABLE Orders (
  OrderID int,
  CustomerID int,
  OrderDate datetime,
  Total decimal(10, 2)
);

CREATE TABLE Products (
  ProductID int,
  ProductName varchar(255),
  UnitPrice decimal(10, 2)
);

CREATE TABLE OrderDetails (
  OrderID int,
  ProductID int,
  Quantity int,
  UnitPrice decimal(10, 2)
);

INSERT INTO Customers (CustomerID, CustomerName, ContactName, Country, City)
VALUES
(1, 'John Doe', 'John Doe', 'USA', 'New York'),
(2, 'Jane Doe', 'Jane Doe', 'Canada', 'Toronto'),
(3, 'Bob Smith', 'Bob Smith', 'UK', 'London');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, Total)
VALUES
(1, 1, '2020-01-01', 100.00),
(2, 2, '2020-01-15', 200.00),
(3, 3, '2020-02-01', 50.00);

INSERT INTO Products (ProductID, ProductName, UnitPrice)
VALUES
(1, 'Product A', 10.00),
(2, 'Product B', 20.00),
(3, 'Product C', 30.00);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 10, 10.00),
(1, 2, 5, 20.00),
(2, 2, 10, 20.00),
(3, 3, 2, 30.00);

SELECT 
  c.CustomerName,
  o.OrderID,
  o.OrderDate,
  SUM(od.Quantity * od.UnitPrice) AS Total
FROM 
  Customers c
JOIN 
  Orders o ON c.CustomerID = o.CustomerID
JOIN 
  OrderDetails od ON o.OrderID = od.OrderID
GROUP BY 
  c.CustomerName, o.OrderID, o.OrderDate
HAVING 
  SUM(od.Quantity * od.UnitPrice) > 100;

CREATE INDEX idx_CustomerID ON Customers (CustomerID);
CREATE INDEX idx_OrderID ON Orders (OrderID);
CREATE INDEX idx_ProductID ON Products (ProductID);

SELECT 
  c.CustomerName,
  o.OrderID,
  p.ProductName,
  od.Quantity,
  od.UnitPrice
FROM 
  Customers c
JOIN 
  Orders o ON c.CustomerID = o.CustomerID
JOIN 
  OrderDetails od ON o.OrderID = od.OrderID
JOIN 
  Products p ON od.ProductID = p.ProductID
WHERE 
  o.OrderDate BETWEEN '2020-01-01' AND '2020-12-31'
ORDER BY 
  c.CustomerName, o.OrderID;

CREATE VIEW CustomerOrders AS
SELECT 
  c.CustomerName,
  o.OrderID,
  o.OrderDate,
  SUM(od.Quantity * od.UnitPrice) AS Total
FROM 
  Customers c
JOIN 
  Orders o ON c.CustomerID = o.CustomerID
JOIN 
  OrderDetails od ON o.OrderID = od.OrderID
GROUP BY 
  c.CustomerName, o.OrderID, o.OrderDate;

SELECT * FROM CustomerOrders WHERE Total > 100;