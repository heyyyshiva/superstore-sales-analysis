-- Q7: Effect of discount on average profit
SELECT Discount,
       COUNT(*) AS orders,
       ROUND(AVG(Profit), 2) AS avg_profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;
