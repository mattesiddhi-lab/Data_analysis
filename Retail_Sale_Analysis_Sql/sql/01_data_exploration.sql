
-- ==================================================
-- Project: Retail Sales Analysis
-- File: 01_data_exploration.sql
-- Purpose: Initial exploration of retail sales data
-- Database: retail_sales
-- ==================================================

USE retail_sales;

-- 1. Total number of records
SELECT COUNT(*) AS Total_Rows
FROM data;

-- 2. Unique orders
SELECT COUNT(DISTINCT order_id) AS Unique_Orders
FROM data;

-- 3. Unique customers
SELECT COUNT(DISTINCT customer_id) AS Unique_Customers
FROM data;

-- 4. Inspect sample records
SELECT *
FROM data
LIMIT 10;

-- 5. Check table structure
DESCRIBE data;

-- 6. Check order status distribution
SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM data
GROUP BY order_status;
