# DataBase Design
# Create Database


CREATE DATABASE TechKart;
USE TechKart;

# Products Table (Master Table)
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50)
);

INSERT INTO Products VALUES
(1, 'Chair'),
(2, 'Phone'),
(3, 'Laptop'),
(4, 'Flash Drive'),
(5, 'Table');

# Prices Table
CREATE TABLE Prices (
    PriceID INT PRIMARY KEY,
    ProductID INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Prices VALUES
(101, 1, 80.00),
(102, 2, 120.00),
(104, 4, 99.00);

# Brands Table
CREATE TABLE Brands (
    BrandID INT PRIMARY KEY,
    ProductID INT,
    BrandName VARCHAR(50),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Brands VALUES
(201, 1, 'IKEA'),
(203, 3, 'Dell'),
(204, 4, 'Kingston');


-- Show product name and price only for products that have a price.
select * from products;
select * from prices;


select * from products as pd
join prices as pr
on pd.productid = pr.productid;

select pd.productid, pd.productname, pr.price
from products as pd
join prices as pr
on pd.productid = pr.productid;

-- Show product name and brand name only for products that have a brand.
select * from products;
select * from brands;

select pd.productid, b.brands
from products as pd
join brands as b
on pd.productid = b.productid;  # error came please check once and run 

-- Show product name, price, and brand for products that have both price and brand.
select * from brands;
select * from prices;

select * from products as pd
join prices as pr
on pd.productid = pr.productid
join brands as b
on pd.productid = b.productid;

# productid, productname, price, brandname
select pd.productid, pd.productname, pr.price, b.brandname 
from products as pd
join prices as pr
on pd.productid = pr.productid
join brands as b
on pd.productid = b.productid;

# Left Join 


-- Show all products with their prices (show NULL if price is not available).
select * from products as pd
left join prices as pr
on pd.productid = pr.productid;

-- Show all products with their brands (show NULL if brand is missing).
select * from products as pd
left join brands as b
on pd.productid = b.productid;

-- Show product name, price, and brand for all products.
select pd.productid, pd.productname, pr.price, b.brandname
from products as pd
left join prices as pr
on pd.productid = pr.productid
left join brands as b
on pd.productid = b.productid;

# Right Join 
-- Show all price records along with product names.

select * from products as pd
right join prices as pr
on pd.productid = pr.productid;

-- Show all brand records along with product names.

select * from products as pd
right join brands as b
on pd.productid = b.productid;

-- Show product name, price, and brand for all products.

select pd.productname, pr.price, b.brandname 
from products as pd
right join prices as pr
on pd.productid = pr.productid
right join brands as b
on pd.productid = b.productid;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Set Operators

-- Get all ProductIDs from the Prices table
select productid from products
union
select productid from prices;

-- Get all ProductIDs from the Brands table
select productid from products
union 
select productid from brands;

select productid from products
union all
select productid from brands;

-- Get all ProductIDs that exist in Prices or Brands (no duplicates)

-- Get all ProductIDs from Prices and Brands (including duplicates)

select productid from products
union all
select productid from brands;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------


-- SQL PRACTICE – WHERE, GROUP BY, JOIN, ORDER BY

-- Show product name and price only for products whose price is greater than 90


-- Write an SQL query to display the product name and the total price of each product.
-- Requirements:
-- 1. Use the Products and Prices tables
-- 2. Join both tables using ProductID
-- 3. Calculate the total price of each product using SUM()
-- 4. Group the result by ProductName




-- Write an SQL query to display the product name and the total price of each product for only Chair and Phone.
-- Conditions:
-- 1. Use the Products and Prices tables
-- 2. Join both tables using ProductID
-- 3. Consider only Chair and Phone products
-- 4. Calculate the sum of price for each product
-- 5. Group the result by ProductName



-- Write an SQL query to display the product name and the total price of each product for only Chair and Phone, sorted by total price in descending order.
-- Requirements:
-- 1. Use the Products and Prices tables
-- 2. Join both tables using ProductID
-- 3. Filter the data to include only Chair and Phone
-- 4. Calculate the total price using SUM()
-- 5. Group the result by ProductName
-- 6. Sort the final result by Total_Price in descending order
