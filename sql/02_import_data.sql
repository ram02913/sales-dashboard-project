-- ============================================================
-- 02_import_data.sql
-- Import cleaned CSV into sales_db.sales
-- ============================================================
-- Dataset : sales_cleaned.csv  (from Excel, 19 columns)
-- Target  : sales_db.sales     (created by 01_create_schema.sql)
--
-- BEFORE RUNNING:
--   1. Edit the file path in the LOAD DATA statement below
--      to match the actual location of sales_cleaned.csv
--   2. On Windows use forward slashes: C:/Users/Name/Desktop/...
--   3. Make sure the CSV was saved as "CSV UTF-8"
-- ============================================================

USE sales_db;

-- ------------------------------------------------------------
-- OPTIONAL: clear table if re-importing
-- ------------------------------------------------------------
-- TRUNCATE TABLE sales;

-- ------------------------------------------------------------
-- MAIN IMPORT
-- ------------------------------------------------------------
-- Column order in sales_cleaned.csv (from Excel):
--   1  Order_ID
--   2  Order_Date
--   3  Region
--   4  City
--   5  Sales_Rep
--   6  Customer_Segment
--   7  Category
--   8  Sub_Category
--   9  Product_Name
--   10 Units_Sold
--   11 Unit_Price
--   12 Discount_Pct
--   13 Total_Sales
--   14 Total_Cost
--   15 Total_Profit
--   16 Year
--   17 Month_Num
--   18 Month_Name
--   19 Quarter
-- ------------------------------------------------------------

LOAD DATA LOCAL INFILE 'C:/Users/admin/OneDrive/Documents/DBA_AI Tasks/sales-dashboard-project/data/salesdata-cleaned.csv'
INTO TABLE sales
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Order_ID,
    @od,
    Region,
    City,
    Sales_Rep,
    Customer_Segment,
    Category,
    Sub_Category,
    Product_Name,
    Units_Sold,
    Unit_Price,
    Discount_Pct,
    Total_Sales,
    Total_Cost,
    Total_Profit,
    Year,
    Month_Num,
    Month_Name,
    Quarter
)
SET Order_Date = STR_TO_DATE(@od, '%Y-%m-%d');

-- ------------------------------------------------------------
-- VERIFY IMPORT
-- ------------------------------------------------------------
SELECT COUNT(*)            AS row_count,       -- expect 10000
       MIN(Order_Date)     AS first_date,      -- expect 2025-01-01
       MAX(Order_Date)     AS last_date,       -- expect 2025-12-31
       ROUND(SUM(Total_Sales), 2)  AS total_sales,
       ROUND(SUM(Total_Profit), 2) AS total_profit
FROM sales;

-- Spot check 5 rows
SELECT * FROM sales ORDER BY Order_ID LIMIT 5;

-- Check no NULLs slipped in
SELECT
    SUM(Order_ID IS NULL)         AS null_ids,
    SUM(Order_Date IS NULL)       AS null_dates,
    SUM(Region IS NULL)           AS null_regions,
    SUM(Total_Sales IS NULL)      AS null_sales,
    SUM(Total_Profit IS NULL)     AS null_profit
FROM sales;
