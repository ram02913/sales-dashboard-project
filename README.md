# 📊 Sales Performance Dashboard (2025)

An end-to-end **Sales Analytics Project** using Microsoft Excel, MySQL, and Power BI — covering data cleaning, database management, SQL analysis, and interactive dashboard development.

## 📸 Dashboard Preview

### 1. Executive Overview
![Executive Overview](powerbi/page1_executive.png)

### 2. Product & Category Analysis
![Product & Category Analysis](powerbi/page2_product.png)

### 3. Regional & Sales Rep Performance
![Regional & Sales Rep Performance](powerbi/page3_regional.png)

---

## 🎯 Project Objective

Analyze **10,000 sales transactions from 2025** to identify business trends and generate actionable insights.

The project aims to answer the following questions:

- How is revenue trending month over month?
- Which regions, categories, and products generate the highest revenue and profit?
- How are individual sales representatives performing?
- How do discounts affect overall profit margins?
- Which customer segments contribute the most to sales?

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data inspection, cleaning, and feature engineering |
| MySQL 8 | Relational database, aggregation queries, and views |
| Power BI Desktop | Interactive dashboards and DAX measures |
| Git & GitHub | Version control and project publishing |

---

## 📁 Dataset Overview

- Original Dataset: `data/sales_dashboard_dataset_10000_rows.xlsx`
- Cleaned Dataset: `data/salesdata-cleaned.csv`
- Total Records: 10,000
- Original Columns: 15
- Columns After Cleaning: 19
- Date Range: January 2025 – December 2025

### Dataset Coverage

| Attribute | Details |
|---|---|
| Regions | 4 |
| Cities | 20+ |
| Sales Representatives | 14 |
| Customer Segments | 3 |
| Categories | 3 |
| Sub-Categories | 13 |
| Products | 17 |

### Column Dictionary

| Column | Data Type | Description |
|---|---|---|
| Order_ID | Text | Unique order identifier (e.g., ORD-10001) |
| Order_Date | Date | Date of the transaction |
| Region | Text | South / North / East / West |
| City | Text | Customer city |
| Sales_Rep | Text | Assigned sales representative |
| Customer_Segment | Text | Consumer / Home Office / Corporate |
| Category | Text | Office Supplies / Furniture / Technology |
| Sub_Category | Text | Product sub-category |
| Product_Name | Text | Product description |
| Units_Sold | Integer | Number of units sold |
| Unit_Price | Currency | Price per unit (INR) |
| Discount_Pct | Decimal | Discount percentage (0–0.20) |
| Total_Sales | Currency | Units × Unit Price × (1 − Discount) |
| Total_Cost | Currency | Cost of goods sold |
| Total_Profit | Currency | Total Sales − Total Cost |

---

## 🔄 Project Workflow

The project follows an end-to-end data analytics workflow:

```mermaid
flowchart TD
    A["Raw Excel Dataset"] --> B["Excel Data Cleaning"]
    B --> C["Cleaned CSV File"]
    C --> D["MySQL Database"]
    D --> E["SQL Analysis & Views"]
    E --> F["Power BI Dashboard"]
    F --> G["GitHub Repository"]

    style A fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style B fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style C fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style D fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style E fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style F fill:#DCEBFF,stroke:#244FA8,color:#173B79
    style G fill:#DCEBFF,stroke:#244FA8,color:#173B79
```

---

## 🧹 Excel – Data Preparation

Excel was used for initial data inspection and cleaning.

1. Inspected all 15 original columns for data types, missing values, and duplicates.
2. Verified `Total_Sales` and `Total_Profit` calculations against row-level formulas.
3. Created additional derived columns:
   - Year
   - Month_Num
   - Month_Name
   - Quarter
4. Exported the cleaned dataset as a UTF-8 CSV file.
5. Documented the complete cleaning process.

**Documentation:** `docs/cleaning_log.md`

---

## 🗄️ MySQL – Database & SQL Analysis

MySQL 8 was used to store the cleaned dataset and perform analytical queries.

| File | Description |
|---|---|
| `sql/01_create_schema.sql` | Creates the database and table |
| `sql/02_import_data.sql` | Imports the cleaned CSV dataset |
| `sql/03_analysis_queries.sql` | Contains 10 analytical SQL queries |
| `sql/04_views.sql` | Creates views for Power BI |

