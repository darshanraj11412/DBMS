CREATE DATABASE OnlineShoppingDB;
USE OnlineShoppingDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Address VARCHAR(200)
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    StockQuantity INT
);
CREATE TABLE Stores (
    StoreID INT PRIMARY KEY,
    StoreName VARCHAR(100),
    Location VARCHAR(100)
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    StoreID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (StoreID) REFERENCES Stores(StoreID)
);
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    Amount DECIMAL(10,2),
    PaymentDate DATE,
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
INSERT INTO Customers VALUES
(1, 'Arjun Sharma', 'arjun@gmail.com', '9876543210', 'Delhi'),
(2, 'Sneha Reddy', 'sneha@gmail.com', '9123456780', 'Mumbai'),
(3, 'Rohit Mehta', 'rohit@gmail.com', '9988776655', 'Bangalore'),
(4, 'Kavya Nair', 'kavya@gmail.com', '9012345678', 'Chennai'),
(5, 'Manoj Patil', 'manoj@gmail.com', '9123987654', 'Hyderabad');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000, 20),
(102, 'Smartphone', 'Electronics', 25000, 30),
(103, 'Sofa Set', 'Furniture', 15000, 10),
(104, 'Dining Table', 'Furniture', 12000, 5),
(105, 'Headphones', 'Electronics', 2000, 50);

INSERT INTO Stores VALUES
(1, 'TechWorld', 'Delhi'),
(2, 'MegaMart', 'Mumbai'),
(3, 'HomeStyle', 'Bangalore'),
(4, 'ShopSmart', 'Chennai'),
(5, 'ElectroHub', 'Hyderabad');

INSERT INTO Orders VALUES
(201, 1, 1, '2025-08-01'),
(202, 2, 2, '2025-08-02'),
(203, 3, 3, '2025-08-03'),
(204, 4, 4, '2025-08-04'),
(205, 5, 5, '2025-08-05');

INSERT INTO OrderDetails VALUES
(301, 201, 101, 1),
(302, 202, 102, 2),
(303, 203, 103, 1),
(304, 204, 104, 1),
(305, 205, 105, 3);

INSERT INTO Payments VALUES
(401, 201, 55000, '2025-08-01', 'Credit Card'),
(402, 202, 50000, '2025-08-02', 'UPI'),
(403, 203, 15000, '2025-08-03', 'Debit Card'),
(404, 204, 12000, '2025-08-04', 'Net Banking'),
(405, 205, 6000, '2025-08-05', 'Cash');

UPDATE Products
SET StockQuantity = StockQuantity - 2
WHERE ProductID = 102;

UPDATE Products
SET Price = Price * 1.10
WHERE ProductID IN (103, 104);  -- IDs of furniture products


DELETE FROM OrderDetails WHERE OrderID = 204;
DELETE FROM Payments WHERE OrderID = 204;  -- if applicable
DELETE FROM Orders WHERE OrderID = 204;


SELECT * FROM Customers;
SELECT * FROM Products;
SELECT O.OrderID, C.CustomerName, O.OrderDate, S.StoreName
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
JOIN Stores S ON O.StoreID = S.StoreID;
SELECT * FROM Payments;

