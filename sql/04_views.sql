USE sales_db;

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT Year, Month_Num, Month_Name, SUM(Total_Sales) AS Revenue, SUM(Total_Profit) AS Profit
FROM sales GROUP BY Year, Month_Num, Month_Name;

CREATE OR REPLACE VIEW vw_region_sales AS
SELECT Region, SUM(Total_Sales) AS Revenue, SUM(Total_Profit) AS Profit, COUNT(*) AS Orders
FROM sales GROUP BY Region;

CREATE OR REPLACE VIEW vw_category_sales AS
SELECT Category, Sub_Category, Product_Name,
       SUM(Total_Sales) AS Revenue, SUM(Total_Profit) AS Profit
FROM sales
GROUP BY Category, Sub_Category, Product_Name;

CREATE OR REPLACE VIEW vw_salesrep_performance AS
SELECT Sales_Rep, SUM(Total_Sales) AS Revenue, SUM(Total_Profit) AS Profit, COUNT(*) AS Orders
FROM sales GROUP BY Sales_Rep;