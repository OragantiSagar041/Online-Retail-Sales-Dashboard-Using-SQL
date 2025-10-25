create database sql_intern;
use sql_intern;
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15)
);

-- Create Categories table
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);

-- Create Products table
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- Create Orders table
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Create Order_Items table
CREATE TABLE Order_Items (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Create Payments table
CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    PaymentMethod VARCHAR(50),
    Amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Categories
INSERT INTO Categories (CategoryName) VALUES ('Electronics'), ('Books'), ('Clothing');

-- Products
INSERT INTO Products (ProductID, Name, Price, Stock, CategoryID)
VALUES 
  (1, 'Laptop', 1000.00, 10, 1),
  (2, 'Novel', 20.00, 100, 2),
  (3, 'T-Shirt', 15.00, 50, 3);


-- Customers
INSERT INTO Customers (Name, Email, Phone)
VALUES ('Alice', 'alice@example.com', '1234567890'),
       ('Bob', 'bob@example.com', '0987654321');

-- Orders
INSERT INTO Orders (CustomerID, TotalAmount)
VALUES (1, 1040.00),
       (2, 35.00);

-- Order_Items
INSERT INTO Order_Items (OrderID, ProductID, Quantity, Price)
VALUES (1, 1, 1, 1000.00),
       (1, 2, 2, 20.00),
       (2, 3, 2, 15.00);

SELECT * FROM Products;

INSERT INTO Payments (OrderID, PaymentMethod, Amount)
VALUES (1, 'Credit Card', 1040.00),
       (2, 'PayPal', 30.00);

SELECT o.OrderID, c.Name, c.Email, o.OrderDate, o.TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;

SELECT oi.OrderID, p.Name, oi.Quantity, oi.Price
FROM Order_Items oi
JOIN Products p ON oi.ProductID = p.ProductID
WHERE oi.OrderID = 1;

SELECT p.Name, SUM(oi.Quantity * oi.Price) AS TotalSales
FROM Order_Items oi
JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY p.Name;
SELECT * FROM Order_Items;
SELECT o.OrderID, p.PaymentMethod, p.Amount, p.PaymentDate
FROM Orders o
JOIN Payments p ON o.OrderID = p.OrderID;
