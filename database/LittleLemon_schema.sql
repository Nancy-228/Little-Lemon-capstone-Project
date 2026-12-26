-- Little Lemon database schema
-- MySQL 8.0+
CREATE DATABASE IF NOT EXISTS LittleLemonDB;
USE LittleLemonDB;

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID VARCHAR(20) PRIMARY KEY,
    CustomerName VARCHAR(120) NOT NULL,
    City VARCHAR(80),
    Country VARCHAR(80),
    PostalCode VARCHAR(20),
    CountryCode VARCHAR(5)
);

CREATE TABLE IF NOT EXISTS Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(60) NOT NULL,
    LastName VARCHAR(60) NOT NULL,
    Role VARCHAR(60) NOT NULL,
    Email VARCHAR(150) UNIQUE
);

CREATE TABLE IF NOT EXISTS Bookings (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID VARCHAR(20) NOT NULL,
    BookingDate DATE NOT NULL,
    BookingTime TIME NOT NULL,
    TableNumber INT NOT NULL,
    NumberOfGuests INT NOT NULL,
    BookingStatus ENUM('Confirmed','Cancelled','Completed') NOT NULL DEFAULT 'Confirmed',
    CreatedAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_bookings_customer FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),
    CONSTRAINT chk_booking_guests CHECK (NumberOfGuests > 0),
    CONSTRAINT chk_table_number CHECK (TableNumber > 0),
    INDEX idx_booking_date_table (BookingDate, TableNumber),
    INDEX idx_booking_customer (CustomerID)
);

CREATE TABLE IF NOT EXISTS MenuItems (
    MenuItemID INT AUTO_INCREMENT PRIMARY KEY,
    ItemName VARCHAR(120) NOT NULL,
    Category VARCHAR(60),
    Price DECIMAL(10,2) NOT NULL,
    IsAvailable BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_menu_price CHECK (Price >= 0)
);

CREATE TABLE IF NOT EXISTS Orders (
    OrderID VARCHAR(30) PRIMARY KEY,
    CustomerID VARCHAR(20),
    BookingID INT NULL,
    OrderDate DATE,
    DeliveryDate DATE,
    Cost DECIMAL(10,2),
    Sales DECIMAL(10,2),
    Quantity INT NOT NULL DEFAULT 1,
    Discount DECIMAL(6,3),
    DeliveryCost DECIMAL(10,2),
    CourseName VARCHAR(100),
    CuisineName VARCHAR(100),
    StarterName VARCHAR(100),
    DessertName VARCHAR(100),
    Drink VARCHAR(100),
    Sides VARCHAR(100),
    CONSTRAINT fk_orders_customer FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),
    CONSTRAINT fk_orders_booking FOREIGN KEY (BookingID)
        REFERENCES Bookings(BookingID),
    INDEX idx_orders_date (OrderDate)
);

-- Import the supplied course spreadsheet into Tableau using the CSV in /data.
-- The Orders table above is the operational relational table; the course file
-- contains 21,000 order-analysis rows and can be analyzed directly in Tableau.
