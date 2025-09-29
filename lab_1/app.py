import os
import pandas as pd
from sqlalchemy import create_engine, text
import time
from io import StringIO

def wait_for_postgres(engine, retries=5, delay=5):
    for i in range(retries):
        try:
            with engine.connect() as connection:
                print("Database connection successful!")
                return True
        except Exception as e:
            print(f"Database connection failed. Retrying in {delay} seconds... ({i+1}/{retries})")
            time.sleep(delay)
    print("Could not connect to the database after several retries. Aborting.")
    return False

def copy_dataframe_to_postgres(engine, df, table_name):
    buffer = StringIO()
    df.to_csv(buffer, index=False, header=False)
    buffer.seek(0)

    conn = engine.raw_connection()
    try:
        with conn.cursor() as cursor:
            cols = ','.join(f'"{c}"' for c in df.columns)
            copy_sql = f"COPY {table_name} ({cols}) FROM STDIN WITH (FORMAT CSV)"
            cursor.copy_expert(sql=copy_sql, file=buffer)
        conn.commit()
    except Exception as e:
        conn.rollback()
        print(f"Error copying data to {table_name}: {e}")
        raise
    finally:
        conn.close()

def export_csv_to_postgres():
    db_user = "user"
    db_password = "password"
    db_host = "localhost"
    db_port = "5432"
    db_name = "store"

    db_url = f"postgresql://{db_user}:{db_password}@{db_host}:{db_port}/{db_name}"
    engine = create_engine(db_url)

    if not wait_for_postgres(engine):
        return

    table_definitions = [
        {
            "name": "customers",
            "file": "customers.csv"
        },
        {
            "name": "suppliers",
            "file": "suppliers.csv"
        },
        {
            "name": "products",
            "file": "products.csv"
        },
        {
            "name": "orders",
            "file": "orders.csv"
        },
        {
            "name": "order_items",
            "file": "order_items.csv"
        },
        {
            "name": "reviews",
            "file": "reviews.csv"
        },
        {
            "name": "shipments",
            "file": "shipments.csv"
        },
        {
            "name": "payment",
            "file": "payment.csv"
        }
    ]

    for table in table_definitions:
        filename = table["file"]
        table_name = table["name"]

        if not os.path.exists(filename):
            print(f"File not found: {filename}. Skipping.")
            continue

        try:
            print(f"Reading data from {filename}...")
            df = pd.read_csv(filename)

            for col in df.columns:
                if 'date' in col:
                    df[col] = pd.to_datetime(df[col], errors='coerce').dt.date

            print(f"Inserting data into {table_name} using COPY...")
            start_time = time.time()
            copy_dataframe_to_postgres(engine, df, table_name)
            end_time = time.time()

            print(f"Successfully exported {filename} to '{table_name}' table in {end_time - start_time:.2f} seconds.")

        except Exception as e:
            print(f"An error occurred while processing {filename}. Halting script.")
            break

if __name__ == "__main__":
    export_csv_to_postgres()

