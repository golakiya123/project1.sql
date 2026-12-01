CREATE DATABASE IF NOT EXISTS project_1;

SHOW DATABASES;

USE project_1;

-----Customers Table---------------------

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(200)
);
    
INSERT IGNORE INTO Customers VALUES
(1,'Vency','vency@gmail.com','Ankleshwar'),
(2,'Jiya','jiya@gmail.com','Surat'),
(3,'Dhruvi','dhruvi@gmail.com','Ahmedabad'),
(4,'Priya','priya@gmail.com','Vadodara'),
(5,'Riya','riya@gmail.com','Bharuch');
SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Mumbai'
WHERE CustomerID = 1;
SELECT * FROM Customers;

DELETE FROM Customers
WHERE CustomerID = 5;
SELECT * FROM Customers;


--------------Orders table---------------------------------

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

SELECT * FROM Orders;

INSERT IGNORE INTO Orders VALUES
(101,1,CURDATE(),2500),
(102,2,CURDATE(),3500),
(103,3,CURDATE(),1800),
(104,4,CURDATE(),4500),
(105,1,CURDATE(),3000);
SELECT * FROM Orders;

USE project_1;

SELECT * FROM Orders
WHERE CustomerID = 1;
SELECT * FROM Orders;

UPDATE Orders
SET TotalAmount = 5000
WHERE OrderID = 101;
SELECT * FROM Orders;

DELETE FROM Orders
WHERE OrderID = 105;
SELECT * FROM Orders;

SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

SELECT
MAX(TotalAmount) AS Highest_Amount,
MIN(TotalAmount) AS Lowest_Amount,
AVG(TotalAmount) AS Average_Amount
FROM Orders;
SELECT * FROM Orders;


----------Products Table----------------------------

CREATE TABLE IF NOT EXISTS Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);
SELECT * FROM Products;

INSERT IGNORE INTO Products VALUES
(201,'Laptop',45000,10),
(202,'Mobile',15000,20),
(203,'Keyboard',800,15),
(204,'Mouse',500,30),
(205,'Headphones',1200,0);
SELECT * FROM Products;

SELECT * FROM Products
ORDER BY Price DESC;
SELECT * FROM Products;

UPDATE Products
SET Price = 18000
WHERE ProductID = 202;
SELECT * FROM Products;

DELETE FROM Products
WHERE Stock = 0;
SELECT * FROM Products;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;
SELECT * FROM Products;

SELECT
MAX(Price) AS Highest_Price,
MIN(Price) AS Lowest_Price
FROM Products;
SELECT * FROM Products;


-----------------OrderDetails Table-----------------

CREATE TABLE IF NOT EXISTS OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT IGNORE INTO OrderDetails VALUES
(1,101,201,1,2500),
(2,102,202,2,3500),
(3,103,203,2,1800),
(4,104,204,9,4500),
(5,105,202,2,3000);
SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails
WHERE OrderID = 101;
SELECT * FROM OrderDetails;

SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

SELECT
Products.ProductName,
SUM(OrderDetails.Quantity) AS Total_Quantity
FROM OrderDetails
JOIN Products
ON OrderDetails.ProductID = Products.ProductID
GROUP BY Products.ProductID, Products.ProductName
ORDER BY Total_Quantity DESC
LIMIT 3;
SELECT * FROM OrderDetails;

SELECT COUNT(*) AS Total_Sales
FROM OrderDetails
WHERE ProductID = 202;


SELECT * FROM Customers;

SELECT * FROM Orders;

SELECT * FROM Products;

SELECT * FROM OrderDetails;


-------Delete Records at Last----------------

DELETE FROM OrderDetails
WHERE OrderID = 105;

DELETE FROM Orders
WHERE OrderID = 105;

SELECT * FROM Orders;

SELECT * FROM OrderDetails;

