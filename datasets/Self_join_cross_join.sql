
# Step 1: Create Database
CREATE DATABASE CompanyDB;
USE CompanyDB;

# Step 2: Create Employees Table


CREATE TABLE Employees
(
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary INT,
    Manager_ID INT
);

# Step 3: Insert Data


INSERT INTO Employees
VALUES
(101,'Rahul','HR',50000,NULL),
(102,'Sneha','HR',35000,101),
(103,'Amit','Sales',45000,105),
(104,'Priya','Sales',38000,105),
(105,'Deepak','Sales',70000,NULL),
(106,'Kiran','IT',40000,107),
(107,'Anjali','IT',80000,NULL),
(108,'Rohit','IT',42000,107);



# Self Join

## **Show Employee Name and Their Manager Name**
SELECT
    E.Employee_Name AS Employee,
    M.Employee_Name AS Manager
FROM Employees E
LEFT JOIN Employees M
ON E.Manager_ID = M.Employee_ID;

## Another Self Join Example

# Show Employees working under **Deepak**.
SELECT
    E.Employee_Name,
    M.Employee_Name AS Manager
FROM Employees E
JOIN Employees M
ON E.Manager_ID = M.Employee_ID
WHERE M.Employee_Name = 'Deepak';


# Cross Join



## Departments Table
CREATE TABLE Departments
(
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(30)
);

## Insert Data

INSERT INTO Departments
VALUES
(1,'HR'),
(2,'Sales'),
(3,'IT');


# Cross Join Example

SELECT
    Employee_Name,
    Department_Name
FROM Employees
CROSS JOIN Departments;


