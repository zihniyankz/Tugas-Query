SELECT 
  c.Customer_name,
  o.payment_method
FROM customers c
JOIN orders o 
  ON c.Customer_id = o.Customer_id
WHERE c.Customer_category = 'Premium'
  AND c.Customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(DISTINCT payment_method) > 1
  )
ORDER BY c.Customer_name, o.payment_method;