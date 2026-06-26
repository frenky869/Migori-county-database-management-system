import pyodbc
import pandas as pd
from datetime import datetime

# Connection string (Windows Authentication)
conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=FRENKY,1433;"          # SQL Server instance name
    "DATABASE=MigoriCountyDB;"     # Database name
    "Trusted_Connection=yes;"      # Uses your Windows login
)

conn = None

try:
    # 1. EXTRACT: Read daily revenue CSV
    csv_path = r"C:\Users\marti\Downloads\Migori county database\data.csv"
    df = pd.read_csv(csv_path)
    print("CSV Columns:", df.columns.tolist())
    print("First rows:\n", df.head())  # Debug: show sample data

    # Expected CSV headers: CitizenID, StreamID, SubCounty, Amount
    # 2. TRANSFORM: Clean data
    df = df.dropna(subset=['CitizenID', 'StreamID', 'SubCounty', 'Amount'])
    df = df[df['Amount'] > 0]

    # 3. LOAD: Insert into Revenue.Transactions
    conn = pyodbc.connect(conn_str)
    cursor = conn.cursor()
    cursor.fast_executemany = True  # optional performance boost

    success_count = 0
    fail_count = 0

    for _, row in df.iterrows():
        try:
            cursor.execute("""
                INSERT INTO Revenue.Transactions (CitizenID, StreamID, SubCounty, Amount, TransactionDate)
                VALUES (?, ?, ?, ?, ?)
            """, row['CitizenID'], row['StreamID'], row['SubCounty'], row['Amount'], datetime.now())
            success_count += 1
        except Exception as e:
            fail_count += 1
            print("Row failed:", row.to_dict(), "Error:", e)

    conn.commit()
    cursor.close()
    print(f"ETL finished: {success_count} rows inserted, {fail_count} rows failed at {datetime.now()}")

except Exception as e:
    print("ETL Failed:", e)

finally:
    if conn:
        conn.close()
