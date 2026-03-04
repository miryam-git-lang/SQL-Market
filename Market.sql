CREATE DATABASE Market
USE Market
CREATE TABLE Products
(
	Id INT,
	[Name] NVARCHAR(20),
	Price INT
)
ALTER TABLE Products ADD Brand NVARCHAR(100)
INSERT INTO Products (Id,[Name],Price,Brand) VALUES
(1,'Milk',2.50,'Nestle'),
(2,'Bread',1.20,'Wonder'),
(3,'Cheese',5.80,'Kraft'),
(4,'Butter',7.40,'President'),
(5,'Yogurt',5.40,'Danone'),
(6,'Chocolate',4.90,'Milka'),
(7,'Juice',2.50,'Tropicana'),
(8,'Rice',6.50,'UncleBens'),
(9,'Pasta',9.30,'Barilla'),
(10,'Tea',1.50,'Lipton')

UPDATE Products SET [Name] = 'Salt' WHERE Id = 1
UPDATE Products SET Price = 4.90 WHERE Id = 1
UPDATE Products SET Brand = 'Morton' WHERE Id = 1

DELETE FROM Products WHERE Id = 5
DELETE FROM Products WHERE Id = 8
DELETE FROM Products WHERE Id = 2

SELECT AVG(Price) FROM Products
SELECT * FROM Products WHERE Price < (SELECT AVG(Price) FROM Products)
SELECT * FROM Products WHERE Price > 10
SELECT LEN(Brand) AS ProductInfo
FROM Products;
SELECT * FROM Products WHERE (SELECT LEN(Brand) AS BrandLength
FROM Products) > 5
CREATE TABLE Employee
(
	Id INT PRIMARY KEY IDENTITY,
	Fullname NVARCHAR(250) NOT NULL,
	Age INT CHECK(Age >= 0) NOT NULL,
	Email NVARCHAR(50) UNIQUE NOT NULL,
	Salary DECIMAL CHECK(Salary > 300 AND Salary < 2000) NOT NULL
)
INSERT INTO Employee (Fullname,Age,Email,Salary) VALUES
('Miriam Abdullayeva',16,'miryamea@code.edu.az',1500),
('Leyla Safarli',16,'leylaes@code.edu.az',1000),
('Emin Abdullayev',44,'eminca@code.edu.az',1800)
DELETE FROM Employee WHERE Id = 4
SELECT * FROM Employee WHERE Fullname = 'Leyla Safarli'