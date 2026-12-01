# 🗃️ Data Digger — SQL Database Management System

<p align="center">
  <b>Explore • Manage • Analyze Data with MySQL</b>
</p>

<p align="center">
  ![MySQL](https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge&logo=mysql)
  ![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge)
  ![Status](https://img.shields.io/badge/Project-Completed-success?style=for-the-badge)
</p>

---

## 📌 About The Project

**Data Digger** is a SQL Database Management Project developed using MySQL.

This project focuses on managing customer information, orders, products, and order details using SQL queries.

It demonstrates database creation, table management, inserting records, updating data, deleting records, filtering, sorting, and data analysis.

## 🎯 Project Objectives

- Create and manage a MySQL database.
- Store customer and product information.
- Manage customer orders and order details.
- Perform INSERT, UPDATE and DELETE operations.
- Retrieve data using SELECT queries.
- Analyze sales using aggregate functions.
- Connect multiple tables using JOIN.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management |
| SQL | Query Language |
| MySQL Workbench | SQL Development Environment |

## 🗂️ Database Structure

**Database Name:** `project_1`

This project contains four tables:

| Table Name | Description |
|---|---|
| Customers | Stores customer details |
| Orders | Stores order information |
| Products | Stores product details |
| OrderDetails | Stores order and product details |

## 🔗 Database Relationships

- `Customers.CustomerID` → `Orders.CustomerID`
- `Orders.OrderID` → `OrderDetails.OrderID`
- `Products.ProductID` → `OrderDetails.ProductID`

## 💻 SQL Queries Used

### 1️⃣ Create Database

```sql
CREATE DATABASE IF NOT EXISTS project_1;

SHOW DATABASES;

USE project_1;
```

### 2️⃣ Create Customers Table

```sql
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(200)
);
```

### 3️⃣ Insert Customer Records

```sql
INSERT IGNORE INTO Customers VALUES
(1,'Vency','vency@gmail.com','Ankleshwar'),
(2,'Jiya','jiya@gmail.com','Surat'),
(3,'Dhruvi','dhruvi@gmail.com','Ahmedabad'),
(4,'Priya','priya@gmail.com','Vadodara'),
(5,'Riya','riya@gmail.com','Bharuch');

SELECT * FROM Customers;
```

### 4️⃣ Update Customer Details

```sql
UPDATE Customers
SET Address = 'Mumbai'
WHERE CustomerID = 1;

SELECT * FROM Customers;
```

### 5️⃣ Delete Customer Records

```sql
DELETE FROM Customers
WHERE CustomerID = 5;
```

### 6️⃣ Create Orders Table

```sql
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);
```

### 7️⃣ Insert Orders

```sql
INSERT IGNORE INTO Orders VALUES
(101,1,CURDATE(),2500),
(102,2,CURDATE(),3500),
(103,3,CURDATE(),1800),
(104,4,CURDATE(),4500),
(105,1,CURDATE(),3000);

SELECT * FROM Orders;
```

### 8️⃣ Update Order Amount

```sql
UPDATE Orders
SET TotalAmount = 5000
WHERE OrderID = 101;
```

### 9️⃣ Delete Order

```sql
DELETE FROM Orders
WHERE OrderID = 105;
```

### 🔟 Create Products Table

```sql
CREATE TABLE IF NOT EXISTS Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);
```

### 1️⃣1️⃣ Insert Products

```sql
INSERT IGNORE INTO Products VALUES
(201,'Laptop',45000,10),
(202,'Mobile',15000,20),
(203,'Keyboard',800,15),
(204,'Mouse',500,30),
(205,'Headphones',1200,0);

SELECT * FROM Products;
```

### 1️⃣2️⃣ Sort Products by Price

```sql
SELECT * FROM Products
ORDER BY Price DESC;
```

### 1️⃣3️⃣ Update Product Price

```sql
UPDATE Products
SET Price = 18000
WHERE ProductID = 202;
```

### 1️⃣4️⃣ Delete Out-of-Stock Products

```sql
DELETE FROM Products
WHERE Stock = 0;
```

### 1️⃣5️⃣ Create OrderDetails Table

```sql
CREATE TABLE IF NOT EXISTS OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
```

### 1️⃣6️⃣ Insert Order Details

```sql
INSERT IGNORE INTO OrderDetails VALUES
(1,101,201,1,2500),
(2,102,202,2,3500),
(3,103,203,2,1800),
(4,104,204,9,4500),
(5,105,202,2,3000);

SELECT * FROM OrderDetails;
```

### 1️⃣7️⃣ Calculate Total Revenue

```sql
SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;
```

### 1️⃣8️⃣ Top 3 Selling Products

```sql
SELECT
Products.ProductName,
SUM(OrderDetails.Quantity) AS Total_Quantity
FROM OrderDetails
JOIN Products
ON OrderDetails.ProductID = Products.ProductID
GROUP BY Products.ProductID, Products.ProductName
ORDER BY Total_Quantity DESC
LIMIT 3;
```

## 📸 Project Screenshots

### Screenshot 1 — Database & Tables

![Database Screenshot]()

### Screenshot 2 — Customers & Orders

![Customers Screenshot](screenshots/screenshot-2.png)

### Screenshot 3 — Products & Order Details

![Products Screenshot](screenshots/screenshot-3.png)

### Screenshot 4 — SQL Queries & Output

![SQL Output Screenshot](screenshots/screenshot-4.png)

## 🎥 Project Demo Video

▶️ [Click Here to Watch Project Demo](YOUR_VIDEO_LINK_HERE)

## 📁 Project Structure

```text
Data-Digger-SQL/
│
├── project1.sql
├── README.md
│
└── screenshots/
    ├── screenshot-1.png
    ├── screenshot-2.png
    ├── screenshot-3.png
    └── screenshot-4.png
```

## 📚 SQL Concepts Covered

- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT
- UPDATE
- DELETE
- WHERE
- ORDER BY
- BETWEEN
- GROUP BY
- JOIN
- SUM()
- MAX()
- MIN()
- AVG()
- COUNT()
- PRIMARY KEY
- FOREIGN KEY

## 🌟 Learning Outcomes

Through this project, I gained practical experience in:

- Relational database management.
- SQL query writing and execution.
- Data manipulation and retrieval.
- Table relationships and foreign keys.
- Data analysis using aggregate functions.

---

<p align="center">
  <b>✨ Created with MySQL & SQL | Happy Coding! 💙</b>
</p>
