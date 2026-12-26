USE LittleLemonDB;

INSERT INTO Customers(CustomerID, CustomerName, City, Country, PostalCode, CountryCode)
VALUES
('CUST-001','Aarav Sharma','Chennai','India','600001','IN'),
('CUST-002','Maya Patel','Coimbatore','India','641001','IN'),
('CUST-003','Noah Wilson','London','United Kingdom','SW1A','GB')
ON DUPLICATE KEY UPDATE CustomerName=VALUES(CustomerName);

INSERT INTO Employees(FirstName, LastName, Role, Email)
VALUES ('Olivia','Martin','Restaurant Manager','olivia.manager@example.com')
ON DUPLICATE KEY UPDATE Role=VALUES(Role);

INSERT INTO MenuItems(ItemName, Category, Price) VALUES
('Bruschetta','Starter',6.50),
('Margherita Pizza','Main',12.00),
('Tiramisu','Dessert',5.00)
;
