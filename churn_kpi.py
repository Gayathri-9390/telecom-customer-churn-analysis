import sqlite3

conn = sqlite3.connect("customer_churn.db")

query = """
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate
FROM staging_churn;
"""

result = conn.execute(query).fetchone()

print("Total Customers:", result[0])
print("Churned Customers:", result[1])
print("Churn Rate:", str(result[2]) + "%")

conn.close()