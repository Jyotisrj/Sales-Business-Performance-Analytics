# Sales-Business-Performance-Analytics

An end-to-end sales and business performance analytics project using **Python, SQL Server, and Power BI** to analyze the Global Superstore dataset and generate actionable business insights.

## Project Overview 

This project analyzes Global Superstore data to understand business performance across sales, profitability, products, customers, regions, markets, and time periods.

The project involves data exploration, cleaning, SQL-based business analysis, and interactive Power BI dashboard development.

The main objective is to identify business trends, evaluate profitability, understand customer and product performance, and present findings through interactive visualizations.

## Tools and Technologies

- **Programming:** Python
- **Libraries:** Pandas, NumPy, Matplotlib, Seaborn
- **Database:** Microsoft SQL Server
- **Database Tool:** SQL Server Management Studio (SSMS)
- **Visualization:** Power BI
- **Development Environment:** Jupyter Notebook, VS Code
- **Version Control:** Git and GitHub

## Dataset

- **Dataset:** Global Superstore
- **Records:** 51,290
- **Columns:** 24
- **Time Period:** 2011–2014
- **Source:** [Global Superstore Dataset – Kaggle](https://www.kaggle.com/datasets/apoorvaappz/global-super-store-dataset)

## Project Progress

### Completed

**Project Setup and Data Preparation**
- Project setup and repository structure.
- Dataset exploration and initial KPI analysis.
- Data quality assessment and validation.
- Data cleaning and preprocessing.
- Cleaned dataset creation.
- Data dictionary documentation.

**Python EDA**
- Dataset inspection and baseline metrics.
- Category and sub-category analysis.
- Product performance analysis.
- Customer segment analysis.

**SQL Analysis – Microsoft SQL Server**
- Database setup and data import.
- Data exploration and validation.
- Overall business KPI analysis.
- Category and product performance analysis.
- Customer analysis.
- Regional and market analysis.
- Time-series analysis.
- Advanced business analysis, including discount, profitability, shipping mode, and order priority.

**Power BI Dashboard**
- Imported cleaned dataset.
- Created DateTable and data relationships.
- Created and validated seven common DAX measures.
- Built the Executive Overview page with:
  - Total Sales
  - Total Profit
  - Total Orders
  - Total Customers
  - Profit Margin
  - Yearly Sales and Profit Trend
  - Sales by Category
  - Profit by Region
  - Year and Region slicers

### In Progress

- Remaining Python EDA and final findings.
- Product Performance dashboard page.
- Sales Trends dashboard page.
- Regional and Customer Analysis dashboard page.
- Final dashboard formatting and validation.

### Upcoming

- Complete all Power BI dashboard pages.
- Prepare final business insights and recommendations.
- Complete project documentation.
- Prepare the final project report and presentation.

## Key Business KPIs

| KPI | Definition |
|---|---|
| Total Sales | Sum of sales |
| Total Profit | Sum of profit |
| Total Orders | Distinct count of order IDs |
| Total Customers | Distinct count of customer IDs |
| Total Quantity | Sum of quantity sold |
| Average Order Value | Total Sales / Total Orders |
| Profit Margin | Total Profit / Total Sales × 100 |

## Project Structure

```text
Sales-Business-Performance-Analytics/
│
├── data/
│   ├── raw/
│   ├── interim/
│   └── processed/
│
├── notebooks/
│
├── src/
│
├── reports/
│   └── figures/
│
├── dashboard/
│   ├── Jyoti_Dashboard.pbix
│   └── screenshots/
│
├── docs/
│
├── sql/
│   └── results/
│
├── requirements.txt
├── README.md
└── .gitignore
```

## Team Collaboration

This is a collaborative analytics project. Team members contribute to data exploration, SQL analysis, dashboard development, documentation, and business insights.

## Project Goal

To transform raw retail sales data into meaningful business insights through data analytics, SQL querying, and interactive Power BI dashboards.

---

**Project Status:** Dashboard Development in Progress

