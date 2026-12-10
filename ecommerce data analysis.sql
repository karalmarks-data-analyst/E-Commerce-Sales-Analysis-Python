create database ecommerce_db;
use ecommerce_db;
show databases;


CREATE TABLE sales (
    Order_ID INT,
    Customer_ID INT,
    Product VARCHAR(100),
    Category VARCHAR(100),
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Discount DECIMAL(10,2),
    Region VARCHAR(50),
    Payment_Mode VARCHAR(50),
    Order_Date DATE
);
show tables;

select * from sales;
SELECT COUNT(DISTINCT Order_ID)
FROM sales;
SELECT COUNT(*) FROM cleaned_sales_data;
SELECT COUNT(*) FROM sales;
SELECT * FROM cleaned_sales_data
LIMIT 10;

SELECT
    SUM((Quantity * Unit_Price) - Discount)
    AS Total_Revenue
FROM cleaned_sales_data;

SELECT
    Product,
    SUM(Quantity) AS Total_Quantity
FROM cleaned_sales_data
GROUP BY Product
ORDER BY Total_Quantity DESC;

SELECT
    Region,
    SUM((Quantity * Unit_Price) - Discount)
    AS Total_Revenue
FROM cleaned_sales_data
GROUP BY Region
ORDER BY Total_Revenue DESC;

SELECT
    SUM((Quantity * Unit_Price) - Discount)
    AS Total_Revenue
FROM cleaned_sales_data;


USE ecommerce_db;

SELECT
    Product,
    SUM(Quantity) AS Total_Quantity,
    SUM((Quantity * Unit_Price) - Discount)
        AS Total_Revenue
FROM cleaned_sales_data
GROUP BY Product
ORDER BY Total_Revenue DESC;


SELECT
    Region,
    SUM((Quantity * Unit_Price) - Discount)
        AS Total_Revenue
FROM cleaned_sales_data
GROUP BY Region
ORDER BY Total_Revenue DESC;

SELECT *
FROM cleaned_sales_data
WHERE Region = 'South';

SELECT *
FROM cleaned_sales_data
WHERE Unit_Price > 10000;

SELECT
    Product,
    SUM((Quantity * Unit_Price) - Discount)
    AS Total_Revenue
FROM cleaned_sales_data
GROUP BY Product
HAVING Total_Revenue > 500000;

SELECT
    MONTHNAME(Order_Date) AS Month_Name,
    MONTH(Order_Date) AS Month_Number,
    SUM((Quantity * Unit_Price) - Discount)
    AS Total_Revenue
FROM cleaned_sales_data
GROUP BY Month_Number, Month_Name
ORDER BY Month_Number;


USE ecommerce_db;

CREATE TABLE customers (
    Customer_ID VARCHAR(20) PRIMARY KEY,
    Customer_Name VARCHAR(100),
    City VARCHAR(100),
    Age INT
);

INSERT INTO customers VALUES
('101', 'Arun', 'Chennai', 24),
('102', 'Kumar', 'Coimbatore', 28),
('103', 'Priya', 'Madurai', 23),
('104', 'Ravi', 'Salem', 30),
('105', 'Divya', 'Tiruppur', 25);

SELECT * FROM customers;

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    s.Product,
    s.Quantity
FROM customers c
INNER JOIN cleaned_sales_data s
ON c.Customer_ID = s.Customer_ID;

SELECT
    c.Customer_Name,
    c.City,
    s.Product
FROM customers c
LEFT JOIN cleaned_sales_data s
ON c.Customer_ID = s.Customer_ID;

SELECT
    c.Customer_Name,
    c.City,
    COUNT(s.Order_ID) AS Total_Orders
FROM customers c
INNER JOIN cleaned_sales_data s
ON c.Customer_ID = s.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name, c.City
ORDER BY Total_Orders DESC;

SELECT
    Order_ID,
    Product,
    Quantity,
    (Quantity * Unit_Price) - Discount AS Revenue,
    CASE
        WHEN (Quantity * Unit_Price) - Discount >= 50000
            THEN 'High Value'
        WHEN (Quantity * Unit_Price) - Discount >= 20000
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Order_Category
FROM cleaned_sales_data
LIMIT 20;