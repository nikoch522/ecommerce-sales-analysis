--Monthly Sales
CREATE VIEW vw_monthly_sales AS
SELECT
YEAR(Order_Date) AS SalesYear,
MONTH(Order_Date) AS SalesMonth,
SUM(Sales) AS Revenue,
SUM(Profit) AS Profit
FROM Orders_Raw
GROUP BY
YEAR(Order_Date),
MONTH(Order_Date);

--Category Performance View
CREATE VIEW vw_category_sales AS
SELECT
Category,
SUM(Sales) AS Revenue,
SUM(Profit) AS Profit,
SUM(Quantity) AS QuantitySold
FROM Orders_Raw
GROUP BY Category;

--Regional Performance View
CREATE VIEW vw_region_sales AS
SELECT
Region,
SUM(Sales) AS Revenue,
SUM(Profit) AS Profit
FROM Orders_Raw
GROUP BY Region;

--Customer Performance View
CREATE VIEW vw_top_customers AS
SELECT
Customer_Name,
SUM(Sales) AS Revenue,
SUM(Profit) AS Profit,
COUNT(DISTINCT Order_ID) AS Orders
FROM Orders_Raw
GROUP BY Customer_Name;