SQL analysis covers:

- Monthly revenue and profit trends
- Regional sales performance
- Category and product performance
- Sales representative rankings
- Customer segment analysis
- Discount and profit margin analysis

---

## 📈 Power BI – Interactive Dashboard

**Dashboard File:** `powerbi/sales_dashboard.pbix`

**Theme:** `powerbi/theme.json`

The dashboard contains three interactive pages.

### Page 1 – Executive Overview

- Key Performance Indicators (KPIs)
- Monthly revenue and profit trends
- Regional sales breakdown
- Category-wise performance

### Page 2 – Product & Category Analysis

- Top 10 products by revenue
- Sub-category treemap
- Product performance comparison
- Discount impact on profit margin

### Page 3 – Regional & Sales Rep Performance

- Sales representative leaderboard
- Top-performing cities
- Regional performance comparison
- Customer segment analysis

**Additional Documentation:**
- DAX Measures: `docs/dax_measures.md`
- Dashboard Guide: `docs/dashboard_guide.md`

---

## 🔑 Key Business Insights

Across **10,000 orders in 2025**, the business generated **₹2,378.41M in total revenue** and **₹540.48M in profit** (**22.72% overall profit margin**, **₹237.84K average order value**).

1. **Category & Product Mix:** **Technology** drives **63.67% of total revenue (₹1,514M)**—led by *ProBook 15 Gen 4* (~₹360M) and *AirLite 13 Ultrabook*—while **Furniture** delivers the highest profit margin (**~24.5%** vs. ~21.8% for Technology).
2. **Regional Performance:** The **South region** leads in revenue at **₹734.31M (3,163 orders)**, whereas the **North region** achieves the highest profit margin (**22.89%**, ₹584.02M). The **East region** trails in volume at **₹394.01M (1,582 orders)** despite maintaining a healthy **22.65% margin**.
3. **Discount Erosion:** Every 5% discount tier reduces profit margin by roughly **4.5 percentage points**—dropping from **27.31%** at 0% discount (3,484 orders) down to **9.11%** at the 20% discount tier (497 orders).
4. **Customer Segments:** **Consumer** accounts for over half of company revenue at **50.58% (₹1,203M)**, followed by **Corporate** at **29.78% (₹708M)** and **Home Office** at **19.64% (₹467M)**.
5. **Sales Rep Concentration:** The top three reps (**Karthik Rao** at ~₹255M, **Arjun Nair**, and **Priya Menon**) generate **~31% of total revenue**, more than doubling bottom-tier performers like Subhashree Roy (~₹120M).

### 💡 Actionable Recommendations
* **Enforce a 10% Standard Discount Cap:** Preserves a **19.27% profit margin** and prevents severe margin erosion at the 15%–20% tiers without requiring executive sign-off.
* **Bundle High-Volume Tech with High-Margin Furniture:** Pair top-selling laptops with Furniture items to lift blended order margins.
* **Scale East Region Operations & Rep Coaching:** Replicate top-rep playbooks in underperforming territories and expand distribution in the East region where margins are already strong (**22.65%**).




---

## 🚀 How to Reproduce This Project

### 1. Clone the Repository

```bash
git clone https://github.com/ram02913/sales-dashboard-project.git
cd sales-dashboard-project
```

### 2. Create the MySQL Database

```bash
mysql -u root -p < sql/01_create_schema.sql
```

### 3. Import the Cleaned Dataset

```bash
mysql -u root -p --local-infile=1 sales_db < sql/02_import_data.sql
```

### 4. Execute SQL Analysis Queries

```bash
mysql -u root -p sales_db < sql/03_analysis_queries.sql
```

### 5. Create SQL Views

```bash
mysql -u root -p sales_db < sql/04_views.sql
```

### 6. Open the Power BI Dashboard

Open the following file in Power BI Desktop:

`powerbi/sales_dashboard.pbix`

Update the MySQL connection settings to match your local database instance.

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

## 👤 Author

**Sakthi Ram**

- GitHub: [@ram02913](https://github.com/ram02913)
- Project Repository: [Sales Performance Dashboard](https://github.com/ram02913/sales-dashboard-project)

---

## 📜 License

This project is intended for educational and portfolio purposes.
