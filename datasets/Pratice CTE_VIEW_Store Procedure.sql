-- 1. Create Database
CREATE DATABASE IF NOT EXISTS sales_db;
USE sales_db;

-- 2. Drop table (safe rerun)
-- DROP TABLE IF EXISTS sales;

-- 3. Create Table (compatible version)
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(30),
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    total_sales DECIMAL(12,2),
    sale_date DATE
);

-- 4. Insert Data
INSERT INTO sales (sale_id, product_name, category, quantity, unit_price, total_sales, sale_date)
VALUES
(1, 'Laptop', 'Electronics', 2, 55000.00, 2*55000.00, '2025-01-05'),
(2, 'Mobile', 'Electronics', 5, 20000.00, 5*20000.00, '2025-01-06'),
(3, 'Chair', 'Furniture', 10, 2500.00, 10*2500.00, '2025-01-07'),
(4, 'Table', 'Furniture', 4, 7000.00, 4*7000.00, '2025-01-08'),
(5, 'Headphones', 'Accessories', 8, 1500.00, 8*1500.00, '2025-01-09'),
(6, 'Monitor', 'Electronics', 3, 12000.00, 3*12000.00, '2025-01-10'),
(7, 'Keyboard', 'Accessories', 6, 800.00, 6*800.00, '2025-01-11'),
(8, 'Mouse', 'Accessories', 10, 500.00, 10*500.00, '2025-01-12'),
(9, 'Sofa', 'Furniture', 2, 15000.00, 2*15000.00, '2025-01-13'),
(10, 'Tablet', 'Electronics', 4, 15000.00, 4*15000.00, '2025-01-14'),
(11, 'Speaker', 'Electronics', 5, 3500.00, 5*3500.00, '2025-01-15'),
(12, 'Bookshelf', 'Furniture', 3, 6000.00, 3*6000.00, '2025-01-16'),
(13, 'Smartwatch', 'Electronics', 7, 5000.00, 7*5000.00, '2025-01-17'),
(14, 'Pen Drive', 'Accessories', 20, 300.00, 20*300.00, '2025-01-18'),
(15, 'Office Chair', 'Furniture', 5, 4000.00, 5*4000.00, '2025-01-19');


select * from sales;

# CTE

-- 1. Get the product name and total sales for all products
select product_name, total_sales from sales;

-- Define a cte --> sales_data
with sales_data as 
(
select product_name, total_sales
from sales
-- logic
)
select * from sales_data
order by total_sales desc
limit 5;


-- 2. List all products where total_sales is greater than 50,000
select product_name as products, total_Sales from sales
where total_sales > 50000;



# first way
with sales_500 as (
select * from sales
where total_sales > 50000
)
select product_name, total_sales
 from sales_500;

# second way
with second_method as(
select * from sales
)
select * from second_method
where total_sales > 50000;


-- 3. Find the total quantity of products per category
select * from sales;
select sum(quantity) from sales;


-- 4. List the top 3 products by total_sales
with top_products as (
select product_name, SUM(total_sales) as total_sales
from sales
group by product_name
)
select * from top_products
order by total_sales desc
limit 3;

-- 5. Show total sales per category where quantity > 5, ordered descending


-- 6. Find the top 2 categories by total_sales






-- VIEWS

-- 1. Get the product name and total sales for all products
select * from sales;

# view

create view all_data as (
select * from sales
);

# call the view
select * from all_data;


-- 2. List all products where total_sales is greater than 50,000

-- 3. Find the total quantity of products per category
create view category_total_sales as (
select category, sum(total_sales) as Total_sales
from sales
group by category
);

-- view Define

-- call
select * from category_total_Sales
where category in ("Electronics", "Accessories")
order by total_sales desc;


-- 5. List the top 3 products by total_sales
create view product


-- 4. Show total sales per category where quantity > 5, ordered descending

-- 5. Find the top 2 categories by total_sales

-- Store Procedure 

-- 1. Get the product name and total sales for all products


-- 2. List all products where total_sales is greater than 50,000

-- 3. Find the total quantity of products per category

-- 4. List the top 3 products by total_sales

-- 5. Show total sales per category where quantity > 5, ordered descending