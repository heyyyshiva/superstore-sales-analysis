SELECT order_date, SUM(sales) AS daily_sales, SUM(SUM(sales)) OVER (ORDER BY order_date) AS running_sales
FROM orders GROUP BY order_date ORDER BY order_date;
