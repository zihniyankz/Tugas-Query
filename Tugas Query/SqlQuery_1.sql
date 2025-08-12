SELECT c.Customer_name 
FROM customers c 
LEFT JOIN orders o 
ON c.Customer_id = o.Customer_id 
where o.Customer_id IS NULL;