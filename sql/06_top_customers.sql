-- grouped by name because one customer has several IDs
WITH c AS (SELECT customer_name, SUM(sales) AS sales FROM orders GROUP BY customer_name),
r AS (SELECT *, RANK() OVER (ORDER BY sales DESC) AS rnk FROM c)
SELECT * FROM r WHERE rnk <= 10 ORDER BY rnk;
