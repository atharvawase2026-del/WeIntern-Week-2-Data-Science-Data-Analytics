USE WeIntern_Retail;
-- 1. Total Sales
SELECT SUM(Sales) AS Total_Sales FROM Retail_Sales;

-- 2. Total Profit
SELECT SUM(Profit) AS Total_Profit FROM Retail_Sales;

-- 3. Average Sales
SELECT AVG(Sales) AS Average_Sales FROM Retail_Sales;

-- 4. Highest Sales
SELECT MAX(Sales) AS Highest_Sales FROM Retail_Sales;

-- 5. Lowest Sales
SELECT MIN(Sales) AS Lowest_Sales FROM Retail_Sales;
-- 6. Total Quantity Sold
SELECT SUM(Quantity) AS Total_Quantity_Sold FROM Retail_Sales;

-- 7. Total Transactions
SELECT COUNT(*) AS Total_Transactions FROM Retail_Sales;

-- 8. Sales by Category
SELECT Category, SUM(Sales) AS Category_Sales
FROM Retail_Sales
GROUP BY Category
ORDER BY Category_Sales DESC;

-- 9. Sales by Region
SELECT Region, SUM(Sales) AS Regional_Sales
FROM Retail_Sales
GROUP BY Region
ORDER BY Regional_Sales DESC;

-- 10. Number of Orders by Category
SELECT Category, COUNT(*) AS Total_Orders
FROM Retail_Sales
GROUP BY Category
ORDER BY Total_Orders DESC;
-- 11. Average Sales by Category
SELECT Category, AVG(Sales) AS Average_Sales
FROM Retail_Sales
GROUP BY Category
ORDER BY Average_Sales DESC;

-- 12. Profit by Category
SELECT Category, SUM(Profit) AS Category_Profit
FROM Retail_Sales
GROUP BY Category
ORDER BY Category_Profit DESC;

-- 13. Profit by Region
SELECT Region, SUM(Profit) AS Regional_Profit
FROM Retail_Sales
GROUP BY Region
ORDER BY Regional_Profit DESC;

-- 14. Top 5 Products by Sales
SELECT Product_Name, SUM(Sales) AS Total_Sales
FROM Retail_Sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 5;

-- 15. Top 5 Products by Quantity
SELECT Product_Name, SUM(Quantity) AS Total_Quantity
FROM Retail_Sales
GROUP BY Product_Name
ORDER BY Total_Quantity DESC
LIMIT 5;
-- 16. Monthly Sales
SELECT MONTH(Order_Date) AS Sales_Month, SUM(Sales) AS Monthly_Sales
FROM Retail_Sales
GROUP BY MONTH(Order_Date)
ORDER BY Sales_Month;

-- 17. Average Profit by Category
SELECT Category, AVG(Profit) AS Average_Profit
FROM Retail_Sales
GROUP BY Category
ORDER BY Average_Profit DESC;

-- 18. Highest Sales Transaction
SELECT * FROM Retail_Sales
ORDER BY Sales DESC
LIMIT 1;

-- 19. Lowest Sales Transaction
SELECT * FROM Retail_Sales
ORDER BY Sales ASC
LIMIT 1;

-- 20. Overall Average Profit
SELECT AVG(Profit) AS Average_Profit
FROM Retail_Sales;