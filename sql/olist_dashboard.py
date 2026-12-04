
import mysql.connector
import matplotlib.pyplot as plt
from getpass import getpass

# Connect to MySQL
password = getpass("Enter your MySQL password: ")

connection = mysql.connector.connect(
    host="127.0.0.1",
    port=3306,
    user="root",
    password=password,
    database="olist_sql_project"
)

cursor = connection.cursor()

# 1. Total orders and customer records
cursor.execute("""
    SELECT
        COUNT(*),
        COUNT(DISTINCT customer_id)
    FROM olist_orders_dataset
""")
total_orders, total_customers = cursor.fetchone()

# 2. Order status distribution
cursor.execute("""
    SELECT order_status, COUNT(*)
    FROM olist_orders_dataset
    GROUP BY order_status
    ORDER BY COUNT(*) DESC
""")
status_data = cursor.fetchall()

# 3. Monthly order trend
cursor.execute("""
    SELECT
        DATE_FORMAT(order_purchase_timestamp, '%Y-%m'),
        COUNT(*)
    FROM olist_orders_dataset
    GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
    ORDER BY 1
""")
monthly_data = cursor.fetchall()

# 4. Top 10 customer states
cursor.execute("""
    SELECT customer_state, COUNT(*)
    FROM olist_customers_dataset
    GROUP BY customer_state
    ORDER BY COUNT(*) DESC
    LIMIT 10
""")
state_data = cursor.fetchall()

# 5. On-time and late deliveries
cursor.execute("""
    SELECT
        CASE
            WHEN order_delivered_customer_date
                 <= order_estimated_delivery_date
            THEN 'On Time'
            ELSE 'Late'
        END,
        COUNT(*)
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
    GROUP BY 1
""")
delivery_data = cursor.fetchall()

cursor.close()
connection.close()

# Prepare chart data
statuses = [row[0] for row in status_data]
status_counts = [row[1] for row in status_data]

months = [row[0] for row in monthly_data]
monthly_orders = [row[1] for row in monthly_data]

states = [row[0] for row in state_data]
state_counts = [row[1] for row in state_data]

delivery_labels = [row[0] for row in delivery_data]
delivery_counts = [row[1] for row in delivery_data]

# Calculate delivery percentages
delivered_total = sum(delivery_counts)
delivery_percentages = [
    count / delivered_total * 100 for count in delivery_counts
]

# Create dashboard
fig, axes = plt.subplots(2, 2, figsize=(18, 12))

fig.suptitle(
    "BRAZILIAN E-COMMERCE ANALYTICS DASHBOARD",
    fontsize=20,
    fontweight="bold",
    y=0.99,
    color="#1F2937"
)

# KPI cards
fig.text(
    0.25, 0.84,
    f"TOTAL ORDERS\n{total_orders:,}",
    ha="center", va="center",
    fontsize=15, fontweight="bold",
    color="#2563EB",
    bbox=dict(boxstyle="round,pad=0.8", facecolor="white", edgecolor="#D1D5DB")
)

fig.text(
    0.75, 0.84,
    f"CUSTOMER RECORDS\n{total_customers:,}",
    ha="center", va="center",
    fontsize=15, fontweight="bold",
    color="#059669",
    bbox=dict(boxstyle="round,pad=0.8", facecolor="white", edgecolor="#D1D5DB")
)

# Chart 1: Monthly order trend
axes[0, 0].plot(months, monthly_orders, marker="o")
axes[0, 0].set_title("Monthly Order Trend", fontsize=13, fontweight="bold", pad=12)
axes[0, 0].set_xlabel("Month")
axes[0, 0].set_ylabel("Number of Orders")
axes[0, 0].set_xticks(range(0, len(months), 2))
axes[0, 0].set_xticklabels(months[::2], rotation=45, ha="right", fontsize=9)
axes[0, 0].grid(True, alpha=0.3)

# Chart 2: Order status distribution
axes[0, 1].barh(statuses[::-1], status_counts[::-1])
axes[0, 1].set_title("Order Status Distribution", fontsize=13, fontweight="bold", pad=12)
axes[0, 1].set_xlabel("Number of Orders")
axes[0, 1].grid(axis="x", alpha=0.3)

# Chart 3: Top 10 customer states
axes[1, 0].barh(states[::-1], state_counts[::-1])
axes[1, 0].set_title("Top 10 Customer States", fontsize=13, fontweight="bold", pad=12)
axes[1, 0].set_xlabel("Number of Customer Records")
axes[1, 0].grid(axis="x", alpha=0.3)

# Chart 4: Delivery performance
axes[1, 1].pie(
    delivery_counts,
    labels=delivery_labels,
    autopct="%1.1f%%",
    startangle=90
)
axes[1, 1].set_title("On-Time vs Late Deliveries", fontsize=13, fontweight="bold", pad=12)

# Layout and save
plt.tight_layout(rect=[0.04, 0.04, 0.96, 0.78], h_pad=4.5, w_pad=3.0)

plt.savefig(
    "olist_dashboard.png",
    dpi=300,
    bbox_inches="tight"
)

print("Dashboard saved as olist_dashboard.png")

plt.show()

