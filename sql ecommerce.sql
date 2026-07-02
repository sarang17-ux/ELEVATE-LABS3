

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY(CustomerID) REFERENCES Customers(customer_Id),
    FOREIGN KEY(ProductID) REFERENCES Products(ProductID)
);
INSERT INTO Customers VALUES
(1,'Raj','Delhi'),
(2,'Aman','Mumbai'),
(3,'Priya','Lucknow'),
(4,'Neha','Delhi'),
(5,'Rohan','Pune');
INSERT INTO Products VALUES
(101,'Laptop','Electronics',50000),
(102,'Phone','Electronics',25000),
(103,'Shoes','Fashion',3000),
(104,'Watch','Accessories',5000),
(105,'Headphones','Electronics',2000);
INSERT INTO Orders VALUES
(1,1,101,1,'2024-01-10'),
(2,2,102,2,'2024-01-11'),
(3,1,103,3,'2024-01-15'),
(4,3,105,2,'2024-01-18'),
(5,5,104,1,'2024-01-20');
select * from products;
select * from customers;
SELECT * FROM Customers
WHERE City='Delhi';
SELECT *
FROM Products
ORDER BY Price DESC;

SELECT CustomerID,
COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY CustomerID;

SELECT
SUM(Quantity*Price) AS TotalSales
FROM Orders
JOIN Products
ON Orders.ProductID=Products.ProductID;

SELECT
Customers.CustomerName,
Orders.OrderID
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID=Orders.CustomerID;

DESCRIBE Customers;
DESCRIBE Orders;

SELECT
    Customers.customername,
    Products.ProductName,
    Orders.Quantity
FROM Orders
INNER JOIN Customers
    ON Orders.CustomerID = Customers.customer_Id
INNER JOIN Products
    ON Orders.ProductID = Products.ProductID;
    
SELECT
Products.ProductName,
Orders.OrderID
FROM Orders
RIGHT JOIN Products
ON Orders.ProductID=Products.ProductID;

CREATE VIEW Sales_View AS

SELECT
Customers.CustomerName,
Products.ProductName,
Orders.Quantity,
Products.Price,
Orders.Quantity*Products.Price AS TotalPrice

FROM Orders
JOIN Customers
ON Orders.CustomerID=Customers.CustomerID

JOIN Products
ON Orders.ProductID=Products.ProductID;
SELECT * FROM Sales_View;
