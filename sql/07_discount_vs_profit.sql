SELECT discount, COUNT(*) AS order_lines, ROUND(AVG(profit),2) AS avg_profit
FROM orders GROUP BY discount ORDER BY discount;
