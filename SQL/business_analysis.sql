--How much money did we make?
SELECT
SUM(Sales) AS Total_Revenue
FROM Orders_Raw;

--Did we actually make money or lose money?
SELECT
SUM(Profit) AS Total_Profit
FROM Orders_Raw;

--Which product types sell the most?
SELECT
Category,
SUM(Sales) AS Revenue
FROM Orders_Raw
GROUP BY Category
ORDER BY Revenue DESC;

--Is the business growing or seasonal?
SELECT
YEAR(Order_Date) AS Year,
MONTH(Order_Date) AS Month,
SUM(Sales) AS Revenue
FROM Orders_Raw
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;

--Which location performs best?
SELECT
Region,
SUM(Sales) AS Revenue,
SUM(Profit) AS Profit
FROM Orders_Raw
GROUP BY Region
ORDER BY Revenue DESC;

--What are best-selling products?
SELECT TOP 10
Product_Name,
SUM(Sales) AS Revenue
FROM Orders_Raw
GROUP BY Product_Name
ORDER BY Revenue DESC;

--Who are our most valuable customers?
SELECT TOP 10
Customer_Name,
SUM(Sales) AS Revenue
FROM Orders_Raw
GROUP BY Customer_Name
ORDER BY Revenue DESC;

--Where are we losing money?
SELECT *
FROM Orders_Raw
WHERE Profit < 0;





