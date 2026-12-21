-- Q5: Month-over-month % change using LAG()
WITH monthly AS (
    SELECT strftime('%Y-%m', Order_Date) AS month,
           SUM(Sales) AS sales
    FROM superstore
    GROUP BY month
)
SELECT month,
       ROUND(sales, 2) AS sales,
       ROUND(LAG(sales) OVER (ORDER BY month), 2) AS prev_month_sales,
       ROUND((sales - LAG(sales) OVER (ORDER BY month)) * 100.0
             / LAG(sales) OVER (ORDER BY month), 2) AS pct_change
FROM monthly;
