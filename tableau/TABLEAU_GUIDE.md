# Tableau workbook build guide

The supplied course workbook has an `Orders` worksheet with 21,000 rows. Use `data/LittleLemon_Orders.csv` as the data source in Tableau.

## Suggested worksheets
1. **Sales by Country** — Country on Rows; SUM(Sales) on Columns; sort descending.
2. **Sales by Cuisine** — Cuisine_Name on Rows; SUM(Sales) on Columns.
3. **Orders by Month** — Order_Date (Month) on Columns; COUNTD(Order_ID) on Rows.
4. **Quantity by Course** — Course_Name on Rows; SUM(Quantity) on Columns.
5. **Discount vs Sales** — Discount on Columns; SUM(Sales) on Rows; optional trend line.
6. **Delivery Cost by Country** — Country on Rows; AVG(Delivery_Cost) on Columns.

## Suggested dashboard
Create a dashboard named **Little Lemon Order Insights**:
- KPI cards: SUM(Sales), COUNTD(Order_ID), SUM(Quantity), AVG(Discount).
- Sales by Country chart.
- Monthly Orders trend.
- Sales by Cuisine chart.
- Add filters for Country, Cuisine_Name, and Order_Date.

## Submission
Save the finished workbook from Tableau as `tableau/LittleLemon_Analysis.twbx` (packaged workbook preferred). A real `.twb/.twbx` workbook must be saved by Tableau; this project folder intentionally does not contain a fabricated workbook.
