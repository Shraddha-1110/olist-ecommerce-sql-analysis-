-- =====================================================
-- PROJECT: Brazilian E-commerce Sales & Customer Analytics
-- TOOL: MySQL
-- FILE: 05_payment_analysis.sql
-- PURPOSE: Analyze payment methods and transactions
-- =====================================================

USE olist_sql_project;

-- 1. Total payment records and unique orders
SELECT
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT order_id) AS unique_payment_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM olist_order_payments_dataset;

-- 2. Payment method distribution
SELECT
    payment_type,
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_payment_value DESC;

-- 3. Average payment value by recognized payment method
SELECT
    payment_type,
    COUNT(*) AS total_records,
    ROUND(AVG(payment_value), 2) AS average_payment_value,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM olist_order_payments_dataset
WHERE payment_type IN (
    'credit_card', 'boleto', 'voucher', 'debit_card'
)
GROUP BY payment_type
ORDER BY total_payment_value DESC;

-- 4. Orders with multiple payment records
SELECT
    payment_record_count,
    COUNT(*) AS total_orders
FROM (
    SELECT
        order_id,
        COUNT(*) AS payment_record_count
    FROM olist_order_payments_dataset
    GROUP BY order_id
) AS order_payment_summary
GROUP BY payment_record_count
ORDER BY payment_record_count;

-- 5. Recognized vs unrecognized payment types
SELECT
    CASE
        WHEN payment_type IN (
            'credit_card', 'boleto', 'voucher',
            'debit_card', 'not_defined'
        )
        THEN 'Recognized'
        ELSE 'Unrecognized'
    END AS payment_type_status,
    COUNT(*) AS total_records,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM olist_order_payments_dataset
GROUP BY payment_type_status;

-- 6. Check whether payment orders match the orders table
SELECT
    COUNT(DISTINCT p.order_id) AS unique_payment_orders,
    COUNT(DISTINCT o.order_id) AS matched_orders,
    COUNT(DISTINCT CASE
        WHEN o.order_id IS NULL THEN p.order_id
    END) AS unmatched_payment_orders
FROM olist_order_payments_dataset p
LEFT JOIN olist_orders_dataset o
    ON p.order_id = o.order_id;
