# Little-Lemon-capstone-Project
Meta Database Engineer Professional Certificate – Little Lemon Capstone Project

# Little Lemon Booking System & Order Analysis

This repository contains a MySQL-based booking database starter implementation, a Python client, the supplied Little Lemon order dataset in CSV format, an ER diagram, and Tableau dashboard instructions.

## Dataset
The provided `Orders` worksheet contains 21,000 rows and 21 columns. It is an order-analysis dataset, not a booking-history dataset. The CSV in `data/` is derived directly from the supplied workbook.

## Repository structure
- `database/LittleLemon_schema.sql` — database and table definitions.
- `database/LittleLemon_procedures.sql` — five required stored procedures.
- `database/sample_data.sql` — small sample customer/menu records for testing.
- `python/` — Python MySQL client, command-line booking manager, and CSV importer.
- `data/` — supplied order dataset converted to CSV and notes.
- `diagrams/LittleLemon_ER_Diagram.png` — ER diagram image.
- `tableau/TABLEAU_GUIDE.md` and `tableau/ANALYSIS_NOTES.md` — worksheet/dashboard build instructions and analysis notes.
- `database/validation_checks.sql` — procedure and database validation queries.

## Setup (MySQL 8.0+)
1. Install and start MySQL Server and MySQL Workbench.
2. In Workbench, open and execute `database/LittleLemon_schema.sql`.
3. Execute `database/sample_data.sql`.
4. Execute `database/LittleLemon_procedures.sql`.
5. Copy `python/.env.example` to `python/.env` and enter your local MySQL password.
6. Install Python dependencies and import the provided 21,000-row course dataset with `python import_course_data.py`.
7. In Terminal, run:
   ```bash
   cd python
   python3 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt
   python booking_app.py
   ```
8. Run `database/validation_checks.sql` in Workbench to exercise the procedures.

## Procedure overview
- `GetMaxQuantity()` returns the maximum `Quantity` in the operational `Orders` table.
- `ManageBooking()` checks a table/date/time slot and inserts a booking when available.
- `UpdateBooking()` checks for slot conflicts before updating an active booking.
- `AddBooking()` checks for slot conflicts and adds a booking.
- `CancelBooking()` changes an active booking's status to Cancelled.

## Tableau
Use `data/LittleLemon_Orders.csv` as the Tableau data source. Follow `tableau/TABLEAU_GUIDE.md` to create worksheets and a dashboard. Save the actual Tableau workbook as `tableau/LittleLemon_Analysis.twbx` before submitting.

## Important validation notes
- The SQL and Python files are provided as an implementation, but they must be executed and tested in your MySQL environment before claiming they work.
- The course's peer-review rubric may expect a particular table naming convention or parameter signature. Compare these procedures with your course's exact instructions if they specify signatures elsewhere.
- The final Tableau workbook must be created and saved in Tableau; a guide is not a substitute for the workbook.
