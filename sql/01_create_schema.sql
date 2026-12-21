-- ============================================
-- 01_create_schema.sql
-- ============================================
DROP DATABASE IF EXISTS sales_db;
CREATE DATABASE sales_db;
USE sales_db;

CREATE TABLE sales (
    Order_ID          VARCHAR(20)    NOT NULL PRIMARY KEY,
    Order_Date        DATE           NOT NULL,
    Region            VARCHAR(20)    NOT NULL,
    City              VARCHAR(50)    NOT NULL,
    Sales_Rep         VARCHAR(100)   NOT NULL,
    Customer_Segment  VARCHAR(30)    NOT NULL,
    Category          VARCHAR(50)    NOT NULL,
    Sub_Category      VARCHAR(50)    NOT NULL,
    Product_Name      VARCHAR(120)   NOT NULL,
    Units_Sold        INT            NOT NULL,
    Unit_Price        DECIMAL(12,2)  NOT NULL,
    Discount_Pct      DECIMAL(5,2)   NOT NULL DEFAULT 0,
    Total_Sales       DECIMAL(14,2)  NOT NULL,
    Total_Cost        DECIMAL(14,2)  NOT NULL,
    Total_Profit      DECIMAL(14,2)  NOT NULL,
    Year              INT,
    Month_Num         INT,
    Month_Name        VARCHAR(10),
    Quarter           VARCHAR(5),
    
    INDEX idx_date       (Order_Date),
    INDEX idx_region     (Region),
    INDEX idx_category   (Category),
    INDEX idx_salesrep   (Sales_Rep),
    INDEX idx_segment    (Customer_Segment)
);
USE sales_db;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/salesdata_cleaned.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_rows FROM sales;
