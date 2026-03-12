import pyodbc
import pandas as pd

# SQL Server connection
server = "DESKTOP-VDCPRAQ\SQLEXPRESS"
database = "CustomerAnalytics"

conn = pyodbc.connect(
    f"DRIVER={{SQL Server}};"
    f"SERVER={server};"
    f"DATABASE={database};"
    f"Trusted_Connection=yes;"
)

# Query to get RFM table
query = """
SELECT *
FROM customer_rfm_scores
"""

# Load into pandas dataframe
df = pd.read_sql(query, conn)

print(df.head())
print("Total Customers:", len(df))