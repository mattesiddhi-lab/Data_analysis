
-- ============================================
-- PROJECT: Retail Sales SQL Analysis
-- FILE: 02_data_cleaning.sql
-- PURPOSE: Data quality checks and correction
-- ============================================

USE retail_sales;

-- 1. Check total rows
SELECT COUNT(*) AS total_rows
FROM data;

-- 2. Check duplicate order IDs
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM data
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 3. Check NULL values in important columns
SELECT
    SUM(order_id IS NULL) AS null_order_id,
    SUM(order_date IS NULL) AS null_order_date,
    SUM(customer_id IS NULL) AS null_customer_id,
    SUM(customer_name IS NULL) AS null_customer_name,
    SUM(city IS NULL) AS null_city,
    SUM(state IS NULL) AS null_state,
    SUM(product IS NULL) AS null_product,
    SUM(category IS NULL) AS null_category,
    SUM(quantity IS NULL) AS null_quantity,
    SUM(unit_price IS NULL) AS null_unit_price,
    SUM(discount_pct IS NULL) AS null_discount_pct,
    SUM(sales IS NULL) AS null_sales,
    SUM(profit IS NULL) AS null_profit,
    SUM(order_status IS NULL) AS null_order_status
FROM data;

-- 4. Check invalid numeric values
SELECT *
FROM data
WHERE quantity <= 0
   OR unit_price <= 0
   OR discount_pct < 0
   OR discount_pct > 100
   OR sales < 0
   OR sales = 0;

-- 5. Check inconsistent customer information
SELECT
    customer_id,
    COUNT(DISTINCT customer_name) AS different_names,
    COUNT(DISTINCT city) AS different_cities
FROM data
GROUP BY customer_id
HAVING COUNT(DISTINCT customer_name) > 1
    OR COUNT(DISTINCT city) > 1;

-- 6. Check order status distribution
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM data
GROUP BY order_status;

-- 7. Check negative-profit records
SELECT
    order_status,
    COUNT(*) AS loss_records
FROM data
WHERE profit < 0
GROUP BY order_status;

-- 8. Correct profit_loss classification
UPDATE data
SET profit_loss =
    CASE
        WHEN profit < 0 THEN 'Loss'
        WHEN profit = 0 THEN 'Break-even'
        WHEN profit <= 5000 THEN 'Low Profit'
        ELSE 'High Profit'
    END;

-- 9. Verify profit_loss classification
SELECT
    profit_loss,
    COUNT(*) AS total_records
FROM data
GROUP BY profit_loss
ORDER BY total_records DESC;

-- 10. Final dataset summary
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM data;
