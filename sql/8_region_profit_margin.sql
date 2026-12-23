SELECT region, ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales),0), 2) AS margin_pct
FROM orders GROUP BY region ORDER BY margin_pct DESC;
