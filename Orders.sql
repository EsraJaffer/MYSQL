
-- To create database
Create Database RetailStore;
-- selecting database
USE Retailstore ;
Create table Orders(
order_id Int Primary Key,
customer_id Int Not Null,
Amount float (10,2),
status Varchar(20)
);
show Tables;
Insert Into Orders(order_id,customer_id,Amount,status)
Values
(1,001,50,"Paid"),
(2,002,150,"Pending"),
(3,003,250,"Paid"),
(4,004,110,"Cancelled");
select * from Orders;
-- rename column name using Aliase

select customer_id as CustomerID,
amount as OrderAmount from Orders;

select customer_id,amount from Orders AS o ;

select Distinct  customer_id
from Orders;

select Oder_id ,amount,
case 
   when amount > 100 then  'High Value'
      when amount > 50 then  'Medium Value'
      else'low value'
      end as ValueCategory
      from Orders;





