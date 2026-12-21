-- Q2: Category-wise performance (change Category to Region for region-wise)
SELECT Category, ROUND(SUM(Sales), 2) AS sales, ROUND(SUM(Profit), 2) AS profit
FROM superstore
GROUP BY Category
ORDER BY profit DESC;
