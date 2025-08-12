SELECT c.customer_category, SUM(o.amount) AS total_penjualan
FROM customers c
JOIN orders o
    ON c.Customer_id = o.Customer_id
GROUP BY c.Customer_category;