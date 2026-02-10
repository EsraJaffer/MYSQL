CREATE DATABASE CompanyDB;
USE CompanyDB;
CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) ,
    LastName VARCHAR(50) ,
    Email VARCHAR(100) ,
    JobTitle VARCHAR(50),
    Salary DECIMAL(10,2),
    HireDate DATE,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO Employees (FirstName, LastName, Email, JobTitle, Salary, HireDate)
VALUES
('John', 'Doe', 'john.doe@company.com', 'Developer', 25000.00, '2022-03-15'),
('Sarah', 'Smith', 'sarah.smith@company.com', 'Manager', 35000.00, '2021-07-10'),
('Michael', 'Brown', 'michael.brown@company.com', 'Analyst', 28000.00, '2023-01-05');


SELECT * 
FROM Employees
WHERE HireDate > '2022-01-01';

SELECT * 
FROM Employees
WHERE YEAR(HireDate) = 2023;

SELECT 
    FirstName,
    LastName,
    TIMESTAMPDIFF(YEAR, HireDate, CURDATE()) AS YearsOfService
FROM Employees;

SELECT CURDATE() AS Today, NOW() AS CurrentDateTime;
SELECT 
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;

SELECT * 
FROM Employees
WHERE Email LIKE '%company%';

SELECT 
    UPPER(JobTitle) AS JobTitleUppercase
FROM Employees;

SELECT 
    FirstName,
    LENGTH(FirstName) AS NameLength
FROM Employees;
CREATE DATABASE CompanyDB;
USE CompanyDB;


CREATE TABLE Employee (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    Salary DECIMAL(10,2),
    HireDate DATE
);

INSERT INTO Employee (FirstName, LastName, Department, Email, Salary, HireDate)
VALUES
('John', 'Doe', 'IT', 'john.doe@company.com', 30000.00, '2021-03-15'),
('Sarah', 'Smith', 'HR', 'sarah.smith@company.com', 28000.00, '2022-06-10'),
('Michael', 'Brown', 'Finance', 'michael.brown@company.com', 35000.00, '2020-11-05'),
('Linda', 'Johnson', 'IT', 'linda.johnson@company.com', 32000.00, '2023-01-20'),
('David', 'Miller', 'Marketing', 'david.miller@company.com', 27000.00, '2022-08-18');

SELECT FirstName, LastName, HireDate
FROM Employees;
SELECT *
FROM Employees
WHERE YEAR(HireDate) > 2021;
SELECT *
FROM Employees
WHERE MONTH(HireDate) = 8;



SELECT CURDATE() AS CurrentDate;


SELECT NOW() AS CurrentDateTime;


SELECT 
    FirstName,
    LastName,
    TIMESTAMPDIFF(YEAR, HireDate, CURDATE()) AS YearsWorked
FROM Employees;


SELECT 
    FirstName,
    LastName,
    YEAR(HireDate) AS HireYear
FROM Employees;



  
SELECT FirstName, Department
FROM Employees;


SELECT *
FROM Employees
WHERE Department = 'IT';


SELECT Email
FROM Employees;


SELECT 
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;

SELECT 
    UPPER(Email) AS EmailUppercase
FROM Employees;


SELECT 
    Department,
    LEFT(Department, 4) AS DepartmentShort
FROM Employees;


SELECT *
FROM Employees
WHERE LastName LIKE 'S%';




SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department;

SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;

SELECT Department, COUNT(*) AS Employees
FROM Employees
GROUP BY Department;

SELECT YEAR(HireDate) AS HireYear, COUNT(*) AS Employees
FROM Employees
GROUP BY YEAR(HireDate);

SELECT 
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary,
    AVG(Salary) AS AverageSalary
FROM Employees;

SELECT COUNT(DISTINCT Department) AS DepartmentCount
FROM Employees;

SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 1;

SELECT Department, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 35000;
SELECT *
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);
SELECT *
FROM Employees
WHERE HireDate > (SELECT MIN(HireDate) FROM Employees);
SELECT *
FROM Employees
WHERE Salary >
    (SELECT AVG(Salary) FROM Employees WHERE Department = 'IT');
SELECT *
FROM Employees
WHERE Department IN (
    SELECT Department
    FROM Employees
    GROUP BY Department
    HAVING AVG(Salary) > 35000
);
SELECT *
FROM Employees e1
WHERE EXISTS (
    SELECT 1
    FROM Employees e2
    WHERE e2.Department = e1.Department
      AND e2.Salary > e1.Salary
);

CREATE VIEW EmployeeSummary AS
SELECT 
    CONCAT(FirstName, ' ', LastName) AS FullName,
    Department,
    Salary
FROM Employees;
SELECT Department, AvgSalary
FROM (
    SELECT Department, AVG(Salary) AS AvgSalary
    FROM Employees
    GROUP BY Department
) AS DeptAvg;

WITH DeptSummary AS (
    SELECT Department, AVG(Salary) AS AvgSalary
    FROM Employees
    GROUP BY Department
)
SELECT e.*
FROM Employees e
JOIN DeptSummary d
ON e.Department = d.Department
WHERE e.Salary > d.AvgSalary;
SELECT FirstName FROM Employees WHERE Department = 'IT'
UNION
SELECT FirstName FROM Employees WHERE Salary > 35000;

SELECT FirstName FROM Employees WHERE Department = 'IT'
UNION ALL
SELECT FirstName FROM Employees WHERE Salary > 35000;

SELECT *
FROM Employees
WHERE Department = 'IT'
AND EmployeeID NOT IN (
    SELECT EmployeeID FROM Employees WHERE Salary > 35000
);
SELECT *
FROM Employees
WHERE Department = 'IT'
AND Salary > 35000;

