DAX Measures Reference

All measures live in the sales table in powerbi/sales_dashboard.pbix.

Core

dax
Total Sales = SUM(sales[Total_Sales])

Total Profit = SUM(sales[Total_Profit])

Total Cost = SUM(sales[Total_Cost])

Total Orders = COUNTROWS(sales)

Total Units = SUM(sales[Units_Sold])
Use code with caution.

Derived

dax
Avg Order Value = DIVIDE([Total Sales], [Total Orders])

Profit Margin % = DIVIDE([Total Profit], [Total Sales])

Avg Discount % = AVERAGE(sales[Discount_Pct])
Use code with caution.

Time intelligence

dax
Revenue MoM % =
VAR curr = [Total Sales]
VAR prev = CALCULATE([Total Sales], DATEADD(DateTable[Date], -1, MONTH))
RETURN DIVIDE(curr - prev, prev)

Profit MoM % =
VAR curr = [Total Profit]
VAR prev = CALCULATE([Total Profit], DATEADD(DateTable[Date], -1, MONTH))
RETURN DIVIDE(curr - prev, prev)
Use code with caution.

Date table

dax
DateTable =
ADDCOLUMNS(
    CALENDAR(DATE(2025,1,1), DATE(2025,12,31)),
    "Year", YEAR([Date]),
    "MonthNum", MONTH([Date]),
    "MonthName", FORMAT([Date], "mmm"),
    "MonthYear", FORMAT([Date], "mmm yyyy"),
    "Quarter", "Q" & FORMAT([Date], "Q"),
    "DayName", FORMAT([Date], "ddd"),
    "WeekNum", WEEKNUM([Date])
)
Use code with caution.

Relationships


From	To	Cardinality	Cross-filter
DateTable[Date]
	sales[Order_Date]	1:many	Single

RelationshipsExport to Sheets

Notes

• All dates are 2025, so no YoY measures are used.
• DATEADD requires the DateTable[Date] column to be marked as a date column.
• DIVIDE is used instead of / to handle division-by-zero safely.