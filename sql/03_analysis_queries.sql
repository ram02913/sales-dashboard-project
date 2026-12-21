USE sales_db;

-- ============================================================
-- Q1. Monthly sales trend
-- ============================================================
SELECT Year, Month_Num, Month_Name,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       ROUND(SUM(Total_Profit),2) AS Profit,
       COUNT(*)                   AS Orders
FROM sales
GROUP BY Year, Month_Num, Month_Name
ORDER BY Year, Month_Num;

-- ============================================================
-- Q2. Month-over-month growth
-- ============================================================
WITH monthly AS (
    SELECT Year, Month_Num, Month_Name, SUM(Total_Sales) AS Revenue
    FROM sales
    GROUP BY Year, Month_Num, Month_Name
)
SELECT Year, Month_Name, ROUND(Revenue,2) AS Revenue,
       ROUND(LAG(Revenue) OVER (ORDER BY Year, Month_Num),2) AS Prev_Month,
       ROUND((Revenue - LAG(Revenue) OVER (ORDER BY Year, Month_Num))
             / LAG(Revenue) OVER (ORDER BY Year, Month_Num) * 100, 2) AS MoM_Growth_Pct
FROM monthly
ORDER BY Year, Month_Num;

-- ============================================================
-- Q3. Revenue and profit by region
-- ============================================================
SELECT Region,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       ROUND(SUM(Total_Profit),2) AS Profit,
       COUNT(*)                   AS Orders,
       ROUND(SUM(Total_Profit)/SUM(Total_Sales)*100, 2) AS Margin_Pct
FROM sales
GROUP BY Region
ORDER BY Revenue DESC;

-- ============================================================
-- Q4. Category performance
-- ============================================================
SELECT Category,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       ROUND(SUM(Total_Profit),2) AS Profit,
       ROUND(SUM(Total_Profit)/SUM(Total_Sales)*100, 2) AS Margin_Pct
FROM sales
GROUP BY Category
ORDER BY Revenue DESC;

-- ============================================================
-- Q5. Top 10 products by revenue
-- ============================================================
SELECT Product_Name, Sub_Category, Category,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       ROUND(SUM(Total_Profit),2) AS Profit,
       SUM(Units_Sold)            AS Units
FROM sales
GROUP BY Product_Name, Sub_Category, Category
ORDER BY Revenue DESC
LIMIT 10;

-- ============================================================
-- Q6. Sales rep leaderboard
-- ============================================================
SELECT Sales_Rep,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       ROUND(SUM(Total_Profit),2) AS Profit,
       COUNT(*)                   AS Orders,
       ROUND(SUM(Total_Sales)/COUNT(*),2) AS Avg_Order_Value
FROM sales
GROUP BY Sales_Rep
ORDER BY Revenue DESC;

-- ============================================================
-- Q7. Customer segment breakdown
-- ============================================================
SELECT Customer_Segment,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       ROUND(SUM(Total_Profit),2) AS Profit,
       COUNT(*)                   AS Orders,
       ROUND(AVG(Total_Sales),2)  AS Avg_Order_Value
FROM sales
GROUP BY Customer_Segment
ORDER BY Revenue DESC;

-- ============================================================
-- Q8. Discount impact on profit margin
-- ============================================================
SELECT Discount_Pct,
       COUNT(*)                   AS Orders,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       ROUND(SUM(Total_Profit),2) AS Profit,
       ROUND(SUM(Total_Profit)/SUM(Total_Sales)*100, 2) AS Margin_Pct
FROM sales
GROUP BY Discount_Pct
ORDER BY Discount_Pct;

-- ============================================================
-- Q9. Top 10 cities by revenue
-- ============================================================
SELECT City, Region,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       COUNT(*)                   AS Orders
FROM sales
GROUP BY City, Region
ORDER BY Revenue DESC
LIMIT 10;

-- ============================================================
-- Q10. Sub-category performance
-- ============================================================
SELECT Sub_Category, Category,
       ROUND(SUM(Total_Sales),2)  AS Revenue,
       ROUND(SUM(Total_Profit),2) AS Profit
FROM sales
GROUP BY Sub_Category, Category
ORDER BY Revenue DESC;