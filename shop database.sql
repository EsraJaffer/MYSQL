Create database shop;
use shop;

Create table customers(
CustomerID int auto_increment primary key ,
FirstName varchar(100),
LastName varchar(100),
Age varchar(100),
City varchar(100),
Country varchar(100),
Datejoined datetime);
  
describe customers;

create table orders(
OrderID int auto_increment primary key,
CustomerID int,
OrderDate Datetime, 
TotalAmount int);

insert into  customers (Firstname, LastName, Age, City , Country, Datejoined)
values
('Esra', 'Jaffer' , '18' , 'Kimberley', 'South Africa', '2025-06-08'),
('David' , 'Soloman', '20', 'Kimberley', 'South Africa', '2025-06-20'),
('MelViN' , 'Soloman', '28', 'Kimberley', 'South Africa', '2025-06-28'),
('Luna' , 'Soloman', '23', 'Kimberley', 'South Africa', '2025-09-16');
select * from customers;


insert into orders (   CustomerID ,OrderID  , OrderDate , TotalAmount)
values
( '2345' , '5689273','2025-11-05 07:05:00' , '2000'),
( '2346' , '1258293','2025-11-05 07:15:00' , '1000'),
( '2347' , '1468203','2025-11-05 07:25:00' , '200'),
( '2348' , '4598353','2025-11-05 07:40:00' , '2000');
select * from orders;

select (Firstname,LastName,City)
from customers
where country = 'USA';

select * from orders
order by TotalAmount desc;

select avg(TotalAmount)as AvarageOrderAmount
from orders;

 
/* tASK 2 */

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

UPDATE customers
SET City = 'USA'
WHERE CustomerID = 10;




INSERT INTO Products (ProductID, ProductName, Price) VALUES
(101, 'Laptop', 1200.00),
(102, 'Smartphone', 800.00),
(103, 'Tablet', 400.00),
(104, 'Headphones', 150.00),
(105, 'Mouse', 25.00),
(106, 'Keyboard', 45.00);

INSERT INTO Customers (CustomerID, FirstName, LastName, City) VALUES
(1, 'Alice', 'Smith', 'London'),
(2, 'Bob', 'Johnson', 'Paris'),
(3, 'Charlie', 'Brown', 'Berlin'),
(4, 'Kagisho ', 'Miller', 'Madrid'),
(5, 'Ethan', 'Davis', 'Rome'),
(10, 'Fiona', 'Taylor', 'Chicago');


INSERT INTO Orders (OrderID, CustomerID, OrderDate) VALUES
(1001, 1, '2025-09-01'),
(1002, 2, '2025-09-02'),
(1003, 3, '2025-09-05'),
(1004, 1, '2025-09-07'),
(1005, 4, '2025-09-10');


INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1001, 101, 1),  -- Alice buys Laptop
(1001, 105, 2),  -- Alice buys 2 Mice
(1002, 102, 1),  -- Bob buys Smartphone
(1002, 104, 1),  -- Bob buys Headphones
(1003, 103, 2),  -- Charlie buys 2 Tablets
(1004, 106, 1),  -- Alice buys Keyboard
(1005, 104, 3);  -- Diana buys 3 Headphones





