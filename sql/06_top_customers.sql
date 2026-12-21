-- Q6: Top 10 customers using RANK()
WITH cust AS (
    SELECT Customer_Name, SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY Customer_Name
)
SELECT Customer_Name,
       ROUND(total_sales, 2) AS total_sales,
       RANK() OVER (ORDER BY total_sales DESC) AS rnk
FROM cust
ORDER BY rnk
LIMIT 10;
