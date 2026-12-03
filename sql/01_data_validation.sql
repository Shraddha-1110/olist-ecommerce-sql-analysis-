
-- =====================================================
-- PROJECT: Brazilian E-commerce Sales & Customer Analytics
-- TOOL: MySQL
-- FILE: 01_data_validation.sql
-- PURPOSE: Database and data quality validation
-- =====================================================

USE olist_sql_project;

-- 1. Check available tables
SHOW TABLES;

-- 2. Validate orders table
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS unique_orders
FROM olist_orders_dataset;

-- 3. Check missing order information
SELECT
    SUM(CASE WHEN order_id IS NULL OR order_id = '' THEN 1 ELSE 0 END)
        AS missing_order_ids,
    SUM(CASE WHEN customer_id IS NULL OR customer_id = '' THEN 1 ELSE 0 END)
        AS missing_customer_ids,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END)
        AS missing_purchase_dates
FROM olist_orders_dataset;

-- 4. Validate customers table
SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT customer_id) AS unique_customer_ids,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset;

-- 5. Validate sellers table
SELECT
    COUNT(*) AS total_sellers,
    COUNT(DISTINCT seller_id) AS unique_seller_ids
FROM olist_sellers_dataset;

-- 6. Validate original and clean order-items tables
SELECT
    (SELECT COUNT(*) FROM olist_order_items_dataset)
        AS original_rows,
    (SELECT COUNT(*) FROM olist_order_items_backup)
        AS backup_rows,
    (SELECT COUNT(*) FROM olist_order_items_clean)
        AS clean_rows;

-- 7. Check duplicate order-item combinations
SELECT
    COUNT(*) AS duplicate_groups
FROM (
    SELECT order_id, order_item_id
    FROM olist_order_items_clean
    GROUP BY order_id, order_item_id
    HAVING COUNT(*) > 1
) AS duplicates;

-- 8. Validate payment table
SELECT
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT order_id) AS unique_payment_orders,
    SUM(CASE WHEN order_id IS NULL OR order_id = '' THEN 1 ELSE 0 END)
        AS missing_order_ids,
    SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END)
        AS missing_payment_values
FROM olist_order_payments_dataset;

-- 9. Check recognized and unrecognized payment types
SELECT
    CASE
        WHEN payment_type IN (
            'credit_card', 'boleto', 'voucher',
            'debit_card', 'not_defined'
        )
        THEN 'Recognized'
        ELSE 'Unrecognized'
    END AS payment_type_status,
    COUNT(*) AS total_records
FROM olist_order_payments_dataset
GROUP BY payment_type_status;

-- 10. Validate category translation table
SELECT
    COUNT(*) AS total_categories,
    COUNT(DISTINCT `ï»¿product_category_name`)
        AS unique_category_names
FROM product_category_name_translation;
