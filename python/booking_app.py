"""Small command-line interface for Little Lemon booking operations."""
from datetime import date, time
from db import call_procedure

def main():
    print("Little Lemon Booking Manager")
    print("1. Add booking\n2. Update booking\n3. Cancel booking\n4. Maximum order quantity")
    choice = input("Choose an option: ").strip()
    try:
        if choice == "1":
            customer = input("Customer ID (must exist): ").strip()
            day = date.fromisoformat(input("Date (YYYY-MM-DD): "))
            slot = time.fromisoformat(input("Time (HH:MM): "))
            table = int(input("Table number: "))
            guests = int(input("Number of guests: "))
            print(call_procedure("AddBooking", (customer, day, slot, table, guests)))
        elif choice == "2":
            booking_id = int(input("Booking ID: "))
            day = date.fromisoformat(input("New date (YYYY-MM-DD): "))
            slot = time.fromisoformat(input("New time (HH:MM): "))
            table = int(input("New table number: "))
            guests = int(input("New guest count: "))
            print(call_procedure("UpdateBooking", (booking_id, day, slot, table, guests)))
        elif choice == "3":
            booking_id = int(input("Booking ID: "))
            print(call_procedure("CancelBooking", (booking_id,)))
        elif choice == "4":
            print(call_procedure("GetMaxQuantity"))
        else:
            print("Please choose 1, 2, 3, or 4.")
    except Exception as exc:
        print(f"Operation failed: {exc}")

if __name__ == "__main__":
    main()
