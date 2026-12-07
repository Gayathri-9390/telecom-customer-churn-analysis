import sqlite3

conn = sqlite3.connect("customer_churn.db")

query = """
SELECT
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate
FROM staging_churn
GROUP BY payment_method
ORDER BY churn_rate DESC;
"""

for row in conn.execute(query):
    print(row)

conn.close()