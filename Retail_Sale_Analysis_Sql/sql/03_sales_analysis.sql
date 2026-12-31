
-- ============================================
-- PROJECT: Retail Sales SQL Analysis
-- FILE: 03_sales_analysis.sql
-- PURPOSE: Business and sales performance analysis
-- ============================================

USE retail_sales;

-- 1. Overall business performance
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)
        AS profit_margin
FROM data;

-- 2. Delivered business performance
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)
        AS profit_margin
FROM data
WHERE order_status = 'Delivered';

-- 3. Monthly sales and profit performance
SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM data
WHERE order_status = 'Delivered'
GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY month_number;

-- 4. Category-wise performance
SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)
        AS profit_margin
FROM data
WHERE order_status = 'Delivered'
GROUP BY category
ORDER BY total_sales DESC;

-- 5. Product-level performance
SELECT
    product,
    category,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)
        AS profit_margin
FROM data
WHERE order_status = 'Delivered'
GROUP BY product, category
ORDER BY total_profit DESC;

-- 6. State-wise performance
SELECT
    state,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM data
WHERE order_status = 'Delivered'
GROUP BY state
ORDER BY total_sales DESC;

-- 7. City-wise performance
SELECT
    city,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM data
WHERE order_status = 'Delivered'
GROUP BY city
ORDER BY total_sales DESC;

-- 8. Order status analysis
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM data
GROUP BY order_status
ORDER BY total_orders DESC;

-- 9. Profit and loss distribution by order status
SELECT
    order_status,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN profit > 0 THEN 1 ELSE 0 END)
        AS profitable_orders,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
        AS loss_orders,
    SUM(CASE WHEN profit = 0 THEN 1 ELSE 0 END)
        AS break_even_orders
FROM data
GROUP BY order_status;

-- 10. Discount impact analysis
SELECT
    CASE
        WHEN discount_pct = 0 THEN 'No Discount'
        WHEN discount_pct <= 10 THEN '1-10%'
        WHEN discount_pct <= 20 THEN '11-20%'
        ELSE 'Above 20%'
    END AS discount_range,
    COUNT(*) AS total_orders,
    ROUND(AVG(sales), 2) AS average_sales,
    ROUND(AVG(profit), 2) AS average_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)
        AS profit_margin
FROM data
WHERE order_status = 'Delivered'
GROUP BY discount_range
ORDER BY MIN(discount_pct);

-- 11. Top 5 products by delivered sales
SELECT
    product,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM data
WHERE order_status = 'Delivered'
GROUP BY product
ORDER BY total_sales DESC
LIMIT 5;

-- 12. Rank products by sales within each category
WITH product_sales AS (
    SELECT
        category,
        product,
        ROUND(SUM(sales), 2) AS total_sales
    FROM data
    WHERE order_status = 'Delivered'
    GROUP BY category, product
)
SELECT
    category,
    product,
    total_sales,
    DENSE_RANK() OVER (
        PARTITION BY category
        ORDER BY total_sales DESC
    ) AS sales_rank
FROM product_sales
ORDER BY category, sales_rank;

-- 13. Monthly running total of delivered sales
WITH monthly_sales AS (
    SELECT
        MONTH(order_date) AS month_number,
        MONTHNAME(order_date) AS month_name,
        SUM(sales) AS total_sales
    FROM data
    WHERE order_status = 'Delivered'
    GROUP BY MONTH(order_date), MONTHNAME(order_date)
)
SELECT
    month_number,
    month_name,
    ROUND(total_sales, 2) AS monthly_sales,
    ROUND(
        SUM(total_sales) OVER (
            ORDER BY month_number
        ), 2
    ) AS running_total_sales
FROM monthly_sales
ORDER BY month_number;
