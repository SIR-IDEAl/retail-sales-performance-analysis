USE RetailSalesDB;
CREATE TABLE Sales (
    Sale_ID INT PRIMARY KEY,
    Customer VARCHAR(100),
    Product VARCHAR(100),
    Quantity INT,
    Unit_Price DECIMAL(12,2),
    Region VARCHAR(50),
    Sale_Date DATE
);
INSERT INTO Sales
(Sale_ID, Customer, Product, Quantity, Unit_Price, Region, Sale_Date)
VALUES
(1, 'David', 'Laptop', 2, 450000, 'South-South', '2026-01-05'),
(2, 'Michael', 'Phone', 3, 250000, 'South-West', '2026-01-07'),
(3, 'Sarah', 'Laptop', 1, 450000, 'South-East', '2026-01-09'),
(4, 'John', 'Printer', 2, 180000, 'North-Central', '2026-01-11'),
(5, 'Grace', 'Phone', 4, 250000, 'South-West', '2026-01-13'),
(6, 'David', 'Printer', 1, 180000, 'South-South', '2026-01-15'),
(7, 'Michael', 'Laptop', 1, 450000, 'South-West', '2026-01-17'),
(8, 'Sarah', 'Phone', 2, 250000, 'South-East', '2026-01-19'),
(9, 'John', 'Laptop', 2, 450000, 'North-Central', '2026-01-21'),
(10, 'Grace', 'Printer', 3, 180000, 'South-West', '2026-01-23');
SELECT *
FROM Sales;

SELECT Customer, Product, Quantity
FROM Sales;

SELECT *
FROM Sales
WHERE Product = 'Laptop';

SELECT *
FROM Sales
ORDER BY Unit_Price DESC;

SELECT
    Sale_ID,
    Customer,
    Product,
    Quantity,
    Unit_Price,
    Quantity * Unit_Price AS Total_Revenue
FROM Sales;

SELECT
    SUM(Quantity * Unit_Price) AS Total_Company_Revenue
FROM Sales;

SELECT
    Product,
    SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Product
ORDER BY Total_Revenue DESC;

SELECT
    Customer,
    SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Customer
ORDER BY Total_Revenue DESC;

SELECT
    Region,
    SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Region
ORDER BY Total_Revenue DESC;