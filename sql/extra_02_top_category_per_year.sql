WITH t AS (SELECT strftime('%Y', order_date) AS year, category, SUM(sales) AS sales FROM orders GROUP BY year, category),
r AS (SELECT *, ROW_NUMBER() OVER (PARTITION BY year ORDER BY sales DESC) AS rn FROM t)
SELECT year, category, sales FROM r WHERE rn = 1 ORDER BY year;
