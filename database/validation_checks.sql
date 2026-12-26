-- Run after schema, sample_data, procedures, and (optionally) CSV import.
USE LittleLemonDB;

-- 1. Confirm tables and imported data
SHOW TABLES;
SELECT COUNT(*) AS OrderCount, MAX(Quantity) AS MaxQuantity FROM Orders;
SELECT COUNT(*) AS CustomerCount FROM Customers;

-- 2. Check required stored procedures exist
SHOW PROCEDURE STATUS WHERE Db = 'LittleLemonDB';

-- 3. Exercise GetMaxQuantity
CALL GetMaxQuantity();

-- 4. Exercise AddBooking using a known sample customer
CALL AddBooking('CUST-001', '2027-01-10', '18:00:00', 1, 2);
SELECT * FROM Bookings ORDER BY BookingID DESC LIMIT 1;

-- 5. Exercise ManageBooking (this implementation also validates and inserts)
CALL ManageBooking('2027-01-10', '19:00:00', 2, 3, 'CUST-002');

-- 6. Exercise UpdateBooking and CancelBooking using the most recently created row
SET @test_booking_id = (SELECT MAX(BookingID) FROM Bookings);
CALL UpdateBooking(@test_booking_id, '2027-01-11', '19:30:00', 2, 4);
CALL CancelBooking(@test_booking_id);
SELECT BookingID, BookingDate, BookingTime, TableNumber, BookingStatus
FROM Bookings WHERE BookingID = @test_booking_id;
