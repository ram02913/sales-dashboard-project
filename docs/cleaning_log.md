Data Cleaning Log

Source file: data/raw/sales_dashboard_dataset_10000_rows.xlsx
Working file: excel/sales_cleaning.xlsx
Exported: data/cleaned/sales_cleaned.csv

Summary

The raw dataset was already in good shape. Cleaning focused on verification,
feature engineering, and format standardization for MySQL import.

Detailed Log


#	Column(s)	Issue Found	Action Taken	Rows Affected
1
	All	Inspect column types, count, date range	Verified — 10,000 rows, 15 columns, dates Jan–Dec 2025	All
2
	Order_ID	Possible duplicates	Data → Remove Duplicates on Order_ID only → 0 duplicates	0
3
	All	Blank cells	Ctrl+G → Special → Blanks → 0 blanks	0
4
	Order_Date	Date format consistency	Verified YYYY-MM-DD, text-to-columns not needed	All
5
	Total_Sales	Formula verification	=Units_Sold × Unit_Price × (1 − Discount_Pct) matched every row	All
6
	Total_Profit	Formula verification	=Total_Sales − Total_Cost matched every row	All
7
	—	Added helper columns	Year, Month_Num, Month_Name, Quarter (cols P–S)	All
8
	All	Export format	Saved as CSV UTF-8 for MySQL import	All

Detailed LogExport to Sheets

Column-wise final types (for MySQL)


Column	MySQL type
Order_ID
	VARCHAR(20) PK
Order_Date
	DATE
Region
	VARCHAR(20)
City
	VARCHAR(50)
Sales_Rep
	VARCHAR(100)
Customer_Segment
	VARCHAR(30)
Category
	VARCHAR(50)
Sub_Category
	VARCHAR(50)
Product_Name
	VARCHAR(120)
Units_Sold
	INT
Unit_Price
	DECIMAL(12,2)
Discount_Pct
	DECIMAL(5,2)
Total_Sales
	DECIMAL(14,2)
Total_Cost
	DECIMAL(14,2)
Total_Profit
	DECIMAL(14,2)
Year
	INT
Month_Num
	INT
Month_Name
	VARCHAR(10)
Quarter
	VARCHAR(5)

Column-wise final types (for MySQL)Export to Sheets

Notes

• No data was deleted or imputed — the raw file was complete.
• Total_Sales, Total_Cost, Total_Profit are already computed in the source; they were
verified, not recalculated.
• Discount values range from 0 to 0.20 (0%–20%).
• All monetary values are in INR.

Validation checks performed

• ✅ Row count after cleaning = 10,000
• ✅ SUM(Total_Sales) in Excel = SUM(Total_Sales) in MySQL (verified post-import)
• ✅ MIN(Order_Date) = 2025-01-01, MAX(Order_Date) = 2025-12-31
• ✅ No negative Total_Sales, Total_Cost, Total_Profit, or Units_Sold