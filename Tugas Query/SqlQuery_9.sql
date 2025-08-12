SELECT
    order_date,
    SUM(amount) AS total_harian,
    LAG(SUM(amount)) OVER (ORDER BY order_date) AS total_hari_sebelumnya
FROM orders
GROUP BY order_date
ORDER BY order_date;