USE LittleLemonDB;
DELIMITER $$

DROP PROCEDURE IF EXISTS GetMaxQuantity$$
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT COALESCE(MAX(Quantity), 0) AS MaxQuantity
    FROM Orders;
END$$

DROP PROCEDURE IF EXISTS ManageBooking$$
CREATE PROCEDURE ManageBooking(
    IN p_BookingDate DATE,
    IN p_BookingTime TIME,
    IN p_TableNumber INT,
    IN p_NumberOfGuests INT,
    IN p_CustomerID VARCHAR(20)
)
BEGIN
    DECLARE v_count INT DEFAULT 0;
    IF p_NumberOfGuests <= 0 OR p_TableNumber <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Guests and table number must be positive.';
    END IF;

    SELECT COUNT(*) INTO v_count
    FROM Bookings
    WHERE BookingDate = p_BookingDate
      AND BookingTime = p_BookingTime
      AND TableNumber = p_TableNumber
      AND BookingStatus = 'Confirmed';

    IF v_count > 0 THEN
        SELECT 'Table is already booked for that date and time.' AS BookingResult;
    ELSE
        INSERT INTO Bookings(CustomerID, BookingDate, BookingTime, TableNumber, NumberOfGuests)
        VALUES(p_CustomerID, p_BookingDate, p_BookingTime, p_TableNumber, p_NumberOfGuests);
        SELECT 'Booking successfully added.' AS BookingResult, LAST_INSERT_ID() AS BookingID;
    END IF;
END$$

DROP PROCEDURE IF EXISTS UpdateBooking$$
CREATE PROCEDURE UpdateBooking(
    IN p_BookingID INT,
    IN p_BookingDate DATE,
    IN p_BookingTime TIME,
    IN p_TableNumber INT,
    IN p_NumberOfGuests INT
)
BEGIN
    DECLARE v_count INT DEFAULT 0;
    IF p_NumberOfGuests <= 0 OR p_TableNumber <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Guests and table number must be positive.';
    END IF;

    SELECT COUNT(*) INTO v_count
    FROM Bookings
    WHERE BookingDate = p_BookingDate
      AND BookingTime = p_BookingTime
      AND TableNumber = p_TableNumber
      AND BookingStatus = 'Confirmed'
      AND BookingID <> p_BookingID;

    IF v_count > 0 THEN
        SELECT 'Cannot update: requested table slot is already booked.' AS BookingResult;
    ELSE
        UPDATE Bookings
        SET BookingDate = p_BookingDate,
            BookingTime = p_BookingTime,
            TableNumber = p_TableNumber,
            NumberOfGuests = p_NumberOfGuests
        WHERE BookingID = p_BookingID
          AND BookingStatus = 'Confirmed';
        IF ROW_COUNT() = 0 THEN
            SELECT 'No active booking found for that ID.' AS BookingResult;
        ELSE
            SELECT 'Booking successfully updated.' AS BookingResult;
        END IF;
    END IF;
END$$

DROP PROCEDURE IF EXISTS AddBooking$$
CREATE PROCEDURE AddBooking(
    IN p_CustomerID VARCHAR(20),
    IN p_BookingDate DATE,
    IN p_BookingTime TIME,
    IN p_TableNumber INT,
    IN p_NumberOfGuests INT
)
BEGIN
    DECLARE v_count INT DEFAULT 0;
    IF p_NumberOfGuests <= 0 OR p_TableNumber <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Guests and table number must be positive.';
    END IF;

    SELECT COUNT(*) INTO v_count
    FROM Bookings
    WHERE BookingDate = p_BookingDate
      AND BookingTime = p_BookingTime
      AND TableNumber = p_TableNumber
      AND BookingStatus = 'Confirmed';

    IF v_count > 0 THEN
        SELECT 'Table is already booked for that date and time.' AS BookingResult;
    ELSE
        INSERT INTO Bookings(CustomerID, BookingDate, BookingTime, TableNumber, NumberOfGuests)
        VALUES(p_CustomerID, p_BookingDate, p_BookingTime, p_TableNumber, p_NumberOfGuests);
        SELECT 'Booking successfully added.' AS BookingResult, LAST_INSERT_ID() AS BookingID;
    END IF;
END$$

DROP PROCEDURE IF EXISTS CancelBooking$$
CREATE PROCEDURE CancelBooking(IN p_BookingID INT)
BEGIN
    UPDATE Bookings
    SET BookingStatus = 'Cancelled'
    WHERE BookingID = p_BookingID
      AND BookingStatus = 'Confirmed';

    IF ROW_COUNT() = 0 THEN
        SELECT 'No active booking found for that ID.' AS BookingResult;
    ELSE
        SELECT 'Booking successfully cancelled.' AS BookingResult;
    END IF;
END$$

DELIMITER ;
