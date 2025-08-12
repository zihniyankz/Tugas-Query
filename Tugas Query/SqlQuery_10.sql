SELECT *
FROM orders
WHERE salesman_id IS NULL 
   OR customer_id IS NULL;