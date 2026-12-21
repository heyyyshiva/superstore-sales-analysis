-- E4: Average shipping delay (days) per Ship Mode
SELECT Ship_Mode,
       ROUND(AVG(julianday(Ship_Date) - julianday(Order_Date)), 2) AS avg_delay_days
FROM superstore
GROUP BY Ship_Mode
ORDER BY avg_delay_days;
