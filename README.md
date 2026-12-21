📊 Sales Performance Dashboard (2025)

An end-to-end sales analytics project using Excel, MySQL, and Power BI — from raw data cleaning to an interactive dashboard.

📸 Dashboard Preview

Executive Overview
![Executive Overview](powerbi/page1_executive.png)

Product & Category Analysis
![Product & Category Analysis](powerbi/page2_product.png)

Regional & Sales Rep Performance
![Regional & Sales Rep Performance](powerbi/page3_regional.png)


🎯 Objective

Analyze 10,000 sales transactions from 2025 to answer:
• How is revenue trending month over month?
• Which regions, categories, and products drive the most revenue and profit?
• How are sales reps performing?
• What is the impact of discounts on profit margin?

🛠 Tools & Stack


Tool	Purpose
Microsoft Excel
	Data inspection, cleaning, feature engineering
MySQL 8
	Relational database, aggregation queries, views
Power BI Desktop
	Interactive dashboards and DAX measures
Git / GitHub
	Version control and project publishing

🛠 Tools & StackExport to Sheets

📁 Dataset

• Source: data/raw/sales_dashboard_dataset_10000_rows.xlsx
• Rows: 10,000
• Columns: 15 (extended to 19 after cleaning)
• Date range: January 2025 – December 2025
• Coverage: 4 regions, 20+ cities, 14 sales reps, 3 customer segments, 3 categories, 13 sub-categories, 17 products

Column dictionary


Column	Type	Description
Order_ID
	Text	Unique order identifier (e.g., ORD-10001)
Order_Date
	Date	Order date (YYYY-MM-DD)
Region
	Text	South / North / East / West
City
	Text	Customer city
Sales_Rep
	Text	Assigned sales representative
Customer_Segment
	Text	Consumer / Home Office / Corporate
Category
	Text	Office Supplies / Furniture / Technology
Sub_Category
	Text	13 sub-categories
Product_Name
	Text	Product description
Units_Sold
	Integer	Units in order
Unit_Price
	Currency	Price per unit (INR)
Discount_Pct
	Decimal	Discount percentage (0–0.20)
Total_Sales
	Currency	Units × Unit_Price × (1 − Discount_Pct)
Total_Cost
	Currency	Cost of goods sold
Total_Profit
	Currency	Total_Sales − Total_Cost

Column dictionaryExport to Sheets

🔄 Project Workflow

text
Raw Excel ──▶ Excel cleaning ──▶ sales_cleaned.csv
                                       │
                                       ▼
                              MySQL (sales_db.sales)
                                       │
                                       ▼
                        Power BI (sales_dashboard.pbix)
                                       │
                                       ▼
                                  GitHub repo
Use code with caution.

🧹 Excel — Data Preparation

1. Inspected all 15 columns for type, missing values, and duplicates
2. Verified Total_Sales and Total_Profit formulas match row-level calculations
3. Added derived columns: Year, Month_Num, Month_Name, Quarter
4. Exported as UTF-8 CSV
5. Full log: docs/cleaning_log.md

🗄 MySQL — Schema & Queries

• Schema: sql/01_create_schema.sql
• Import: sql/02_import_data.sql
• Analysis (10 queries): sql/03_analysis_queries.sql
• Views for Power BI: sql/04_views.sql

📈 Power BI — Dashboard

• File: powerbi/sales_dashboard.pbix
• Theme: powerbi/theme.json
• Measures: docs/dax_measures.md
• Page-by-page guide: docs/dashboard_guide.md
3 pages:
1. Executive Overview — KPIs, monthly trend, region & category breakdown
2. Product & Category Analysis — Top 10 products, sub-category treemap, discount impact
3. Regional & Sales Rep Performance — Rep leaderboard, top cities, customer segments

🔑 Key Insights

Full list: docs/insights.md
Highlights:
• Technology is the highest-revenue category, driven by Laptops and Phones.
• South and North regions contribute the majority of revenue.
• Higher discounts (15–20%) compress profit margin substantially — see the discount-impact query.
• Consumer segment generates the highest order volume; Corporate has higher average order value.
• Sales rep performance is uneven — top 3 reps account for a disproportionate share of revenue.
⚠️ Replace these bullets with your exact numbers once you run the queries — see docs/insights.md for the template.

🚀 How to Reproduce

bash
# 1. Clone repo
git clone https://github.com/ram02913/sales-dashboard-project.git

# 2. Create MySQL database
mysql -u root -p < sql/01_create_schema.sql

# 3. Import the cleaned CSV
mysql -u root -p --local-infile=1 sales_db < sql/02_import_data.sql

# 4. Run the analysis
mysql -u root -p sales_db < sql/03_analysis_queries.sql

# 5. Create the views
mysql -u root -p sales_db < sql/04_views.sql

# 6. Open powerbi/sales_dashboard.pbix in Power BI Desktop
#    Update the MySQL connection to your local instance
Use code with caution.

👤 Author

Sakthi Ram
• GitHub: @ram02913

📜 License

This project is for educational / portfolio purposes.
