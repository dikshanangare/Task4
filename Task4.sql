CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    region VARCHAR(50)
);

SELECT * FROM Sales;

INSERT INTO Sales (sale_id, product, category, quantity, price, region) VALUES
(1, 'Wheat', 'Grains', 100, 20.5, 'North'),
(2, 'Rice', 'Grains', 150, 25.0, 'South'),
(3, 'Mango', 'Fruits', 200, 15.0, 'North'),
(4, 'Apple', 'Fruits', 180, 18.5, 'East'),
(5, 'Potato', 'Vegetables', 250, 10.0, 'South'),
(6, 'Tomato', 'Vegetables', 300, 12.0, 'North'),
(7, 'Banana', 'Fruits', 220, 14.0, 'West'),
(8, 'Corn', 'Grains', 130, 22.0, 'East');


SELECT SUM(quantity) AS Sum_quantity FROM Sales;

SELECT Avg(price) AS Avg_price FROM Sales;

SELECT Count(*) AS Count_sales FROM Sales;

SELECT MAX(quantity) AS Max_quantity FROM Sales;

SELECT MIN(quantity) AS Min_qant FROM Sales;


SELECT category, SUM(quantity) AS total_quntity 
FROM Sales
GROUP BY category;

SELECT region, AVG(price) AS Avg_price
FROM Sales
GROUP BY region;

SELECT category, count(product) AS Count_product
FROM Sales
GROUP BY category;

SELECT region ,Avg(price) As avg_price
FROM Sales
GROUP BY region
HAVING Avg(price)<50;

SELECT category ,SUM(quantity) AS total_quantity
from Sales
GROUP BY category
HAVING Sum(quantity)>400;


SELECT ROUND(AVG(price), 2) AS avg_price FROM Sales;
