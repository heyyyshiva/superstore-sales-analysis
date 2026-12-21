-- Q4: Monthly sales trend
SELECT strftime('%Y-%m', Order_Date) AS month,
       ROUND(SUM(Sales), 2) AS sales
FROM superstore
GROUP BY month
ORDER BY month;
