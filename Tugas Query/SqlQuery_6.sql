SELECT Customer_name, Customer_since
FROM customers
WHERE YEAR(Customer_since) < YEAR(CURDATE()) - 2;