SELECT segment, SUM(sales) AS sales, ROUND(100.0 * SUM(sales) / SUM(SUM(sales)) OVER (), 2) AS share_pct
FROM orders GROUP BY segment ORDER BY sales DESC;
