CREATE DATABASE RetroPartsStore;
USE RetroPartsStore;

CREATE TABLE Products (
    ID INT IDENTITY PRIMARY KEY,
    Name VARCHAR(100),
    Category VARCHAR(20),
    Brand VARCHAR(50),
    Model VARCHAR(50),
    Year INT,
    Price DECIMAL,
    Stock INT,
    Condition VARCHAR(20)
);

CREATE TABLE Clients (
    ID INT IDENTITY PRIMARY KEY,
    Name VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    ID INT IDENTITY PRIMARY KEY,
    ClientID INT,
    OrderDate DATE,
    TotalAmount DECIMAL,
    FOREIGN KEY (ClientID) REFERENCES Clients(ID)
); 

CREATE TABLE OrderDetails (
    ID INT IDENTITY PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Price DECIMAL,
    FOREIGN KEY (OrderID) REFERENCES Orders(ID),
    FOREIGN KEY (ProductID) REFERENCES Products(ID)
);

INSERT INTO Products (Name, Category, Brand, Model, Year, Price, Stock, Condition) VALUES
('Карбуратор', 'auto', 'Lada', '2101', 1980, 120, 5, 'used'),
('Спирачки', 'auto', 'Moskvich', '2140', 1985, 45, 10, 'new'),
('Фар', 'moto', 'Jawa', '350', 1978, 80, 3, 'used'),
('Съединител', 'tractor', 'MTZ', '82', 1990, 200, 2, 'new'),
('Акумулатор', 'auto', 'Trabant', '601', 1988, 95, 0, 'new');

INSERT INTO Clients (Name, Phone, Email, City) VALUES
('Иван Петров', '0888123456', 'ivan@mail.com', 'София'),
('Георги Иванов', '0899123456', 'georgi@mail.com', 'Пловдив'),
('Мария Стоянова', '0877123456', 'maria@mail.com', 'Варна');

INSERT INTO Orders (ClientID, OrderDate, TotalAmount) VALUES
(1, '2026-04-01', 165),
(2, '2026-04-05', 80);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) VALUES
(1, 1, 1, 120),
(1, 2, 1, 45),
(2, 3, 1, 80);

