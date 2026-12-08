-- #creating database datadigger.

CREATE DATABASE DataDigger;

USE DataDigger;

#creating table customers:-

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100)
);

INSERT INTO Customers VALUES
(1, 'Alice', 'alice@gmail.com', 'Delhi'),
(2, 'Rahul', 'rahul@gmail.com', 'Mumbai'),
(3, 'Priya', 'priya@gmail.com', 'Ahmedabad'),
(4, 'Aman', 'aman@gmail.com', 'Jaipur'),
(5, 'Neha', 'neha@gmail.com', 'Pune');

SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Surat'
WHERE CustomerID = 1;

DELETE FROM Customers
WHERE CustomerID = 5;


SELECT * FROM Customers
WHERE Name = 'Alice';

-- #creating table orders:-

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);


INSERT INTO Orders VALUES
(101, 1, CURRENT_DATE - INTERVAL 5 DAY, 16000),
(102, 2, CURRENT_DATE - INTERVAL 10 DAY, 3200),
(103, 1, CURRENT_DATE - INTERVAL 15 DAY, 3900),
(104, 3, CURRENT_DATE - INTERVAL 20 DAY, 19000),
(105, 5, CURRENT_DATE - INTERVAL 40 DAY, 500);


SELECT * FROM Orders;

SELECT * FROM Orders
WHERE CustomerID = 1;


UPDATE Orders
SET TotalAmount = 17000
WHERE OrderID = 101;


DELETE FROM Orders
WHERE OrderID = 105;


SELECT * FROM Orders
WHERE OrderDate >= CURRENT_DATE - INTERVAL 30 DAY
AND OrderDate <= CURRENT_DATE;


SELECT MAX(TotalAmount) AS Highest_Amount
FROM Orders;

SELECT MIN(TotalAmount) AS Lowest_Amount
FROM Orders;

SELECT AVG(TotalAmount) AS Average_Amount
FROM Orders;

-- #creating table products:-

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);


INSERT INTO Products VALUES
(1, 'Smartphone', 15000, 10),
(2, 'Mouse', 500, 25),
(3, 'Keyboard', 1200, 15),
(4, 'Headphones', 2000, 20),
(5, 'USB Cable', 300, 0);



SELECT * FROM Products
ORDER BY Price DESC;


UPDATE Products
SET Price = 15500
WHERE ProductID = 1;


DELETE FROM Products
WHERE Stock = 0;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;


SELECT MAX(Price) AS Highest_Price
FROM Products;


SELECT MIN(Price) AS Lowest_Price
FROM Products;

-- # creating table order deatils:-

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);



INSERT INTO OrderDetails VALUES
(1, 101, 1, 1, 15000),
(2, 101, 2, 2, 1000),
(3, 102, 3, 1, 1200),
(4, 103, 2, 3, 1500),
(5, 104, 4, 2, 4000);




SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails
WHERE OrderID = 101;



SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;


SELECT 
    Products.ProductName,
    SUM(OrderDetails.Quantity) AS Total_Ordered
FROM OrderDetails
JOIN Products
ON OrderDetails.ProductID = Products.ProductID
GROUP BY Products.ProductID, Products.ProductName
ORDER BY Total_Ordered DESC
LIMIT 3;



SELECT COUNT(*) AS Total_Sales
FROM OrderDetails
WHERE ProductID = 1;

# final checkout:-

SHOW DATABASES;

USE DataDigger;

SHOW TABLES;

DESC Customers;
DESC Orders;
DESC Products;
DESC OrderDetails;


SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;