SELECT *,
RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS SalaryRank
FROM Employees;
SELECT *,
ROW_NUMBER() OVER (ORDER BY HireDate) AS HireOrder
FROM Employees;
SELECT *,
LAG(Salary) OVER (ORDER BY Salary) AS PreviousSalary,
LEAD(Salary) OVER (ORDER BY Salary) AS NextSalary
FROM Employees;

SELECT *,
SUM(Salary) OVER (ORDER BY HireDate) AS RunningTotal
FROM Employees;
SELECT *,
SUM(Salary) OVER (PARTITION BY Department) AS DeptTotalSalary
FROM Employees;
SELECT
SUM(CASE WHEN Department = 'IT' THEN Salary ELSE 0 END) AS IT_Total,
SUM(CASE WHEN Department = 'HR' THEN Salary ELSE 0 END) AS HR_Total,
SUM(CASE WHEN Department = 'Finance' THEN Salary ELSE 0 END) AS Finance_Total
FROM Employees;
SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department WITH ROLLUP;

DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN DeptName VARCHAR(50))
BEGIN
    SELECT * FROM Employees
    WHERE Department = DeptName;
END $$

DELIMITER ;
CALL GetEmployeesByDepartment('IT');
CALL GetEmployeesByDepartment('HR');
DELIMITER $$

CREATE PROCEDURE SalaryCheck()
BEGIN
    DECLARE counter INT DEFAULT 1;

    WHILE counter <= 3 DO
        IF counter = 1 THEN
            SELECT 'First Loop' AS Message;
        ELSE
            SELECT 'Loop Running' AS Message;
        END IF;
        SET counter = counter + 1;
    END WHILE;
END $$

DELIMITER ;
DELIMITER $$

CREATE PROCEDURE DynamicDeptQuery(IN dept VARCHAR(50))
BEGIN
    SET @sql = CONCAT(
        'SELECT * FROM Employees WHERE Department = "', dept, '"'
    );
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END $$

DELIMITER ;
DELIMITER $$

CREATE PROCEDURE SafeInsert()
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'An error occurred during execution' AS ErrorMessage;
    END;

    INSERT INTO Employees(EmployeeID)
    VALUES (1); 
END $$

DELIMITER ;
USE HR_DB;

-- 1. Start a new transaction
START TRANSACTION;

-- 2. Increase the salary of one employee
UPDATE Employees
SET Salary = Salary + 2000
WHERE EmployeeID = 1;

-- 3. Verify the change (before commit)
SELECT EmployeeID, Salary
FROM Employees
WHERE EmployeeID = 1;

-- 4. Commit the transaction
COMMIT;

-- 5. Verify the data is permanently saved
SELECT EmployeeID, Salary
FROM Employees
WHERE EmployeeID = 1;


USE HR_DB;

-- ==============================
-- PART A: BASIC TRANSACTION CONTROL
-- ==============================

-- Task A1: COMMIT example
START TRANSACTION;

UPDATE Employees
SET Salary = Salary + 2000
WHERE EmployeeID = 1;

-- Verify change before commit
SELECT EmployeeID, Salary FROM Employees WHERE EmployeeID = 1;

COMMIT;

-- Verify permanent save
SELECT EmployeeID, Salary FROM Employees WHERE EmployeeID = 1;


-- Task A2: ROLLBACK example
START TRANSACTION;

UPDATE Employees
SET Department = 'Finance'
WHERE EmployeeID = 2;

-- Verify change before rollback
SELECT EmployeeID, Department FROM Employees WHERE EmployeeID = 2;

ROLLBACK;

-- Verify change was NOT saved
SELECT EmployeeID, Department FROM Employees WHERE EmployeeID = 2;


-- ==============================
-- PART B: TRANSACTIONS WITH ERROR HANDLING
-- ==============================

DELIMITER $$

CREATE PROCEDURE Transaction_With_Error()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred. Transaction rolled back.' AS Message;
    END;

    START TRANSACTION;

    -- Valid update
    UPDATE Employees
    SET Salary = Salary + 1000
    WHERE EmployeeID = 3;

    -- Invalid operation (duplicate primary key)
    INSERT INTO Employees (EmployeeID, FirstName)
    VALUES (1, 'Duplicate');

    COMMIT;
END $$

DELIMITER ;

-- Execute (will rollback)
CALL Transaction_With_Error();


-- Successful transaction with error handling
DELIMITER $$

CREATE PROCEDURE Transaction_Success()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred. Transaction rolled back.' AS Message;
    END;

    START TRANSACTION;

    UPDATE Employees
    SET Salary = Salary + 1500
    WHERE EmployeeID = 4;

    UPDATE Employees
    SET Bonus = 3000
    WHERE EmployeeID = 5;

    COMMIT;

    SELECT 'Transaction committed successfully.' AS Message;
END $$

DELIMITER ;

-- Execute successful transaction
CALL Transaction_Success();


-- ==============================
-- PART C: XACT_ABORT (MYSQL EQUIVALENT EXPLANATION)
-- ==============================

/*
NOTE:
SET XACT_ABORT ON/OFF is NOT supported in MySQL.
In MySQL:
- Runtime errors DO NOT automatically rollback transactions
- You MUST use HANDLERS to enforce atomicity
- With handlers, behavior is similar to XACT_ABORT ON
*/


-- ==============================
-- PART D: REFLECTION (WRITTEN ANSWERS)
-- ==============================

/*
1. Transactions are important in an HR system because they ensure data
   accuracy when updating sensitive employee information such as salary
   and department.

2. Without transactions, partial updates may occur, leading to data
   inconsistency and incorrect employee records.

3. ROLLBACK should be used when an error occurs or when changes should
   not be saved to maintain data integrity.
*/
