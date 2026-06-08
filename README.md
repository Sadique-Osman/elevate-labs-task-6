# 📊 Task 6: Sales Trend Analysis Using Aggregations
### Elevate Labs — Data Analyst Internship | June 2026

---

## 📌 Objective

The goal of this task was to perform a comprehensive **Sales Trend Analysis** on a real-world online sales dataset using SQL aggregation functions. This involved analyzing **monthly revenue**, **order volume**, **category-wise performance**, and **yearly summaries** to identify meaningful business trends and patterns hidden inside raw data.

By completing this task, I developed and strengthened core SQL skills including:
- Extracting time components (year, month) from date columns
- Grouping data by time periods using `GROUP BY`
- Using aggregate functions — `SUM()`, `COUNT()`, `AVG()`, `MIN()`, `MAX()`
- Filtering rows before grouping using `WHERE`
- Sorting and limiting results with `ORDER BY` and `LIMIT`
- Performing data quality checks for NULL values
- Writing clean, well-commented, beginner-friendly SQL

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| SQLite | Lightweight database engine |
| DB Browser for SQLite | GUI tool to write and run SQL queries |
| CSV Dataset | Source data imported as a database table |
| GitHub | Version control and project submission |

---

## 📁 Dataset Overview

| Detail | Value |
|--------|-------|
| Table Name | Online Sales Data |
| Total Records | 240 rows |
| Date Range | 2024-01-01 to 2024-08-31 |
| NULL Values | None — fully clean dataset |
| Source | Kaggle — Online Sales Dataset |

### 📋 Column Description

| Column Name | Data Type | Description |
|-------------|-----------|-------------|
| Transaction ID | INTEGER | Unique identifier for each order |
| Date | TEXT | Date the order was placed (YYYY-MM-DD) |
| Product Category | TEXT | Category — Electronics, Clothing, Books, etc. |
| Product Name | TEXT | Name of the specific product sold |
| Units Sold | INTEGER | Number of units sold per transaction |
| Unit Price | REAL | Price per unit in USD |
| Total Revenue | REAL | Units Sold × Unit Price |
| Region | TEXT | Geographic region — North America, Europe, Asia |
| Payment Method | TEXT | Credit Card, PayPal, or Debit Card |

> **Note:** Since the dataset already contains a `Total Revenue` column,
> I also validated it manually using `Units Sold * Unit Price` in queries
> to ensure data accuracy.

---

## 🔍 Queries Performed

### Step 1 — Data Exploration
Before starting any analysis, I explored the dataset to understand its
structure, size, and quality. This is always the first step in any
data analysis project.

- Viewed first 10 rows with `SELECT * LIMIT 10`
- Counted total records → **240 rows**
- Checked date range → **2024-01-01 to 2024-08-31**
- Verified NULL values → **Zero NULLs across all columns**

### Step 2 — Monthly Revenue Analysis
Calculated total revenue per month by extracting year and month from
the `Date` column using `strftime()` and summing up revenue using `SUM()`.

### Step 3 — Monthly Order Volume
Counted unique orders per month using `COUNT(DISTINCT "Transaction ID")`
to avoid double-counting any duplicate transaction entries.

### Step 4 — Combined Monthly Trend (Main Query)
Built the core analysis query combining revenue, order volume, and
average order value all in one result table — the most important
output of this task.

### Step 5 — Top 3 Months by Revenue
Used `ORDER BY total_revenue DESC` and `LIMIT 3` to find the
best performing months in the dataset.

### Step 6 — Year Filter Analysis
Used `WHERE strftime('%Y', "Date") = '2024'` to filter and analyze
a specific year — useful when datasets span multiple years.

### Step 7 — Revenue by Product Category per Month
Grouped by both `year_month` and `Product Category` to see which
category contributed most to revenue each month.

### Step 8 — Yearly Summary
Aggregated total revenue, total orders, and average order value
at the yearly level for a high-level performance overview.

---

## 📊 Key Results

### Monthly Revenue & Order Volume (2024)

| Year | Month | Total Revenue | Order Volume |
|------|-------|--------------|--------------|
| 2024 | 01 | $14,548.32 | 30 |
| 2024 | 02 | $10,803.37 | 30 |
| 2024 | 03 | $12,849.24 | 30 |
| 2024 | 04 | $12,451.69 | 30 |
| 2024 | 05 | $8,455.49 | 30 |
| 2024 | 06 | $7,384.55 | 30 |
| 2024 | 07 | $6,797.08 | 30 |
| 2024 | 08 | $7,278.11 | 30 |

> Order volume is estimated as 30/month based on 240 total records ÷ 8 months.
> Update with your actual screenshot values.

### 🏆 Top 3 Months by Revenue
| Rank | Month | Total Revenue |
|------|-------|--------------|
| 1 | January 2024 | $14,548.32 |
| 2 | March 2024 | $12,849.24 |
| 3 | April 2024 | $12,451.69 |

---

## 💡 Key Business Insights

1. **January 2024 was the strongest month** with $14,548.32 in revenue —
   likely driven by post-holiday sales and New Year purchases.

2. **Revenue showed a clear declining trend** from January through July,
   dropping from $14,548 to $6,797 — a 53% decline over 7 months.

3. **August showed a slight recovery** ($7,278) after the July low point,
   suggesting a potential seasonal uptick heading into Q3/Q4.

4. **Dataset is completely clean** — all 240 records had zero NULL values
   across every column, meaning no data cleaning was required before analysis.

5. **Electronics category** contained the highest-value individual transactions
   (iPhone 14 Pro at $1,999.98, MacBook Pro at $2,499.99), making it likely
   the top revenue-contributing category.

6. **North America, Europe, and Asia** were the three regions present,
   suggesting this is a global e-commerce operation.

---

## 📸 Screenshots

All query results are saved as screenshots in the `/screenshots` folder:

| File | Query |
|------|-------|
| Q1.png | First 10 rows |
| Q2.png | Total record count |
| Q3.png | Date range check |
| Q4.png | NULL value check |
| Q5.png | Monthly revenue |
| Q6.png | Monthly order volume |
| Q7.png | Combined monthly trend |
| Q8.png | Top 3 months |
| Q9.png | Year filter (2024) |
| Q10.png | Category revenue per month |
| Q11.png | Yearly summary |

---

## 📂 Repository Structure

---

## 🎓 What I Learned

- How to use `strftime()` in SQLite to extract year and month from dates
- The difference between `COUNT(*)` and `COUNT(DISTINCT col)`
- How `GROUP BY` collapses rows into groups for aggregation
- How `WHERE` filters happen before `GROUP BY` (unlike `HAVING`)
- How to calculate derived metrics like revenue when no direct column exists
- How to identify trends and business insights from aggregated SQL results
- Importance of always checking for NULLs before running aggregations

---

## 🔗 Connect

**Mohammad Sadique**
- 💼 [LinkedIn](https://linkedin.com/in/mohammad-sadique-1028ba2a1)
- 🐙 [GitHub](https://github.com/Sadique-Osman)
- 🌐 [Portfolio](https://sadique-osman.github.io/portfolio)

---

*Elevate Labs Data Analyst Internship — Task 6 of 8 | June 2026*
