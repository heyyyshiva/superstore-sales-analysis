-- E1: Profit margin % by region
SELECT Region,
       ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS profit_margin_pct
FROM superstore
GROUP BY Region
ORDER BY profit_margin_pct DESC;
