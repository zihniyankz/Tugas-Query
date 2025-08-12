
SELECT 
	c.Customer_name, c.Customer_id, 
	COUNT(o.order_id) AS jumlah_transaksi, 
	SUM(o.amount) AS total_penjualan, 
	AVG(o.amount) AS rata_rata_penjualan 
FROM customers c LEFT JOIN orders o 
	ON c.Customer_id = o.Customer_id
GROUP BY c.Customer_id, c.Customer_name;