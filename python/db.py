"""Python client for the Little Lemon MySQL booking database."""
import os
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv

load_dotenv()

def get_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "127.0.0.1"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD", ""),
        database=os.getenv("DB_NAME", "LittleLemonDB"),
    )

def call_procedure(name, args=()):
    """Call one of the project's stored procedures and return result sets."""
    allowed = {"GetMaxQuantity", "ManageBooking", "UpdateBooking", "AddBooking", "CancelBooking"}
    if name not in allowed:
        raise ValueError("Unknown stored procedure")
    conn = get_connection()
    try:
        cursor = conn.cursor(dictionary=True)
        cursor.callproc(name, args)
        results = []
        for result in cursor.stored_results():
            results.append(result.fetchall())
        conn.commit()
        return results
    finally:
        cursor.close()
        conn.close()

if __name__ == "__main__":
    print("Maximum order quantity:", call_procedure("GetMaxQuantity"))
