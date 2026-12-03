-- =====================================================
-- PROJECT: Brazilian E-commerce Sales & Customer Analytics
-- TOOL: MySQL
-- FILE: 06_delivery_analysis.sql
-- PURPOSE: Analyze delivery time and performance
-- =====================================================

USE olist_sql_project;

-- 1. Overall delivery performance
SELECT
    COUNT(*) AS delivered_orders,
    ROUND(
        AVG(DATEDIFF(
            order_delivered_customer_date,
            order_purchase_timestamp
        )), 2
    ) AS average_delivery_days,
    MIN(DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    )) AS minimum_delivery_days,
    MAX(DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    )) AS maximum_delivery_days
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

-- 2. On-time vs late deliveries
SELECT
    CASE
        WHEN order_delivered_customer_date
             <= order_estimated_delivery_date
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM olist_orders_dataset
         WHERE order_status = 'delivered'),
        2
    ) AS percentage
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_status;

-- 3. Average delay among late deliveries
SELECT
    COUNT(*) AS late_orders,
    ROUND(
        AVG(DATEDIFF(
            order_delivered_customer_date,
            order_estimated_delivery_date
        )), 2
    ) AS average_delay_days,
    MAX(DATEDIFF(
        order_delivered_customer_date,
        order_estimated_delivery_date
    )) AS maximum_delay_days
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date >
      order_estimated_delivery_date;

-- 4. Monthly delivery performance
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS delivered_orders,
    ROUND(
        AVG(DATEDIFF(
            order_delivered_customer_date,
            order_purchase_timestamp
        )), 2
    ) AS average_delivery_days
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
GROUP BY order_month
ORDER BY order_month;

-- 5. Month with the highest average delivery time
-- Consider only months with at least 100 delivered orders
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS delivered_orders,
    ROUND(
        AVG(DATEDIFF(
            order_delivered_customer_date,
            order_purchase_timestamp
        )), 2
    ) AS average_delivery_days
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
GROUP BY order_month
HAVING COUNT(*) >= 100
ORDER BY average_delivery_days DESC
LIMIT 1;
