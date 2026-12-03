-- =====================================================
-- PROJECT: Brazilian E-commerce Sales & Customer Analytics
-- TOOL: MySQL
-- FILE: 04_seller_analysis.sql
-- PURPOSE: Analyze seller distribution and geography
-- =====================================================

USE olist_sql_project;

-- 1. Total sellers and unique seller IDs
SELECT
    COUNT(*) AS total_seller_records,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM olist_sellers_dataset;

-- 2. Seller distribution by state
SELECT
    seller_state,
    COUNT(DISTINCT seller_id) AS total_sellers,
    ROUND(
        COUNT(DISTINCT seller_id) * 100.0 /
        (SELECT COUNT(DISTINCT seller_id)
         FROM olist_sellers_dataset),
        2
    ) AS seller_percentage
FROM olist_sellers_dataset
GROUP BY seller_state
ORDER BY total_sellers DESC;

-- 3. Top 10 states by seller concentration
SELECT
    seller_state,
    COUNT(DISTINCT seller_id) AS total_sellers
FROM olist_sellers_dataset
GROUP BY seller_state
ORDER BY total_sellers DESC
LIMIT 10;

-- 4. Compare customer and seller counts in major states
SELECT
    s.seller_state AS state,
    s.total_sellers,
    COALESCE(c.total_customers, 0) AS total_customers
FROM (
    SELECT
        seller_state,
        COUNT(DISTINCT seller_id) AS total_sellers
    FROM olist_sellers_dataset
    GROUP BY seller_state
) AS s
LEFT JOIN (
    SELECT
        customer_state,
        COUNT(DISTINCT customer_unique_id) AS total_customers
    FROM olist_customers_dataset
    GROUP BY customer_state
) AS c
    ON s.seller_state = c.customer_state
ORDER BY total_sellers DESC;
