
-- ============================================
-- PROJECT: Retail Sales SQL Analysis
-- FILE: 04_joins_and_subqueries.sql
-- PURPOSE: JOINs and Subquery Analysis
-- ============================================

USE retail_sales;

-- 1. Compare delivered sales and returned losses by category
SELECT
    d.category,
    d.delivered_sales,
    r.returned_sales,
    r.returned_profit
FROM
(
    SELECT
        category,
        ROUND(SUM(sales), 2) AS delivered_sales
    FROM data
    WHERE order_status = 'Delivered'
    GROUP BY category
) AS d
LEFT JOIN
(
    SELECT
        category,
        ROUND(SUM(sales), 2) AS returned_sales,
        ROUND(SUM(profit), 2) AS returned_profit
    FROM data
    WHERE order_status = 'Returned'
    GROUP BY category
) AS r
ON d.category = r.category
ORDER BY d.delivered_sales DESC;


-- 2. Compare product sales with its category's average product sales
SELECT
    p.category,
    p.product,
    p.product_sales,
    c.average_category_product_sales
FROM
(
    SELECT
        category,
        product,
        ROUND(SUM(sales), 2) AS product_sales
    FROM data
    WHERE order_status = 'Delivered'
    GROUP BY category, product
) AS p
INNER JOIN
(
    SELECT
        category,
        AVG(product_sales) AS average_category_product_sales
    FROM
    (
        SELECT
            category,
            product,
            SUM(sales) AS product_sales
        FROM data
        WHERE order_status = 'Delivered'
        GROUP BY category, product
    ) AS product_totals
    GROUP BY category
) AS c
ON p.category = c.category
ORDER BY p.category, p.product_sales DESC;


-- 3. Find orders with sales above the overall average order value
SELECT
    order_id,
    product,
    category,
    sales
FROM data
WHERE order_status = 'Delivered'
  AND sales > (
      SELECT AVG(sales)
      FROM data
      WHERE order_status = 'Delivered'
  )
ORDER BY sales DESC;


-- 4. Find products whose total sales exceed average product sales
SELECT
    product,
    ROUND(SUM(sales), 2) AS total_sales
FROM data
WHERE order_status = 'Delivered'
GROUP BY product
HAVING SUM(sales) > (
    SELECT AVG(product_sales)
    FROM (
        SELECT
            SUM(sales) AS product_sales
        FROM data
        WHERE order_status = 'Delivered'
        GROUP BY product
    ) AS product_average
)
ORDER BY total_sales DESC;


-- 5. Find products that generated more than ₹1 lakh profit
SELECT
    product,
    ROUND(SUM(profit), 2) AS total_profit
FROM data
WHERE order_status = 'Delivered'
GROUP BY product
HAVING SUM(profit) > 100000
ORDER BY total_profit DESC;
