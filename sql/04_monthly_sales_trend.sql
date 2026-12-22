SELECT strftime('%Y-%m', order_date) AS month, SUM(sales) AS sales
FROM orders GROUP BY month ORDER BY month;
