import pandas as pd
import sqlite3

# Read cleaned dataset
df = pd.read_csv("Data/customer_churn_cleaned.csv")

# Connect to database
conn = sqlite3.connect("customer_churn.db")

# Load data into SQLite table
df.to_sql("staging_churn", conn, if_exists="replace", index=False)

# Verify row count
result = pd.read_sql(
    "SELECT COUNT(*) AS total_rows FROM staging_churn",
    conn
)

print(result)

conn.close()
print("Data loaded successfully!")