CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName NVARCHAR(100)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName NVARCHAR(100),
    DepartmentID INT NULL,  -- Nullable to allow employees without a department
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Departments VALUES (1, 'HR'), (2, 'IT'), (3, 'Finance');

INSERT INTO Employees VALUES 
(101, 'Alice', 1, 60000),
(102, 'Bob', 2, 75000),
(103, 'Charlie', NULL, 50000), -- No department
(104, 'Diana', 3, 80000),
(105, 'Eve', 2, 72000);

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
RIGHT JOIN Departments d ON e.DepartmentID = d.DepartmentID;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
FULL OUTER JOIN Departments d ON e.DepartmentID = d.DepartmentID;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
CROSS JOIN Departments d;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    ManagerID INT NULL
);

INSERT INTO Employees VALUES
(1, 'Alice', NULL),      -- Alice is the CEO, no manager
(2, 'Bob', 1),           -- Bob reports to Alice
(3, 'Charlie', 1),       -- Charlie reports to Alice
(4, 'David', 2),         -- David reports to Bob
(5, 'Emma', 2),          -- Emma reports to Bob
(6, 'Frank', 3);     

SELECT 
    E.EmpName AS Employee,
    M.EmpName AS Manager
FROM Employees E
LEFT JOIN Employees M
    ON E.ManagerID = M.EmpID;  -- self join

-- PART 2 -----------Union---------------------

-- Create first table
CREATE TABLE Employees_US (
    EmpID INT,
    EmpName VARCHAR(50),
    City VARCHAR(50)
);

-- Insert data into Employees_US
INSERT INTO Employees_US VALUES
(1, 'Alice', 'New York'),
(2, 'Bob', 'Chicago'),
(3, 'Charlie', 'Boston');

-- Create second table
CREATE TABLE Employees_UK (
    EmpID INT,
    EmpName VARCHAR(50),
    City VARCHAR(50)
);

-- Insert data into Employees_UK
INSERT INTO Employees_UK VALUES
(4, 'David', 'London'),
(5, 'Emma', 'Manchester'),
(6, 'Alice', 'London'); -- Note: Alice appears in both tables

SELECT EmpName, City FROM Employees_US
UNION
SELECT EmpName, City FROM Employees_UK;

SELECT EmpName, City FROM Employees_US
UNION ALL
SELECT EmpName, City FROM Employees_UK;

-- ------------Aggregate functions-------------------

-- Create table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    Product VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    SaleDate DATE
);

-- Insert sample data
INSERT INTO Sales VALUES
(1, 'Laptop', 2, 800.00, '2025-12-01'),
(2, 'Laptop', 1, 850.00, '2025-12-02'),
(3, 'Phone', 5, 300.00, '2025-12-01'),
(4, 'Phone', 2, 320.00, '2025-12-03'),
(5, 'Tablet', 3, 400.00, '2025-12-02');


SELECT COUNT(*) AS TotalSales
FROM Sales;

SELECT SUM(Quantity) AS TotalQuantity
FROM Sales;

SELECT AVG(Price) AS AveragePrice
FROM Sales;

SELECT MIN(Price) AS LowestPrice,
       MAX(Price) AS HighestPrice
FROM Sales;


---------- Group by- and having clause-------------------------------

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Product VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, 'Alice', 'Laptop', 2, 800.00),
(2, 'Bob', 'Laptop', 1, 850.00),
(3, 'Alice', 'Phone', 3, 300.00),
(4, 'Charlie', 'Tablet', 2, 400.00),
(5, 'Bob', 'Phone', 1, 320.00),
(6, 'Alice', 'Laptop', 1, 820.00);

SELECT CustomerName,
       COUNT(*) AS NumOrders,
       SUM(Quantity) AS TotalUnits,
       SUM(Quantity * Price) AS TotalSpent
FROM Orders
GROUP BY CustomerName;

SELECT CustomerName,
       COUNT(*) AS NumOrders,
       SUM(Quantity) AS TotalUnits,
       SUM(Quantity * Price) AS TotalSpent
FROM Orders
GROUP BY CustomerName
HAVING CustomerName='Alice'

SELECT CustomerName,
       COUNT(*) AS NumOrders,
       SUM(Quantity) AS TotalUnits,
       SUM(Quantity * Price) AS TotalSpent
FROM Orders
GROUP BY CustomerName
HAVING COUNT(*)>2;

-- Can you select a column from the table without having that in group by  -  no

