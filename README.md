# Retail Sales & Store Performance Analysis

## Project Overview
An end-to-end entry-level Data Analytics project analyzing retail store transactions across major Indian cities. The goal is to clean raw order data, identify top-performing product categories and cities, and visualize monthly revenue trends to support inventory and marketing decisions.

## Tools & Technologies Used
- **Microsoft Excel:** Data cleaning (`TRIM`, `PROPER`, Remove Duplicates), calculated columns (`IF`), PivotTables, and Dashboard visualization.
- **Python (Core):** Automated CSV parsing and revenue aggregation using `csv`, dictionaries, loops, and functions.
- **MySQL:** Relational table creation and business querying (`GROUP BY`, `HAVING`, `ORDER BY`, aggregate functions).

## Project Structure
```text
retail-sales-analysis/
├── data/
│   ├── raw_sales_data.csv
│   ├── cleaned_sales_data.csv
│   └── cleaned_sales_data.xlsx
├── python/
│   └── sales_analysis.py
├── sql/
│   └── retail_queries.sql
├── screenshots/
│   ├── excel_dashboard.png
│   ├── mysql_output.png
│   └── python_output.png
└── README.md
```

## Key Business Findings
- **Total Revenue:** Rs. 54,837.50 across **20 unique orders** (Average Order Value: **Rs. 2,741.88**).
- **Top Product Category:** **Electronics** led revenue at **Rs. 18,395.00** (33.5% of total sales), followed by Groceries (Rs. 14,727.50).
- **Top Performing City:** **Chennai** generated the highest revenue at **Rs. 18,237.50**, followed by Delhi (Rs. 10,920.00) and Bangalore (Rs. 10,500.00).
- **Peak Sales Month:** **February** recorded the highest monthly revenue (**Rs. 14,010.00**), while **May** saw the highest order count (5 orders).

## Dashboard & Analysis Previews

### Excel Visual Dashboard
![Excel Dashboard](screenshots/excel_dashboard.png)

### MySQL Query Output
![MySQL Output](screenshots/mysql_output.png)

### Python Summary Output
![Python Output](screenshots/python_output.png)
