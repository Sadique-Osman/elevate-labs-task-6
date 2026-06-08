-- =============================================
-- Task 6: Sales Trend Analysis Using Aggregations
-- Internship: Elevate Labs Data Analyst Internship
-- Tool: SQLite (DB Browser)
-- Table: Online Sales Data
-- Columns: Transaction ID, Date, Product Category,
--          Product Name, Units Sold, Unit Price
-- Revenue = Units Sold * Unit Price
-- =============================================


-- =============================================
-- STEP 1: EXPLORE THE DATA FIRST
-- Always look at your data before analyzing
-- =============================================

-- See first 10 rows
SELECT * 
FROM "Online Sales Data" 
LIMIT 10;

-- Count total rows in dataset
SELECT COUNT(*) AS total_records 
FROM "Online Sales Data";

-- Check date range (earliest and latest order)
SELECT 
  MIN("Date") AS first_order,
  MAX("Date") AS last_order
FROM "Online Sales Data";

-- Check for NULL values (data quality check)
SELECT 
  COUNT(*)                    AS total_rows,
  COUNT("Transaction ID")     AS non_null_transaction_id,
  COUNT("Date")               AS non_null_dates,
  COUNT("Units Sold")         AS non_null_units,
  COUNT("Unit Price")         AS non_null_price
FROM "Online Sales Data";


-- =============================================
-- STEP 2: MONTHLY REVENUE ANALYSIS
-- Revenue = Units Sold * Unit Price
-- GROUP BY groups all rows by year and month
-- SUM adds up revenue within each group
-- =============================================

SELECT
  strftime('%Y', "Date")                      AS year,
  strftime('%m', "Date")                      AS month,
  ROUND(SUM("Units Sold" * "Unit Price"), 2)  AS total_revenue
FROM "Online Sales Data"
GROUP BY year, month
ORDER BY year, month;


-- =============================================
-- STEP 3: MONTHLY ORDER VOLUME
-- COUNT(DISTINCT) avoids counting duplicates
-- =============================================

SELECT
  strftime('%Y', "Date")            AS year,
  strftime('%m', "Date")            AS month,
  COUNT(DISTINCT "Transaction ID")  AS order_volume
FROM "Online Sales Data"
GROUP BY year, month
ORDER BY year, month;


-- =============================================
-- STEP 4: COMBINED — REVENUE + ORDER VOLUME
-- This is the MAIN analysis query
-- =============================================

SELECT
  strftime('%Y', "Date")                      AS year,
  strftime('%m', "Date")                      AS month,
  ROUND(SUM("Units Sold" * "Unit Price"), 2)  AS total_revenue,
  COUNT(DISTINCT "Transaction ID")            AS order_volume,
  ROUND(AVG("Units Sold" * "Unit Price"), 2)  AS avg_order_value
FROM "Online Sales Data"
GROUP BY year, month
ORDER BY year, month;


-- =============================================
-- STEP 5: TOP 3 MONTHS BY REVENUE
-- ORDER BY DESC = highest first
-- LIMIT 3 = only top 3 results
-- =============================================

SELECT
  strftime('%Y', "Date")                      AS year,
  strftime('%m', "Date")                      AS month,
  ROUND(SUM("Units Sold" * "Unit Price"), 2)  AS total_revenue,
  COUNT(DISTINCT "Transaction ID")            AS order_volume
FROM "Online Sales Data"
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 3;


-- =============================================
-- STEP 6: FILTER BY SPECIFIC YEAR (e.g. 2024)
-- WHERE filters rows BEFORE grouping happens
-- Change '2024' to any year in your dataset
-- =============================================

SELECT
  strftime('%m', "Date")                      AS month,
  ROUND(SUM("Units Sold" * "Unit Price"), 2)  AS monthly_revenue,
  COUNT(DISTINCT "Transaction ID")            AS order_volume
FROM "Online Sales Data"
WHERE strftime('%Y', "Date") = '2024'
GROUP BY month
ORDER BY month;


-- =============================================
-- STEP 7: REVENUE BY PRODUCT CATEGORY PER MONTH
-- Goal: Which category performs best each month?
-- =============================================

SELECT
  strftime('%Y-%m', "Date")                   AS year_month,
  "Product Category",
  ROUND(SUM("Units Sold" * "Unit Price"), 2)  AS category_revenue,
  COUNT(DISTINCT "Transaction ID")            AS category_orders
FROM "Online Sales Data"
GROUP BY year_month, "Product Category"
ORDER BY year_month, category_revenue DESC;


-- =============================================
-- STEP 8: YEARLY SUMMARY
-- Goal: Compare total performance year over year
-- =============================================

SELECT
  strftime('%Y', "Date")                      AS year,
  ROUND(SUM("Units Sold" * "Unit Price"), 2)  AS yearly_revenue,
  COUNT(DISTINCT "Transaction ID")            AS total_orders,
  ROUND(AVG("Units Sold" * "Unit Price"), 2)  AS avg_order_value
FROM "Online Sales Data"
GROUP BY year
ORDER BY year;