-- Check for missing values

SELECT *
FROM Orders_Raw
WHERE Sales IS NULL
   OR Profit IS NULL
   OR Customer_Name IS NULL;

-- Check for duplicate orders

SELECT
Order_ID,
COUNT(*)
FROM Orders_Raw
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- Check date range

SELECT
MIN(Order_Date),
MAX(Order_Date)
FROM Orders_Raw;


