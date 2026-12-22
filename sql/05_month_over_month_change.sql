WITH m AS (SELECT strftime('%Y-%m', order_date) AS month, SUM(sales) AS sales FROM orders GROUP BY month)
SELECT month, sales, LAG(sales) OVER (ORDER BY month) AS previous_sales,
  ROUND(100.0 * (sales - LAG(sales) OVER (ORDER BY month)) / NULLIF(LAG(sales) OVER (ORDER BY month),0), 2) AS mom_pct
FROM m ORDER BY month;
