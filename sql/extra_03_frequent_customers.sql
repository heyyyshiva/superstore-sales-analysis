SELECT customer_name, COUNT(DISTINCT order_key) AS unique_orders
FROM orders GROUP BY customer_name HAVING COUNT(DISTINCT order_key) >= 5 ORDER BY unique_orders DESC;
