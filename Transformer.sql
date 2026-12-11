-- PROJECT - 2: DATA TRANSFORMER 

-- CREATE DATABASE
CREATE DATABASE IF NOT EXISTS DataTransformer;
USE DataTransformer;

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE  if EXISTS Employees;

-- 1. CREATE CUSTOMER TABLE
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT ,
    FirstName VARCHAR(30) NOT NULL ,
    LastName VARCHAR(30) NOT NULL ,
    Email VARCHAR(30) NOT NULL ,
    RegistrationDate DATE  NOT NULL
);

INSERT INTO Customers 
(CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'John', 'Doe', 'john.doe@gmail.com', '2025-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@gmail.com', '2024-04-10'),
(3, 'Princy', 'Pansuriya', 'princy.pansuriya@gmail.com', '2023-01-12'),
(4, 'Kunal', 'Vaghela', 'kunal.vaghela@gmail.com', '2022-04-01');

-- 2. CREATE ORDERS TABLE
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY ,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
);

INSERT INTO Orders 
(OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2026-02-08', 150.50 ),
(102, 2, '2026-05-15', 200.50),
(103, 3, '2025-04-20', 1200.00),
(104, 4, '2024-12-10', 500.50);

-- 3. CREATE EMPLOYEES TABLE
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Department VARCHAR(30) NOT NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);

INSERT INTO Employees 
(EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-05', 50000.00),
(2, 'Rahul', 'Verma', 'IT', '2022-06-10', 55000.00),
(3, 'Kajal', 'Mehta', 'Finance', '2023-02-15', 60000.00),
(4, 'Priya', 'Shingh', 'HR', '2024-04-10', 40000.00
);

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Employees;

-- =============================================================
-- QUERIES- 1 TO 9 - JOINS, SUBQUERY, DATE
-- =============================================================

-- 1. INNER JOIN: 
SELECT Customers.FirstName, Customers.LastName, Orders.OrderID, Orders.TotalAmount
FROM Customers
INNER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- 2. LEFT JOIN: 
SELECT Customers.FirstName, Orders.OrderID, Orders.TotalAmount
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- 3. RIGHT JOIN: 
SELECT Customers.FirstName, Orders.OrderID, Orders.TotalAmount
FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- 4. FULL OUTER JOIN: 
SELECT Customers.FirstName, Orders.OrderID FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID
UNION
SELECT Customers.FirstName, Orders.OrderID FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- 5. SUBQUERY: 
SELECT FirstName, LastName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders));

-- 6. SUBQUERY: 
SELECT FirstName, LastName, Salary FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- 7. YEAR AND MONTH:
SELECT OrderID, YEAR(OrderDate) AS OrderYear, MONTH(OrderDate) AS OrderMonth FROM Orders;

-- 8. DIFFERENCE IN DAYS
SELECT OrderID, DATEDIFF(CURDATE(), OrderDate) AS DaysAgo FROM Orders;

-- 9. DATE IN DD-MMM-YYYY FORMAT:
SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate FROM Orders;

-- ==========================================
-- QUERIES 10 TO 17 - STRING, WINDOW, CASE
-- ==========================================

-- 10. FULL NAME
SELECT CONCAT(FirstName, ' ', LastName) AS FullName FROM Customers;

-- 11. REPLACE STRING
SELECT REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName FROM Customers;

-- 12. UPPER / LOWER
SELECT UPPER(FirstName) AS FirstName_Caps, LOWER(LastName) AS LastName_Small FROM Customers;

-- 13. TRIM
SELECT TRIM(Email) AS CleanEmail FROM Customers;

-- 14. RUNNING TOTAL - WINDOW FUNCTION
SELECT OrderID, TotalAmount,
SUM(TotalAmount) OVER (ORDER BY OrderDate) AS RunningTotal
FROM Orders;

-- 15. RANK
SELECT OrderID, TotalAmount,
RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

-- 16. DISCOUNT - CASE
SELECT OrderID, TotalAmount,
CASE
    WHEN TotalAmount > 1000 THEN '10% off'
    WHEN TotalAmount > 500 THEN '5% off'
    ELSE 'No Discount'
END AS Discount
FROM Orders;

-- 17. SALARY - CASE
SELECT FirstName, LastName, Salary,
CASE
    WHEN Salary >= 55000 THEN 'High'
    WHEN Salary >= 50000 THEN 'Medium'
    ELSE 'Low'
END AS SalaryCategory
FROM Employees;




