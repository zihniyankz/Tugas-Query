SELECT 
    MONTH(order_date) AS bulan,
    SUM(amount) AS total_penjualan
FROM orders
WHERE YEAR(order_date) = 2025
GROUP BY MONTH(order_date)
ORDER BY bulan;