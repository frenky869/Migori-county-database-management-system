import pyodbc
import pandas as pd

# Connection string (adjust to your SQL Server setup)
conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=FRENKY,1433;"          # SQL Server instance name
    "DATABASE=MigoriCountyDB;"     # Database name
    "Trusted_Connection=yes;"      # Windows Authentication
)

# Connect to SQL Server
conn = pyodbc.connect(conn_str)

# Define your query
query = "SELECT * FROM Citizen.Citizens;"

# Load query results into a DataFrame
df = pd.read_sql(query, conn)

# Export to CSV
output_path = r"C:\Users\marti\Downloads\Migori county database\citizens_export.csv"
df.to_csv(output_path, index=False)

print(f"Data exported successfully to {output_path}")

# Close connection
conn.close()
