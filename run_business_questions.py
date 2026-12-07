
import sqlite3

conn = sqlite3.connect("customer_churn.db")

with open(
    "SQL_Scripts/04_business_questions_sqlite.sql",
    encoding="utf-8"
) as file:
    sql_script = file.read()

# Remove SQL comments and divide the script into statements
import re

sql_script = re.sub(r"--.*", "", sql_script)

queries = [
    query.strip()
    for query in sql_script.split(";")
    if query.strip()
]

for number, query in enumerate(queries, start=1):
    print("\n" + "=" * 60)
    print(f"QUERY {number}")
    print("=" * 60)

    cursor = conn.execute(query)

    if cursor.description:
        columns = [item[0] for item in cursor.description]
        print(" | ".join(columns))

        for row in cursor.fetchall():
            print(" | ".join(str(value) for value in row))

conn.close()
print("\nAll business queries executed successfully!")
