-- E6: Running total of sales by date
SELECT Order_Date,
       SUM(Sales) OVER (ORDER BY Order_Date) AS running_sales
FROM (
    SELECT Order_Date, SUM(Sales) AS Sales
    FROM superstore
    GROUP BY Order_Date
);
