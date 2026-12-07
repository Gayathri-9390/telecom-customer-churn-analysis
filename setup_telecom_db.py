import sqlite3

conn = sqlite3.connect("customer_churn.db")

print("Database created successfully!")

conn.close()