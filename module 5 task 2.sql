CREATE DATABASE CompanySalesDB;
USE CompanySalesDB;
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    StockQty INT
);
INSERT INTO Products (ProductID, ProductName, Price, StockQty)
VALUES
(1, 'Laptop', 12000.00, 10),
(2, 'Mouse', 250.00, 50),
(3, 'Keyboard', 450.00, 30);

INSERT INTO Products (ProductID, ProductName, Price, StockQty)
VALUES (2, 'Mouse', 275.00, 60)
ON DUPLICATE KEY UPDATE
    Price = VALUES(Price),
    StockQty = VALUES(StockQty);

SELECT * FROM Products;

DELIMITER $$

CREATE PROCEDURE UpdateStock (
    IN p_ProductID INT,
    IN p_Quantity INT
)
BEGIN
    UPDATE Products
    SET StockQty = p_Quantity
    WHERE ProductID = p_ProductID;
END $$

DELIMITER ;
CALL UpdateStock(1, 20);
CALL UpdateStock(3, 40);
SELECT * FROM Products;
LOCK TABLES Products WRITE;
UPDATE Products
SET Price = 13500.00
WHERE ProductID = 1;

SELECT * FROM Products;
