-- E5: Share of total sales by segment (window function over aggregate)
SELECT Segment,
       ROUND(SUM(Sales), 2) AS sales,
       ROUND(SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER (), 2) AS share_pct
FROM superstore
GROUP BY Segment;
