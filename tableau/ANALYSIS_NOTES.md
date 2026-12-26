# Dataset analysis notes

The provided workbook contains an `Orders` sheet with 21,000 rows and 21 fields. The supplied file currently has 1,000 distinct `Order_ID` values and 1,000 distinct `Customer_ID` values (verify again if the course file changes).

## Recommended Tableau calculated fields
- **Total Orders**: `COUNTD([Order_ID])`
- **Total Sales**: `SUM([Sales])`
- **Total Quantity**: `SUM([Quantity])`
- **Average Discount**: `AVG([Discount])`
- **Profit Estimate**: `SUM([Sales]) - SUM([Cost]) - SUM([Delivery_Cost])`

## Worksheets
1. Sales by Country: `Country` vs `SUM(Sales)`.
2. Sales by Cuisine: `Cuisine_Name` vs `SUM(Sales)`.
3. Orders over Time: `MONTH(Order_Date)` vs `COUNTD(Order_ID)`.
4. Quantity by Course: `Course_Name` vs `SUM(Quantity)`.
5. Discount and Sales: `Discount` vs `SUM(Sales)`.
6. Delivery Cost by Country: `Country` vs `AVG(Delivery_Cost)`.

Use Country, Cuisine_Name, and Order_Date as dashboard filters. Save the finished workbook from Tableau as `LittleLemon_Analysis.twbx` in this folder.

**Data quality note:** The supplied sample contains some delivery dates earlier than order dates. Do not silently modify the course-provided values; if you discuss this in the analysis, call it out as a data-quality observation.
