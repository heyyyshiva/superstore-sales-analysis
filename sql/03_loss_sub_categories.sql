-- Q3: Sub-categories with negative profit
SELECT Sub_Category, ROUND(SUM(Profit), 2) AS profit
FROM superstore
GROUP BY Sub_Category
HAVING SUM(Profit) < 0
ORDER BY profit;
