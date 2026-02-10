CREATE DATABASE HR_DB;
USE HR_DB;
UNLOCK TABLES;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    Bonus DECIMAL(10,2) NULL,
    HireDate DATE
);
INSERT INTO Employees
(EmployeeID, FirstName, LastName, Email, Department, Salary, Bonus, HireDate)
VALUES
(1, 'John', 'Smith', 'john.smith@company.com', 'HR', 25000.00, 2000.00, '2021-03-15'),
(2, 'Mary', 'Jones', 'mary.jones@company.com', 'IT', 35000.00, NULL, '2020-06-10'),
(3, 'David', 'Brown', 'david.brown@company.com', 'Finance', 42000.00, 3500.00, '2019-01-20'),
(4, 'Linda', 'White', 'linda.white@company.com', 'Marketing', 30000.00, NULL, '2022-09-05'),
(5, 'James', 'Taylor', 'james.taylor@company.com', 'IT', 38000.00, 2500.00, '2018-11-12');
SELECT MAX(Salary) AS HighestSalary
FROM Employees;
SELECT MIN(Salary) AS LowestSalary
FROM Employees;
SELECT AVG(Salary) AS AverageSalary
FROM Employees;
SELECT CURDATE() AS CurrentDate;
SELECT 
    EmployeeID,
    FirstName,
    CAST(Salary AS CHAR) AS Salary_As_Text
FROM Employees;
SELECT 
    EmployeeID,
    FirstName,
    DATE_FORMAT(HireDate, '%d %M %Y') AS Formatted_HireDate
FROM Employees;
SELECT 
    EmployeeID,
    FirstName,
    CONCAT('R ', CAST(Salary AS CHAR)) AS Salary_Display
FROM Employees;

SELECT 
    EmployeeID,
    FirstName,
    Salary,
    IF(Salary >= 35000, 'High Salary', 'Low Salary') AS Salary_Level
FROM Employees;
SELECT 
    EmployeeID,
    FirstName,
    IF(Bonus IS NULL, 'No Bonus', 'Bonus Received') AS Bonus_Status
FROM Employees;
SELECT 
    EmployeeID,
    FirstName,
    Department,
    CASE 
        WHEN Department = 'IT' THEN 'Technical Staff'
        WHEN Department = 'HR' THEN 'Human Resources'
        WHEN Department = 'Finance' THEN 'Finance Team'
        ELSE 'Other Department'
    END AS Department_Category
FROM Employees;
SELECT *
FROM Employees
WHERE Bonus IS NULL;
SELECT 
    EmployeeID,
    FirstName,
    Bonus,
    CASE 
        WHEN Bonus IS NULL THEN 'NULL'
        ELSE 'NOT NULL'
    END AS Bonus_Status
FROM Employees;






