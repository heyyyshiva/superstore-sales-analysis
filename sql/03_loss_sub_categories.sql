SELECT sub_category, ROUND(SUM(profit),2) AS profit
FROM orders GROUP BY sub_category HAVING SUM(profit) < 0 ORDER BY profit;
