SELECT s.Salesman_id, s.salesman_name, COUNT(DISTINCT o.customer_id) AS jumlah_pelanggan
FROM salesman s
JOIN orders o
    ON s.Salesman_id = o.Salesman_id
GROUP BY s.Salesman_name;