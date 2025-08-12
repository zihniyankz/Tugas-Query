SELECT s.salesman_name, s.Commision
FROM salesman s
WHERE s.Is_active = TRUE
ORDER BY s.Commision DESC
LIMIT 3;