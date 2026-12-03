** Brazilian E-commerce Sales & Customer Analytics Using MySQL **

Project Overview
This project focuses on analyzing Brazilian e-commerce data using MySQL to identify business insights related to order trends, customer purchasing behaviour, seller distribution, payment methods, and delivery performance.

The analysis uses the Olist e-commerce dataset and demonstrates practical SQL skills, including data validation, aggregation, filtering, joins, subqueries, grouping, and date functions.

Objectives
- Validate dataset quality and identify missing or duplicate records.
- Analyze order status and monthly order trends.
- Understand customer purchasing and repeat purchase behaviour.
- Examine seller distribution across Brazilian states.
- Analyze payment methods and transaction patterns.
- Evaluate delivery time and on-time delivery performance.

Tools & Technologies
- MySQL
- MySQL Workbench
- SQL
- GitHub

Dataset Tables Used
- `olist_orders_dataset`
- `olist_customers_dataset`
- `olist_sellers_dataset`
- `olist_order_payments_dataset`
- `olist_order_items_dataset`
- `olist_order_items_backup`
- `olist_order_items_clean`
- `product_category_name_translation`

Key Business Insights

Order Analysis
- Total orders analyzed: 99,441.
- November 2017 recorded the highest monthly order volume, with 7,544 orders.
- Delivered orders accounted for approximately 97.02% of all order records.

Customer Analysis
- Total unique customers: 96,096.
- Repeat customers: 2,997 (approximately 3.12%).
- São Paulo, Rio de Janeiro, and Minas Gerais together accounted for approximately 66.55% of customers.

Seller Analysis
- Total sellers analyzed: 3,095.
- São Paulo had the highest seller concentration, accounting for approximately 59.74% of sellers.
- São Paulo, Paraná, and Minas Gerais together represented approximately 78.90% of sellers.

Payment Analysis
- Total payment records: 13,807.
- Credit card was the most frequently used recognized payment method.
- Some payment types contained unrecognized hash-like values, which were retained and documented rather than assumed or removed.

Delivery Analysis
- Average delivery time for delivered orders: 12.50 days.
- Approximately 91.89% of delivered orders arrived on or before the estimated delivery date.
- Approximately 8.11% of delivered orders were late.

Data Quality Limitations
- The order-items dataset contained substantial duplicate and conflicting order-item records. A backup and exact-duplicate-cleaned table were created, but conflicting records remained. Therefore, order-item-based revenue, product, and seller performance metrics were excluded from reliable business conclusions.
- The payment dataset contained unrecognized payment-type values. These were retained and excluded from recognized payment-method comparisons.
- The products dataset was not available, so product-level sales and category performance analysis could not be completed.
- Some date periods in the orders dataset were incomplete. Monthly and yearly trends should be interpreted with this limitation in mind.

SQL Files
| File | Description |
|---|---|
| `01_data_validation.sql` | Data validation and quality checks |
| `02_order_analysis.sql` | Order status and order trends |
| `03_customer_analysis.sql` | Customer behaviour and repeat purchases |
| `04_seller_analysis.sql` | Seller geographic distribution |
| `05_payment_analysis.sql` | Payment method and transaction analysis |
| `06_delivery_analysis.sql` | Delivery time and performance |

Skills Demonstrated
- SQL data validation
- Data cleaning and duplicate identification
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions
- Subqueries
- CASE statements
- Window functions
- Date and time functions
- Business insight generation

## Conclusion
This project demonstrates how SQL can be used to explore real-world e-commerce data, evaluate operational performance, understand customer behaviour, and identify data-quality challenges before drawing business conclusions.
