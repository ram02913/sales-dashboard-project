# 📊 Sales Performance & Business Analytics Dashboard

An end-to-end **Data Analytics Portfolio Project** using Microsoft Excel, MySQL, and Power BI to transform raw sales data into meaningful business insights.

This project covers data cleaning, database management, SQL-based analysis, business intelligence, and interactive dashboard development.

---


## 🎯 Project Objectives

The objective of this project is to analyze 10,000 sales transactions from 2025 and understand business performance through data-driven analysis.

The project focuses on answering the following questions:

- How do sales and profit change over time?
- Which regions generate the highest revenue and profit?
- Which product categories and products perform best?
- How do discounts affect profitability?
- Which customer segments contribute most to revenue?
- How do sales representatives perform against one another?

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data inspection, cleaning, calculations and feature engineering |
| MySQL 8 | Database creation, data import, SQL queries and views |
| Power BI Desktop | Interactive dashboards, data visualization and DAX measures |
| Git & GitHub | Version control and project documentation |

---

## 📁 Dataset Overview

The project uses a sales dataset containing 10,000 transactions covering January to December 2025.

| Dataset Detail | Description |
|---|---|
| Original Dataset | `sales_dashboard_dataset_10000_rows.xlsx` |
| Cleaned Dataset | `salesdata-cleaned.csv` |
| Total Records | 10,000 |
| Original Columns | 15 |
| Columns After Cleaning | 19 |
| Time Period | January 2025 – December 2025 |
| Regions | East, West, North and South |

### Data Fields

The cleaned dataset contains the following information:

- **Order Details:** Order ID and Order Date
- **Geographical Details:** Region and City
- **Sales Information:** Sales Representative and Customer Segment
- **Product Information:** Category, Sub-category and Product Name
- **Transaction Details:** Units Sold, Unit Price and Discount Percentage
- **Financial Metrics:** Total Sales, Total Cost and Total Profit
- **Date Attributes:** Year, Month Number, Month Name and Quarter

---

## 🔄 Project Workflow

The project follows a structured end-to-end data analytics workflow.

```mermaid
flowchart TD
    A["Raw Excel Dataset"] --> B["Data Inspection & Cleaning"]
    B --> C["Cleaned Excel / CSV Dataset"]
    C --> D["MySQL Database"]
    D --> E["SQL Analysis & Views"]
    E --> F["Power BI Dashboard"]
    F --> G["Business Insights & Recommendations"]

    style A fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style B fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style C fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style D fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style E fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style F fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style G fill:#DCEBFF,stroke:#244FA8,color:#173B79
```

---

## 🧹 1. Excel – Data Cleaning & Preparation

Microsoft Excel was used to inspect, clean and prepare the original dataset before importing it into MySQL.

### Data Preparation Activities

1. Inspected the original dataset for missing values, duplicates and data inconsistencies.
2. Checked column names and data types.
3. Verified sales and profit calculations.
4. Created additional date-related columns:
   - Year
   - Month Number
   - Month Name
   - Quarter
5. Prepared the cleaned dataset for database import.
6. Exported the cleaned data into CSV format.

**Output:** A cleaned dataset containing 10,000 records and 19 columns.

Documentation: `docs/cleaning_log.md`

---

## 🗄️ 2. MySQL – Database Management & Analysis

MySQL 8 was used to store the cleaned dataset and perform business-oriented SQL analysis.

### SQL Files

| File | Description |
|---|---|
| `01_create_schema.sql` | Creates the database and sales table with appropriate data types and indexes |
| `02_import_data.sql` | Imports the cleaned CSV dataset into MySQL |
| `03_analysis_queries.sql` | Contains 10 analytical SQL queries |
| `04_views.sql` | Creates reusable SQL views for reporting |

### SQL Concepts Applied

- Database and table creation
- Primary keys and indexes
- Data import using `LOAD DATA LOCAL INFILE`
- Aggregate functions: `SUM()`, `AVG()`, `COUNT()`
- Conditional logic using `CASE`
- Date functions
- `GROUP BY` and `ORDER BY`
- Subqueries and analytical calculations
- Views for reusable analysis

### Business Analysis Performed

- Monthly revenue and profit trends
- Month-over-month performance
- Regional sales and profit comparison
- Category and product performance
- Sales representative rankings
- Customer segment contribution
- Discount impact on profitability
- City-wise and sub-category analysis

---

## 📈 3. Power BI – Interactive Dashboard

Power BI Desktop was used to transform the analyzed data into an interactive dashboard for business reporting.

**Dashboard File:** `powerbi/sales_dashboard.pbix`

**Dashboard Theme:** `powerbi/theme.json`

The dashboard is organized into three pages.

### Page 1 – Executive Overview

Provides a summary of overall business performance.

- Key Performance Indicators (KPIs)
- Monthly revenue and profit trends
- Regional sales performance
- Category-wise revenue analysis

### Page 2 – Product & Category Analysis

Focuses on product performance and profitability.

- Top 10 products by revenue
- Product and category comparisons
- Sub-category treemap
- Discount impact on profit margin

