-- queries.sql
-- Example SQL queries for E-Commerce Sales Analysis project

-- 1. Total Sales and Profit
SELECT 
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Order_Details;

-- 2. Top 10 Selling Products by Sales
SELECT 
    Product_ID,
    SUM(Sales) AS Total_Sales
FROM Order_Details
GROUP BY Product_ID
ORDER BY Total_Sales DESC
LIMIT 10;

-- 3. Sales by Category and Sub-Category
SELECT 
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Order_Details
GROUP BY Category, Sub_Category
ORDER BY Total_Sales DESC;

-- 4. Monthly Sales Trend
SELECT 
    strftime('%Y-%m', Order_Date) AS Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales
FROM Orders_List o
JOIN Order_Details d ON o.Order_ID = d.Order_ID
GROUP BY Month
ORDER BY Month;

-- 5. Customer Purchase Frequency
SELECT 
    Customer_ID,
    COUNT(Order_ID) AS Number_of_Orders,
    ROUND(SUM(Sales), 2) AS Total_Spent
FROM Orders_List o
JOIN Order_Details d ON o.Order_ID = d.Order_ID
GROUP BY Customer_ID
ORDER BY Total_Spent DESC
LIMIT 10;

-- 6. Sales vs Target Comparison
SELECT 
    s.Date,
    s.Category,
    ROUND(SUM(d.Sales), 2) AS Actual_Sales,
    s.Target_Sales,
    (ROUND(SUM(d.Sales), 2) - s.Target_Sales) AS Variance
FROM Sales_Target s
JOIN Order_Details d ON s.Category = d.Category
GROUP BY s.Date, s.Category, s.Target_Sales
ORDER BY s.Date;

-- 7. Profitability by Region
SELECT 
    o.Region,
    ROUND(SUM(d.Sales), 2) AS Total_Sales,
    ROUND(SUM(d.Profit), 2) AS Total_Profit
FROM Orders_List o
JOIN Order_Details d ON o.Order_ID = d.Order_ID
GROUP BY o.Region
ORDER BY Total_Profit DESC;
