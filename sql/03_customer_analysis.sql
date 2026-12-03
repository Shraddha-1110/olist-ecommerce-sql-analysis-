-- =====================================================
-- PROJECT: Brazilian E-commerce Sales & Customer Analytics
-- TOOL: MySQL
-- FILE: 03_customer_analysis.sql
-- PURPOSE: Analyze customer behaviour and distribution
-- =====================================================

USE olist_sql_project;

-- 1. Total customers and unique customer records
SELECT
    COUNT(*) AS total_customer_records,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset;

-- 2. One-time vs repeat customers
SELECT
    CASE
        WHEN customer_order_count = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS customer_order_count
    FROM olist_customers_dataset c
    JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_orders
GROUP BY customer_type;

-- 3. Top 10 repeat customers
SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC
LIMIT 10;

-- 4. Customer distribution by state
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers,
    ROUND(
        COUNT(DISTINCT customer_unique_id) * 100.0 /
        (SELECT COUNT(DISTINCT customer_unique_id)
         FROM olist_customers_dataset),
        2
    ) AS customer_percentage
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY total_customers DESC;
