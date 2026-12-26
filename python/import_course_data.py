"""Import the supplied Little Lemon Orders CSV into the MySQL database.

Run after executing database/LittleLemon_schema.sql and setting python/.env.
The importer creates missing customer records and inserts each order once.
"""
from pathlib import Path
import csv
from decimal import Decimal
from datetime import date
from db import get_connection

CSV_PATH = Path(__file__).resolve().parents[1] / "data" / "LittleLemon_Orders.csv"

def as_date(value):
    return date.fromisoformat(value) if value else None

def main():
    if not CSV_PATH.exists():
        raise FileNotFoundError(f"Dataset not found: {CSV_PATH}")

    conn = get_connection()
    cur = conn.cursor()
    customer_sql = """INSERT INTO Customers
        (CustomerID, CustomerName, City, Country, PostalCode, CountryCode)
        VALUES (%s,%s,%s,%s,%s,%s)
        ON DUPLICATE KEY UPDATE CustomerName=VALUES(CustomerName),
        City=VALUES(City), Country=VALUES(Country), PostalCode=VALUES(PostalCode),
        CountryCode=VALUES(CountryCode)"""
    order_sql = """INSERT IGNORE INTO Orders
        (OrderID, CustomerID, OrderDate, DeliveryDate, Cost, Sales, Quantity,
         Discount, DeliveryCost, CourseName, CuisineName, StarterName,
         DessertName, Drink, Sides)
        VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)"""

    customer_rows, order_rows = [], []
    with CSV_PATH.open("r", encoding="utf-8-sig", newline="") as handle:
        for row in csv.DictReader(handle):
            customer_rows.append((row["Customer_ID"], row["Customer_Name"], row["City"],
                row["Country"], row["Postal_Code"], row["Country_Code"]))
            order_rows.append((row["Order_ID"], row["Customer_ID"],
                as_date(row["Order_Date"]), as_date(row["Delivery_Date"]),
                Decimal(row["Cost"]), Decimal(row["Sales"]), int(row["Quantity"]),
                Decimal(row["Discount"]), Decimal(row["Delivery_Cost"]),
                row["Course_Name"], row["Cuisine_Name"], row["Starter_Name"],
                row["Desert_Name"], row["Drink"], row["Sides"]))
    try:
        cur.executemany(customer_sql, customer_rows)
        cur.executemany(order_sql, order_rows)
        conn.commit()
        print(f"Customer rows processed: {len(customer_rows)}")
        print(f"Order rows processed: {len(order_rows)}")
        cur.execute("SELECT COUNT(*) FROM Orders")
        print(f"Total orders now in database: {cur.fetchone()[0]}")
    except Exception:
        conn.rollback()
        raise
    finally:
        cur.close()
        conn.close()

if __name__ == "__main__":
    main()
