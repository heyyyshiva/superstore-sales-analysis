SELECT category, region, SUM(sales) AS sales, ROUND(SUM(profit),2) AS profit
FROM orders GROUP BY category, region ORDER BY category, sales DESC;
