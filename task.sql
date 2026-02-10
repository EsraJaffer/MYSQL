SELECT 
    order_id AS OrderNumber,
    customer_id AS CustomerID,
    amount AS OrderAmount
FROM Orders AS o;

SELECT DISTINCT
    customer_id,
    amount
FROM Orders;

SELECT
    order_id,
    status,
    CASE 
        WHEN status = 'PAID' THEN 'Completed'
        WHEN status = 'PENDING' THEN 'Awaiting Payment'
        WHEN status = 'CANCELLED' THEN 'Not Completed'
        ELSE 'Unknown Status'
    END AS StatusMessage
FROM Orders;