-- SELECT Product, CustomerName,
--        COUNT(*) AS NumOrders,
--        SUM(Quantity) AS TotalUnits,
--        SUM(Quantity * Price) AS TotalSpent
-- FROM Orders
-- GROUP BY CustomerName;  -- This wont work as Product is not the part of group  by


SELECT * FROM Orders ORDER BY PRICE ASC;

SELECT * FROM Orders ORDER BY PRICE DESC;

SELECT DISTINCT CustomerName FROM ORDERS;

SELECT TOP 1 * FROM ORDERS ORDER BY PRICE DESC;

SELECT CUSTOMERNAME, ISNULL(PRICE,0) AS PRICE FROM ORDERS;  -- RETURNS 0 IF PRICE IS NULL

SELECT * FROM Orders WHERE CUSTOMERNAME LIKE 'a%';

SELECT * FROM Orders WHERE CUSTOMERNAME LIKE '%e';

SELECT * FROM Orders WHERE CUSTOMERNAME LIKE '%o%';

SELECT 
    OrderID,
    CustomerName,
    Product,
    Price,
    CASE 
        WHEN Price < 400 THEN 'Low Price'
        WHEN Price >= 200 THEN 'High Price'
        ELSE 'Unknown'
    END AS PriceCategory
FROM Orders;

SELECT * FROM ORDERS WHERE PRICE > 200 AND PRICE <= 400;

SELECT * FROM ORDERS WHERE PRICE BETWEEN 200 AND 400;


-----------SUB QUERY------------

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE Employees2 (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary DECIMAL(10,2)
);

-- Insert sample data
INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

INSERT INTO Employees2 VALUES
(101, 'Alice', 1, 50000),
(102, 'Bob', 2, 60000),
(103, 'Charlie', 2, 55000),
(104, 'David', 3, 70000),
(105, 'Emma', 1, 45000);

SELECT EmpName, Salary
FROM Employees2
WHERE Salary > (SELECT AVG(Salary) FROM Employees2);

SELECT EmpName, Salary, DeptID
FROM Employees2 as E
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees2
    WHERE DeptID = E.DeptID
);


-------------Find nth highest----------------------

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(101, 'Alice', 1, 50000),
(102, 'Bob', 2, 60000),
(103, 'Charlie', 2, 55000),
(104, 'David', 3, 70000),
(105, 'Emma', 1, 45000);


select Salary from Employees; 

SELECT TOP 1 Salary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary) FROM Employees
)
ORDER BY Salary DESC;

select top 1 * from 
(SELECT top 2 SALARY FROM Employees ORDER BY SALARY DESC) as innerQuery 
order by salary asc;

select top 1 salary from employees order by salary desc


declare @nth INT=3;
SELECT O1.SALARY FROM EMPLOYEES As o1 where 
@nth=(select count(*) from employees as i1 where o1.Salary <= i1.Salary );

declare @mth INT=3;
SELECT distinct Salary
FROM Employees
ORDER BY Salary DESC
OFFSET @mth-1 ROWS FETCH NEXT 1 ROW ONLY;


----------CTE---------------


-------------------------Window functions--------------


-----------------Remove duplicates -------------------


--- If we have unique Id
CREATE TABLE Peoples (
    ID INT,
    Name VARCHAR(50)
);

INSERT INTO Peoples VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'Alice'),    -- duplicate name
(5, 'David'),
(6, 'Bob'),      -- duplicate name
(7, 'Emma'),
(8, 'Alice');  

select * from Peoples;

--step 1 
select Max(ID), Name from Peoples
group by name

--step 2
delete from peoples where id not in (select Max(ID) from Peoples
group by name);


-----If we dont have unique Id---------------


CREATE TABLE People (
    Name VARCHAR(50)
);


INSERT INTO People VALUES
('Alice'),
('Bob'),
('Charlie'),
('Alice'),   -- duplicate
('David'),
('Bob'),     -- duplicate
('Emma'),
('Alice');   -- duplicate


select Name from People group by Name 
having Count(*) > 1
order by name;

select Name from People group by Name 
having Count(*) = 1
order by name;

--Method 1 
delete baseTable from 
(select ROW_NUMBER() over (partition by name order by name) as RowNumber, Name from People) as baseTable
where RowNumber > 1;

--Method 2 uisng CTE
WITH UNIQUERECORDTABLE AS
(select ROW_NUMBER() over (partition by name order by name) as RowNumber, Name from People)
DELETE FROM UNIQUERECORDTABLE WHERE RowNumber > 1;

------------------------------

