-- Q1: Total sales and profit
SELECT ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM superstore;
