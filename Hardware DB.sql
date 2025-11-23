CREATE DATABASE HardwareStoreDB
ON
(
Name=Hard_dat,
FileName='D:\MyHard.mdf',
size=10MB,
maxsize=unlimited,
filegrowth=5MB
)
Log
ON
(
Name='Hard_log',
FileName='D:\MyHardlog.ldf',
size=5MB,
maxsize=30MB,
filegrowth=10%
)

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Address VARCHAR(255),
    Phone VARCHAR(15)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    CustomerID INT,
    PaymentDate DATE,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Invoices (
    InvoiceID INT PRIMARY KEY,
    CustomerID INT,
    InvoiceDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10, 2)
);

CREATE TABLE InvoiceLines (
    LineID INT PRIMARY KEY,
    InvoiceID INT,
    ProductID INT,
    Quantity INT,
    LineTotal DECIMAL(10, 2),
    FOREIGN KEY (InvoiceID) REFERENCES Invoices(InvoiceID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
ALTER TABLE Customers
ADD CONSTRAINT NotNull_Name
CHECK (Name IS NOT NULL);

ALTER TABLE Payments
ADD CONSTRAINT NotNull_Amount
CHECK (Amount IS NOT NULL);

ALTER TABLE Invoices
ADD CONSTRAINT NotNull_TotalAmount
CHECK (TotalAmount IS NOT NULL);

ALTER TABLE Products
ADD CONSTRAINT NotNull_ProductName
CHECK (ProductName IS NOT NULL);

ALTER TABLE InvoiceLines
ADD CONSTRAINT NotNull_Quantity
CHECK (Quantity IS NOT NULL);

CREATE INDEX idx_PaymentDate
ON Payments (PaymentDate);

CREATE INDEX idx_ProductName
ON Products (ProductName);


INSERT INTO Customers (CustomerID, Name, Address, Phone) VALUES
(1, '„Õ„œ —«„Ì', 'œ„‘ﬁ', '0111234567'),
(2, '—Ì„«‰ ⁄·«›', 'Õ·»', '0112345678'),
(3, '⁄»œ«·⁄“Ì“ ’Ì—›Ì', '«··«–ﬁÌ…', '0113456789'),
(4, '⁄·«¡ ⁄ÌÊ‰', 'Õ„’', '0114567890'),
(5, 'Â«œÌ… «·»·ŒÌ', 'œ—⁄«', '0115678901');

INSERT INTO Payments (PaymentID, CustomerID, PaymentDate, Amount) VALUES
(1, 1, '2025-01-01', 500.00),
(2, 2, '2025-01-02', 750.00),
(3, 3, '2025-01-03', 300.00),
(4, 4, '2025-01-04', 450.00),
(5, 5, '2025-01-05', 600.00);

INSERT INTO Invoices (InvoiceID, CustomerID, InvoiceDate, TotalAmount) VALUES
(1, 1, '2025-01-01', 1000.00),
(2, 2, '2025-01-02', 1500.00),
(3, 3, '2025-01-03', 2000.00),
(4, 4, '2025-01-04', 2500.00),
(5, 5, '2025-01-05', 3000.00);

INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES
(1, 'Õ«”» ‘Œ’Ì', ' ÃÂÌ“«  Õ«”Ê»Ì…', 500.00),
(2, '„Õ„Ê·', ' ÃÂÌ“«  Õ«”Ê»Ì…', 750.00),
(3, 'ﬁ—’ ’·»', 'ﬁÿ⁄  »œÌ·', 100.00),
(4, '–«ﬂ—…', 'ﬁÿ⁄  »œÌ·', 200.00),
(5, 'Flash Memory', '„ﬂ„¯·« ', 150.00);

INSERT INTO InvoiceLines (LineID, InvoiceID, ProductID, Quantity, LineTotal) VALUES
(1, 1, 1, 2, 200.00),
(2, 2, 2, 3, 450.00),
(3, 3, 3, 1, 100.00),
(4, 4, 4, 4, 800.00),
(5, 5, 5, 2, 400.00);

SELECT Name FROM Customers 
JOIN Payments ON Customers.CustomerID = Payments.CustomerID 
WHERE PaymentDate BETWEEN '2025-01-01' AND '2025-01-03';

SELECT ProductName 
FROM Products 
WHERE ProductID NOT IN (SELECT ProductID FROM InvoiceLines);

SELECT ProductName, SUM(Quantity) AS TotalSold 
FROM Products 
JOIN InvoiceLines ON Products.ProductID = InvoiceLines.ProductID 
GROUP BY ProductName 
ORDER BY TotalSold DESC ;

CREATE VIEW DailyProfits AS
SELECT PaymentDate, SUM(Amount) AS DailyProfit FROM Payments
GROUP BY PaymentDate;

SELECT * FROM DailyProfits;

