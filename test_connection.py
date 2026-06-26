import pyodbc

# Connection string using Windows Authentication
conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=FRENKY,1433;"          # Your SQL Server instance name
    "DATABASE=MigoriCountyDB;"     # Your database name
    "Trusted_Connection=yes;"      # Uses your Windows login
)

try:
    conn = pyodbc.connect(conn_str)
    cursor = conn.cursor()
    cursor.execute("SELECT @@VERSION;")
    version = cursor.fetchone()
    print("✅ Connected successfully!")
    print("SQL Server version:", version[0])
    cursor.close()
    conn.close()

except Exception as e:
    print("❌ Connection failed:", e)
