-- E3: Customers with 5 or more unique orders
SELECT Customer_Name, COUNT(DISTINCT Order_ID) AS unique_orders
FROM superstore
GROUP BY Customer_Name
HAVING COUNT(DISTINCT Order_ID) >= 5
ORDER BY unique_orders DESC;
