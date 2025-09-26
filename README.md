**Task 4: Aggregate Functions and Grouping**

Objective:Use aggregate functions and grouping to summarize data

Tools used: pgAdmin.

Deliverables:SQL queries using SUM, COUNT, AVG, GROUP BY

Steps:

1)**Create table for Sales. The query given below is used to create table as well as to display the table.**

<div style="margin-left: 20px;">

CREATE TABLE Sales (

    sale_id INT PRIMARY KEY,

    product VARCHAR(50),

    category VARCHAR(50),

    quantity INT,

    price DECIMAL(10,2),

    region VARCHAR(50)
);

SELECT * FROM Sales;


| sale_id | product | category   | quantity | price | region |
|---------|---------|------------|----------|-------|--------|
| 1       | Wheat   | Grains     | 100      | 20.50 | North  |
| 2       | Rice    | Grains     | 150      | 25.00 | South  |
| 3       | Mango   | Fruits     | 200      | 15.00 | North  |
| 4       | Apple   | Fruits     | 180      | 18.50 | East   |
| 5       | Potato  | Vegetables | 250      | 10.00 | South  |
| 6       | Tomato  | Vegetables | 300      | 12.00 | North  |
| 7       | Banana  | Fruits     | 220      | 14.00 | West   |
| 8       | Corn    | Grains     | 130      | 22.00 | East   |

</div>


2)**The query given below is used to calculate the total of the quantity column from the Sales table using the SUM() function**

<div style="margin-left: 20px;">

SELECT SUM(quantity) AS Sum_quantity FROM Sales;

| sum_quantity |
|--------------|
| 1530         |

</div>


3)**The query given below is used to calculate the avarage of the price column from the sales table using AVG() function.**

<div style="margin-left: 20px;">

SELECT Avg(price) AS Avg_price FROM Sales;

| avg_price            |
|----------------------|
| 17.1250000000000000  |

</div>


4)**The query given below is used to calculate the count of sales column from the sales table using COUNT() function.**

<div style="margin-left: 20px;">

SELECT Count(*) AS Count_sales FROM Sales;

| count_sales |
|-------------|
| 8           |

</div>


5)**The query given below is used to calculate the maximum quantity of column from the sales table using MAX() function.**

<div style="margin-left: 20px;">

SELECT MAX(quantity) AS Max_quantity FROM Sales;

| max_quantity |
|--------------|
| 300          |

</div>


6)**The query given below is used to calculate the minimum quantity of column from the sales table using MIN() function.**

<div style="margin-left: 20px;">

SELECT MIN(quantity) AS Min_qant FROM Sales;

| min_quantity |
|--------------|
| 100          |

</div>


7)**The query given below is used to calculate the total quantity for each category in the Sales table using GROUP BY:**

<div style="margin-left: 20px;">

SELECT category, SUM(quantity) AS total_quntity 

FROM Sales

GROUP BY category;

| category   | total_quantity |
|------------|----------------|
| Grains     | 380            |
| Fruits     | 600            |
| Vegetables | 550            |

</div>


8)**The query given below is used to calculate the average price of products for each region in the Sales table using GROUP BY.**

<div style="margin-left: 20px;">

SELECT region, AVG(price) AS Avg_price

FROM Sales

GROUP BY region;

| region | avg_price           |
|--------|--------------------|
| East   | 20.2500000000000000|
| South  | 17.5000000000000000|
| West   | 14.0000000000000000|
| North  | 15.8333333333333333|

</div>


9)**The query given below is used to calculate the count product for each category in the Sales table using GROUP BY:**

<div style="margin-left: 20px;">

SELECT category, count(product) AS Count_product

FROM Sales

GROUP BY category;

| category   | count_product |
|------------|---------------|
| Grains     | 3             |
| Fruits     | 3             |
| Vegetables | 2             |

</div>


10)**Filter region with avarage price Using HAVING.The query below is used to filter groups based on an aggregate condition in the Sales table.**

<div style="margin-left: 20px;">

SELECT region ,Avg(price) As avg_price

FROM Sales

GROUP BY region

HAVING Avg(price)<50;

| region | avg_price           |
|--------|--------------------|
| East   | 20.2500000000000000|
| South  | 17.5000000000000000|
| West   | 14.0000000000000000|
| North  | 15.8333333333333333|

</div>


11)**Filter Categories with Total Quantity Greater Than 400 Using HAVING.The query below is used to filter groups based on an aggregate condition in the Sales table.**

<div style="margin-left: 20px;">

SELECT category ,SUM(quantity) AS total_quantity

from Sales

GROUP BY category

HAVING Sum(quantity)>400;

| category   | total_quantity |
|------------|----------------|
| Fruits     | 600            |
| Vegetables | 550            |

</div>


12)**Outcome:**

<div style="margin-left: 20px;">

 The second task is completed and the Task4.sql file is developed and uploaded to GitHub. 

</div>
