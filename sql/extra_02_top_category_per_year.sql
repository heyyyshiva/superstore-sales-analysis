-- E2: Top category per year using ROW_NUMBER() and PARTITION BY
WITH yearly AS (
    SELECT Year, Category, SUM(Sales) AS sales,
           ROW_NUMBER() OVER (PARTITION BY Year ORDER BY SUM(Sales) DESC) AS rn
    FROM superstore
    GROUP BY Year, Category
)
SELECT Year, Category, ROUND(sales, 2) AS sales
FROM yearly
WHERE rn = 1;
