
-- ==========================================================
-- Project: Supermarket Sales Performance Analysis
-- Author: Kartik
-- Database: MySQL 8.0
-- Description:
-- End-to-End SQL Data Analysis Project covering
-- Data Validation, Data Cleaning, KPI Analysis,
-- Customer Segmentation and Sales Performance Analysis.
-- ==========================================================

USE sales_dashboard;

-- ==========================================================
-- SECTION 1: DATA OVERVIEW
-- ==========================================================

-- Preview Dataset
SELECT *
FROM supermarket_sales
LIMIT 10;

-- Total Records
SELECT COUNT(*) AS total_records
FROM supermarket_sales;

-- ==========================================================
-- SECTION 2: DATA QUALITY CHECKS
-- ==========================================================

-- Check Missing Values
SELECT
    SUM(invoice_id IS NULL) AS invoice_nulls,
    SUM(branch IS NULL) AS branch_nulls,
    SUM(city IS NULL) AS city_nulls,
    SUM(product_line IS NULL) AS product_line_nulls
FROM supermarket_sales;

-- Check Duplicate Invoice IDs
SELECT
    invoice_id,
    COUNT(*) AS duplicate_count
FROM supermarket_sales
GROUP BY invoice_id
HAVING COUNT(*) > 1;

-- Verify Date Conversion
SELECT
    sale_date,
    MONTHNAME(sale_date) AS month_name
FROM supermarket_sales;

-- ==========================================================
-- SECTION 3: SALES KPIs
-- ==========================================================

-- Total Revenue
SELECT
    ROUND(SUM(total),2) AS total_revenue
FROM supermarket_sales;

-- Total Transactions
SELECT
    COUNT(*) AS total_transactions
FROM supermarket_sales;

-- Average Order Value
SELECT
    ROUND(AVG(total),2) AS avg_order_value
FROM supermarket_sales;

-- ==========================================================
-- SECTION 4: BRANCH PERFORMANCE ANALYSIS
-- ==========================================================

-- Revenue by Branch
SELECT
    branch,
    ROUND(SUM(total),2) AS revenue
FROM supermarket_sales
GROUP BY branch
ORDER BY revenue DESC;

-- Revenue Contribution Percentage
SELECT
    branch,
    ROUND(SUM(total),2) AS revenue,
    ROUND(
        SUM(total) * 100 /
        (SELECT SUM(total) FROM supermarket_sales),
        2
    ) AS revenue_percentage
FROM supermarket_sales
GROUP BY branch
ORDER BY revenue DESC;

-- Transaction Count by Branch
SELECT
    branch,
    COUNT(*) AS transactions
FROM supermarket_sales
GROUP BY branch;

-- ==========================================================
-- SECTION 5: CITY PERFORMANCE ANALYSIS
-- ==========================================================

SELECT
    city,
    ROUND(SUM(total),2) AS revenue
FROM supermarket_sales
GROUP BY city
ORDER BY revenue DESC;

-- ==========================================================
-- SECTION 6: PRODUCT PERFORMANCE ANALYSIS
-- ==========================================================

-- Revenue by Product Line
SELECT
    product_line,
    ROUND(SUM(total),2) AS revenue
FROM supermarket_sales
GROUP BY product_line
ORDER BY revenue DESC;

-- Product Sales Count
SELECT
    product_line,
    COUNT(*) AS sales_count
FROM supermarket_sales
GROUP BY product_line
ORDER BY sales_count DESC;

-- Units Sold by Product Line
SELECT
    product_line,
    SUM(quantity) AS units_sold
FROM supermarket_sales
GROUP BY product_line
ORDER BY units_sold DESC;

-- ==========================================================
-- SECTION 7: CUSTOMER ANALYSIS
-- ==========================================================

-- Customer Type Performance
SELECT
    customer_type,
    COUNT(*) AS transactions,
    ROUND(SUM(total),2) AS revenue
FROM supermarket_sales
GROUP BY customer_type
ORDER BY revenue DESC;

-- Gender-wise Revenue
SELECT
    gender,
    ROUND(SUM(total),2) AS revenue
FROM supermarket_sales
GROUP BY gender
ORDER BY revenue DESC;

-- ==========================================================
-- SECTION 8: PAYMENT ANALYSIS
-- ==========================================================

SELECT
    payment,
    COUNT(*) AS transactions,
    ROUND(SUM(total),2) AS revenue
FROM supermarket_sales
GROUP BY payment
ORDER BY revenue DESC;

-- ==========================================================
-- SECTION 9: SALES TREND ANALYSIS
-- ==========================================================

-- Monthly Revenue Trend
SELECT
    MONTHNAME(sale_date) AS month_name,
    ROUND(SUM(total),2) AS revenue
FROM supermarket_sales
GROUP BY MONTHNAME(sale_date)
ORDER BY revenue DESC;

-- ==========================================================
-- SECTION 10: CUSTOMER BEHAVIOR ANALYSIS
-- ==========================================================

-- Peak Shopping Hours
SELECT
    HOUR(sale_time) AS sales_hour,
    COUNT(*) AS transactions
FROM supermarket_sales
GROUP BY HOUR(sale_time)
ORDER BY transactions DESC;

-- ==========================================================
-- SECTION 11: ADVANCED ANALYSIS
-- ==========================================================

-- Top Revenue Product Categories
SELECT
    product_line,
    ROUND(SUM(total),2) AS revenue
FROM supermarket_sales
GROUP BY product_line
ORDER BY revenue DESC
LIMIT 3;

-- Highest Revenue Transactions
SELECT
    invoice_id,
    customer_type,
    product_line,
    total
FROM supermarket_sales
ORDER BY total DESC
LIMIT 10;

-- Customer Rating by Product Line
SELECT
    product_line,
    ROUND(AVG(customer_rating),2) AS avg_rating
FROM supermarket_sales
GROUP BY product_line
ORDER BY avg_rating DESC;

-- Branch Revenue Ranking
SELECT
    branch,
    ROUND(SUM(total),2) AS revenue,
    DENSE_RANK() OVER(
        ORDER BY SUM(total) DESC
    ) AS branch_rank
FROM supermarket_sales
GROUP BY branch;

-- ==========================================================
-- END OF PROJECT
-- ==========================================================