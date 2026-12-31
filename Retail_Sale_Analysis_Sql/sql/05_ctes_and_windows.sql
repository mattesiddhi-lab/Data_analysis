
USE retail_sales;

-- ==========================================
-- 05: CTEs AND WINDOW FUNCTIONS
-- ==========================================


-- 1. Month-over-month sales and profit comparison using LAG()

WITH monthly_sales AS (
    SELECT
        YEAR(order_date) AS year_num,
        MONTH(order_date) AS month_num,
        MONTHNAME(order_date) AS month_name,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM data
    WHERE order_status = 'Delivered'
    GROUP BY
        YEAR(order_date),
        MONTH(order_date),
        MONTHNAME(order_date)
),
monthly_comparison AS (
    SELECT
        *,
        LAG(total_sales) OVER (
            ORDER BY year_num, month_num
        ) AS previous_month_sales,
        LAG(total_profit) OVER (
            ORDER BY year_num, month_num
        ) AS previous_month_profit
    FROM monthly_sales
)
SELECT
    year_num,
    month_name,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(previous_month_sales, 2) AS previous_month_sales,
    ROUND(total_sales - previous_month_sales, 2) AS sales_change,
    ROUND(
        (total_sales - previous_month_sales)
        / NULLIF(previous_month_sales, 0) * 100, 2
    ) AS sales_change_percentage,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(previous_month_profit, 2) AS previous_month_profit
FROM monthly_comparison
ORDER BY year_num, month_num;


-- 2. Rank products by profit within each category using DENSE_RANK()

WITH product_performance AS (
    SELECT
        category,
        product,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM data
    WHERE order_status = 'Delivered'
    GROUP BY category, product
)
SELECT
    category,
    product,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(total_profit, 2) AS total_profit,
    DENSE_RANK() OVER (
        PARTITION BY category
        ORDER BY total_profit DESC
    ) AS profit_rank
FROM product_performance
ORDER BY category, profit_rank;


-- 3. Find the top 3 highest-value orders in each category using ROW_NUMBER()

WITH ranked_orders AS (
    SELECT
        order_id,
        category,
        product,
        sales,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY sales DESC
        ) AS order_rank
    FROM data
    WHERE order_status = 'Delivered'
)
SELECT
    order_id,
    category,
    product,
    ROUND(sales, 2) AS sales,
    order_rank
FROM ranked_orders
WHERE order_rank <= 3
ORDER BY category, order_rank;


-- 4. Rank cities by delivered sales using RANK()

WITH city_performance AS (
    SELECT
        city,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        COUNT(*) AS total_orders
    FROM data
    WHERE order_status = 'Delivered'
    GROUP BY city
)
SELECT
    city,
    total_orders,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(total_profit, 2) AS total_profit,
    RANK() OVER (
        ORDER BY total_sales DESC
    ) AS sales_rank
FROM city_performance
ORDER BY sales_rank;


-- 5. Calculate cumulative monthly sales and cumulative sales contribution

WITH monthly_sales AS (
    SELECT
        YEAR(order_date) AS year_num,
        MONTH(order_date) AS month_num,
        MONTHNAME(order_date) AS month_name,
        SUM(sales) AS total_sales
    FROM data
    WHERE order_status = 'Delivered'
    GROUP BY
        YEAR(order_date),
        MONTH(order_date),
        MONTHNAME(order_date)
)
SELECT
    year_num,
    month_name,
    ROUND(total_sales, 2) AS monthly_sales,
    ROUND(
        SUM(total_sales) OVER (
            ORDER BY year_num, month_num
        ), 2
    ) AS cumulative_sales,
    ROUND(
        SUM(total_sales) OVER (
            ORDER BY year_num, month_num
        ) / SUM(total_sales) OVER () * 100, 2
    ) AS cumulative_sales_percentage
FROM monthly_sales
ORDER BY year_num, month_num;
