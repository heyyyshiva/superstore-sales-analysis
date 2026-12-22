-- super_store_1.csv has no Ship_Date, so avg_delay_days is NULL until ship_date is loaded
SELECT ship_mode, ROUND(AVG(julianday(ship_date) - julianday(order_date)),2) AS avg_delay_days
FROM orders GROUP BY ship_mode ORDER BY avg_delay_days;
