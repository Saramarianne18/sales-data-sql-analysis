# Sales Data SQL Analysis Project

## Project Overview

This project was completed as part of the AnalystLab Africa Data Analytics Internship Program (Week 3: SQL & Data Querying).

The objective of this project was to use SQL and PostgreSQL to analyze sales transaction data, identify business trends, evaluate customer purchasing behavior, and generate actionable insights to support data-driven decision-making.

The dataset contains historical sales records including customers, products, territories, countries, deal sizes, order values, and sales performance over time.

---

## Project Objectives

This project aimed to:

- Import and manage CSV data in PostgreSQL
- Perform data exploration and validation
- Analyze sales performance using SQL
- Evaluate customer purchasing behavior
- Identify top-performing products and product lines
- Analyze revenue across countries and territories
- Examine sales trends over time
- Apply SQL aggregation, filtering, ranking, and analytical techniques
- Generate business recommendations from data insights

---

## Tools Used

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub
- Microsoft Word

---

## Dataset Overview

The dataset contains sales transaction records with information including:

- Orders
- Customers
- Products
- Countries
- Territories
- Deal Sizes
- Sales Revenue
- Order Dates
- Product Lines

### Key Fields

- ORDERNUMBER
- CUSTOMERNAME
- PRODUCTLINE
- PRODUCTCODE
- COUNTRY
- TERRITORY
- SALES
- QUANTITYORDERED
- DEALSIZE
- YEAR_ID
- MONTH_ID

---

# Database Setup

## Database Creation

A PostgreSQL database named `sales_db` was created to store and analyze the sales data.


![Database Creation](Screenshots/SS01_Create_Database.png)

---

## Table Creation

A sales table was created and configured to match the structure of the CSV dataset.

![Table Creation](Screenshots/SS02_Table_Created.png)

---

## CSV Import

The dataset was successfully imported into PostgreSQL for analysis.

---

# Data Exploration

## Data Preview

The dataset was reviewed to understand its structure and available fields.


![Data Preview](Screenshots/SS03_Data_Preview.png)

---

## Dataset Size

The total number of records was calculated to verify successful import.

![Total Records](Screenshots/SS04_Total_Rows.png)


---

# Business KPIs

## Total Revenue

### Result


![Total Revenue](Screenshots/SS08_Total_Revenue.png)

---

## Average Sale Value

### Result

![Average Sale](Screenshots/SS09_Average_Sale.png)

---

## Total Customers

### Result


![Total Customers](Screenshots/SS10_Total_Customers.png)

---

## Total Sales Records

### Result

**[Insert Total Records]**

### Screenshot

![Total Records](Screenshots/SS05_Total_Records.png)

---

# Revenue Analysis

## Revenue by Country

Revenue was analyzed to determine the highest-performing countries.

![Revenue by Country](Screenshots/SS12_Revenue_By_Country.png)

### Key Insight

Revenue performance varies significantly across countries, highlighting important target markets.

---

## Revenue by Territory

Revenue was evaluated across different sales territories.

![Revenue by Territory](Screenshots/SS19_Revenue_By_Territory.png)

### Key Insight

Certain territories contribute a significantly larger share of total revenue.

---

## Revenue by Deal Size

Revenue was analyzed based on deal size categories.

### Screenshot

![Revenue by Deal Size](Screenshots/SS18_Revenue_By_Deal_Size.png)

### Key Insight

Deal size plays a significant role in overall revenue generation.

---

# Customer Analysis

## Top Customers by Revenue

The highest revenue-generating customers were identified.

![Top Customers](Screenshots/SS11_Top_Customers.png)

### Key Insight

A small group of customers contributes a significant portion of total revenue.

---

## Top Customers by Order Volume

Customers with the highest number of orders were identified.

![Top Customers by Orders](Screenshots/SS17_Top_Customers_Order_Count.png)

### Key Insight

High-frequency customers represent valuable long-term business relationships.

---

## Repeat Customers

Customers with multiple purchases were identified.


![Repeat Customers](Screenshots/SS21_Repeat_Customers.png)

### Key Insight

Customer retention contributes significantly to overall business performance.

---

## Average Customer Spend

Average spending behavior was analyzed across customers.

![Average Customer Spend](Screenshots/SS20_Average_Customer_Spend.png)

---

# Product Performance Analysis

## Top Product Lines

Product line revenue performance was analyzed.

![Top Product Lines](Screenshots/SS13_Top_Product_Lines.png)

### Key Insight

Some product categories consistently outperform others in revenue generation.

---

## Product Line Performance

Product line performance was evaluated using both transaction counts and revenue.

![Product Line Performance](Screenshots/SS24_Product_Line_Performance.png)

---

## Top Products by Revenue

The highest-performing products were identified.

### Screenshot

![Top Products by Revenue](Screenshots/SS22_Top_Products_by_revenue.png)


### Key Insight

A small number of products contribute disproportionately to revenue.

---

## Top Products by Quantity Sold

The most frequently purchased products were identified.

![Top Products by Quantity](Screenshots/SS23_Top_Products_Quantity.png)

---

# Geographic Analysis

## Top Cities by Revenue

Cities generating the highest sales revenue were identified.

![Top Cities](Screenshots/SS16_Top_Cities.png)

### Key Insight

Revenue is concentrated in a small number of cities.

---

# Time-Based Analysis

## Sales by Year

Revenue trends were analyzed across years.

![Sales by Year](Screenshots/SS14_Sales_By_Year.png)

### Key Insight

Sales performance varies across different years, highlighting growth trends.

---

## Sales by Month

Monthly sales trends were analyzed to identify peak sales periods.

![Sales by Month](Screenshots/SS15_Best_Month.png)

### Key Insight

Certain months consistently generate higher revenue than others.

---

# Advanced SQL Analysis

## Customer Revenue Ranking

Window functions were used to rank customers based on revenue contribution.

![Customer Ranking](Screenshots/SS25_Customer_Ranking.png)

---

## Revenue Ranking by Country

Countries were ranked according to total revenue generated.

![Country Ranking](Screenshots/SS26_Country_Ranking.png)

---

# Key Business Findings

## Customer Insights

- Repeat customers contribute significantly to revenue.
- A small number of customers generate a large proportion of sales.
- Customer purchasing behavior varies across markets.

## Revenue Insights

- Revenue is concentrated among top-performing countries and territories.
- Deal size has a direct impact on overall revenue.
- Geographic analysis reveals key revenue-generating regions.

## Product Insights

- Certain product lines consistently outperform others.
- Product sales are concentrated among a subset of high-performing products.
- Product performance analysis can guide inventory and marketing decisions.

## Operational Insights

- Sales trends vary by month and year.
- Customer segmentation can improve targeted marketing strategies.
- SQL provides an efficient framework for extracting actionable business insights.

---

# Conclusion

This project demonstrated the practical application of SQL in analyzing sales transaction data within PostgreSQL.

Through data exploration, aggregation, ranking, and business-focused analysis, meaningful insights were generated regarding customer behavior, product performance, geographic sales trends, and revenue generation. The project reinforced SQL querying skills while highlighting the importance of data-driven decision-making in sales and business operations.

---

## Repository Structure

```text
Sales_Dataset/
│
├── README.md
├── Sales_Analysis.sql
├── Sales_SQL_Report.docx
│
└── Screenshots/
    ├── SS01_Create_Database.png
    ├── SS02_Table_Created.png
    ├── SS03_CSV_Imported.png
    ├── ...
    └── SS31_Indexed_Query.png
```