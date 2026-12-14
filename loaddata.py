import os
from urllib.parse import quote_plus
import mysql.connector
import pandas as pd
from sqlalchemy import create_engine


HOST = "localhost"
PORT = 3306
USER = "root"
PASSWORD = "Vishal@214"   
DATABASE = "Samsung"


CSV_FILES = [
    "dim_customer.csv",
    "dim_date.csv",
    "dim_facility.csv",
    "dim_product.csv",
    "dim_supplier.csv",
    "fact_inventory.csv",
    "fact_procurement.csv",
    "fact_production.csv",
    "fact_sales.csv",
    "fact_shipment.csv",
]

def main():
    
    conn = mysql.connector.connect(
        host=HOST,
        port=PORT,
        user=USER,
        password=PASSWORD
    )
    cursor = conn.cursor()
    cursor.execute(f"CREATE DATABASE IF NOT EXISTS {DATABASE};")
    cursor.close()
    conn.close()
    print(f"Database '{DATABASE}' ready hai.\n")

    
    encoded_password = quote_plus(PASSWORD)
    engine = create_engine(
        f"mysql+mysqlconnector://{USER}:{encoded_password}@{HOST}:{PORT}/{DATABASE}"
    )

    
    for file_name in CSV_FILES:
        if not os.path.exists(file_name):
            print(f"[SKIP] File nahi mili: {file_name}")
            continue

        table_name = os.path.splitext(file_name)[0]
        df = pd.read_csv(file_name)

        
        if file_name == "dim_date.csv" and "date" in df.columns:
            df["date"] = pd.to_datetime(df["date"]).dt.date

        df.to_sql(
            name=table_name,
            con=engine,
            if_exists="replace",
            index=False,
            chunksize=1000
        )
        print(f"[OK] {table_name} -> {len(df)} rows loaded")

    print("\nSabhi tables successfully import ho gayi hain!")

if __name__ == "__main__":
    main()