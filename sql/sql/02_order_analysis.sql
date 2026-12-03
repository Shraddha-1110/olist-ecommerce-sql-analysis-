-- =====================================================
-- PROJECT: Brazilian E-commerce Sales & Customer Analytics
-- TOOL: MySQL
-- FILE: 02_order_analysis.sql
-- PURPOSE: Analyze order trends and order status
-- =====================================================

USE olist_sql_project;

-- 1. Order status distribution
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM olist_orders_dataset),
        2
    ) AS percentage
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;

-- 2. Monthly order trend
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_month
ORDER BY order_month;

-- 3. Identify the month with the highest number of orders
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_month
ORDER BY total_orders DESC
LIMIT 1;

-- 4. Yearly order trend
SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_year
ORDER BY order_year;
