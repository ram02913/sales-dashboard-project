Dashboard Page Guide

File: powerbi/sales_dashboard.pbix
Theme: powerbi/theme.json (Professional Blue)
Canvas: 1280 × 720, background #F5F5F5

Page 1 — Executive Overview


Visual	Type	Fields	Purpose
KPI 1
	Card	Total Sales	Headline revenue
KPI 2
	Card	Total Profit	Headline profit
KPI 3
	Card	Profit Margin %	Efficiency
KPI 4
	Card	Avg Order Value	Sales quality
KPI 5
	Card	Revenue MoM %	Growth signal
Trend
	Line chart	X: DateTable[MonthName], Y: Total Sales + Total Profit	Seasonality
Region
	Bar chart (horizontal)	Y: sales[Region], X: Total Sales	Regional split
Category
	Donut chart	Legend: sales[Category], Values: Total Sales	Category mix
Slicer 1
	Date range	DateTable[Date]	Time filter
Slicer 2
	Tile	sales[Region]	Region filter

Page 1 — Executive OverviewExport to Sheets
Screenshot: powerbi/screenshots/page1_executive.png

Page 2 — Product & Category Analysis


Visual	Type	Fields	Purpose
Top 10 products
	Bar chart (horizontal)	Y: Product_Name, X: Total Sales, filter Top N 10	Hero products
Sub-category map
	Treemap	Category: Sub_Category, Values: Total Sales	Sub-category concentration
Margin by category
	Column chart	X: Category, Y: Profit Margin %	Profitability by category
Discount impact
	Table	Discount_Pct, Total Orders, Total Sales, Profit Margin %	Discount vs margin
Slicer
	Tile	sales[Category]	Category filter

Page 2 — Product & Category AnalysisExport to Sheets
Screenshot: powerbi/screenshots/page2_products.png

Page 3 — Regional & Sales Rep Performance


Visual	Type	Fields	Purpose
Sales rep leaderboard
	Bar chart (horizontal)	Y: Sales_Rep, X: Total Sales	Rep ranking
Top 10 cities
	Bar chart (horizontal)	Y: City, X: Total Sales, Top N 10	Geo hotspots
Customer segment
	Pie chart	Legend: Customer_Segment, Values: Total Sales	Segment mix
Regional detail
	Table	Region, Total Sales, Total Profit, Profit Margin %, Total Orders	Full breakdown
Slicer
	Tile	Customer_Segment	Segment filter

Page 3 — Regional & Sales Rep PerformanceExport to Sheets
Screenshot: powerbi/screenshots/page3_regional.png

Formatting conventions

• Titles: 14pt bold, #1F4E79
• Card values: 32pt bold
• Labels: 10pt, #666666
• Gridlines: Off
• Background: White card on #F5F5F5 canvas
• Borders: 1px #E0E0E0, radius 8
• Legend: Bottom (or off for single-series)

Refresh

After any MySQL data change:
Home → Refresh — all visuals update automatically.