### Page 3 – Regional & Sales Rep Performance

Provides insights into geographical and employee performance.

- Sales representative leaderboard
- Top-performing cities
- Regional performance comparison
- Customer segment analysis

### DAX Measures

DAX was used to create calculated business metrics for dashboard reporting.

Examples include:

- Total Sales
- Total Profit
- Total Orders
- Total Units Sold
- Profit Margin
- Average Order Value
- Sales Growth

Documentation:
- DAX Measures: `docs/dax_measures.md`
- Dashboard Guide: `docs/dashboard_guide.md`

---

## 📸 Dashboard Preview

### 1. Executive Overview

![Executive Overview](powerbi/page1_executive.png)

### 2. Product & Category Analysis

![Product & Category Analysis](powerbi/page2_product.png)

### 3. Regional & Sales Rep Performance

![Regional & Sales Rep Performance](powerbi/page3_regional.png)

---

## 🔑 Key Business Insights

The analysis of 10,000 transactions provides an overview of sales performance across different regions.

### Overall Performance

| Metric | Result |
|---|---:|
| Total Revenue | ₹2,378.41M |
| Total Profit | ₹540.48M |
| Overall Profit Margin | 22.72% |
| Average Order Value | ₹237.84K |

### Regional Performance

| Region | Total Profit | Profit Margin |
|---|---:|---:|
| East | ₹89.24M | 22.65% |
| North | ₹133.70M | **22.89%** |
| South | **₹166.23M** | 22.64% |
| West | ₹151.32M | 22.72% |

**Key Findings:**

- **South:** Generates the highest total revenue (₹734.31M) and total profit (₹166.23M).
- **North:** Achieves the highest profit margin at 22.89%.
- **East:** Records the lowest total profit at ₹89.24M.
- **Overall:** The business generates ₹540.48M in profit from ₹2,378.41M in revenue.

### Business Recommendations

1. **Improve Discount Management:** Monitor discount levels and their impact on profit margins before offering higher discounts.
2. **Focus on Profitable Products:** Identify products and categories that contribute strongly to profitability.
3. **Strengthen Regional Performance:** Study the performance of the South and North regions to identify practices that can be applied elsewhere.
4. **Improve Sales Performance:** Use sales representative and customer segment analysis to identify opportunities for better sales strategies.

---

## 🚀 How to Reproduce This Project

Follow these steps to explore the project on your local machine.

### Prerequisites

Install the following software:

- Microsoft Excel
- MySQL 8
- Power BI Desktop
- Git

### Step 1 – Clone the Repository

```bash
git clone https://github.com/ram02913/sales-dashboard-project.git

cd sales-dashboard-project
```

### Step 2 – Create the MySQL Database

Run the schema creation script:

```bash
mysql -u root -p < sql/01_create_schema.sql
```

### Step 3 – Import the Cleaned Dataset

Before importing, open `sql/02_import_data.sql` and update the CSV file path to match its location on your computer.

Enable local file loading and execute the import script:

```bash
mysql -u root -p --local-infile=1 sales_db < sql/02_import_data.sql
```

### Step 4 – Execute SQL Analysis

```bash
mysql -u root -p sales_db < sql/03_analysis_queries.sql
```

### Step 5 – Create SQL Views

```bash
mysql -u root -p sales_db < sql/04_views.sql
```

### Step 6 – Open the Power BI Dashboard

Open the following file using Power BI Desktop:

`powerbi/sales_dashboard.pbix`

Update the database connection settings according to your local MySQL configuration if required.

---

## 📂 Repository Structure

```text
sales-dashboard-project/
│
├── data/
│   ├── sales_dashboard_dataset_10000_rows.xlsx
│   └── salesdata-cleaned.csv
│
├── docs/
│   ├── cleaning_log.md
│   ├── dashboard_guide.md
│   ├── dax_measures.md
│   └── insights.md
│
├── excel/
│   └── sales-cleaned.xlsx
│
├── powerbi/
│   ├── page1_executive.png
│   ├── page2_product.png
│   ├── page3_regional.png
│   ├── sales_dashboard.pbix
│   └── theme.json
│
├── sql/
│   ├── 01_create_schema.sql
│   ├── 02_import_data.sql
│   ├── 03_analysis_queries.sql
│   └── 04_views.sql
│
└── README.md
```

---

## 📌 Project Takeaways

Through this project, I gained practical experience in:

- Cleaning and preparing datasets using Excel.
- Designing relational databases and importing data using MySQL.
- Writing SQL queries to solve business-related questions.
- Creating reusable SQL views.
- Developing interactive dashboards using Power BI.
- Creating DAX measures for business performance analysis.
- Presenting data-driven findings through visualizations and business recommendations.

---

## 👤 Author

**Sakthi Ram**

- GitHub: [@ram02913](https://github.com/ram02913)
- Project Repository: [Sales Dashboard Project](https://github.com/ram02913/sales-dashboard-project)

---

## 📜 License

This project is created for educational, learning and portfolio purposes.
