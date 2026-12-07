# E-COMMERCE SALES DATABASE 
# Clause Task

# TASK 1: Database & Table Design (DDL + DML)

-- Step 1: Create Database
CREATE DATABASE ecommerce_sales_db;
USE ecommerce_sales_db;

-- Step 2: Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- Step 3: Create Sales Orders Table 
CREATE TABLE sales_orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    order_amount DECIMAL(10,2) NOT NULL CHECK (order_amount > 0),
    payment_mode VARCHAR(20) NOT NULL,
    order_status VARCHAR(20) DEFAULT 'Pending',
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Step 4: Insert Sample Data – Customers
INSERT INTO customers (customer_id, customer_name, email, phone, city) VALUES
(1, 'Ravi Kumar', 'ravi@gmail.com', '9000000001', 'Bangalore'),
(2, 'Anita Sharma', 'anita@gmail.com', '9000000002', 'Delhi'),
(3, 'Mohit Verma', 'mohit@gmail.com', '9000000003', 'Mumbai'),
(4, 'Priya Singh', 'priya@gmail.com', '9000000004', 'Pune'),
(5, 'Arjun Patel', 'arjun@gmail.com', '9000000005', 'Ahmedabad'),
(6, 'Neha Joshi', 'neha@gmail.com', '9000000006', 'Bangalore'),
(7, 'Amit Das', 'amit@gmail.com', '9000000007', 'Kolkata'),
(8, 'Sneha Roy', 'sneha@gmail.com', '9000000008', 'Delhi'),
(9, 'Rahul Mehta', 'rahul@gmail.com', '9000000009', 'Mumbai'),
(10, 'Kavya Nair', 'kavya@gmail.com', '9000000010', 'Bangalore'),
(11, 'Suresh Iyer', 'suresh@gmail.com', '9000000011', 'Chennai'),
(12, 'Pankaj Gupta', 'pankaj@gmail.com', '9000000012', 'Delhi'),
(13, 'Divya Rao', 'divya@gmail.com', '9000000013', 'Hyderabad'),
(14, 'Manoj Singh', 'manoj@gmail.com', '9000000014', 'Jaipur'),
(15, 'Ritika Malhotra', 'ritika@gmail.com', '9000000015', 'Pune');

-- Step 5: Insert Sample Data – Sales Orders
INSERT INTO sales_orders (order_id, order_date, order_amount, payment_mode, order_status, customer_id) VALUES
(101, '2025-01-01', 2500.00, 'UPI', 'Delivered', 1),
(102, '2025-01-02', 1800.00, 'Credit Card', 'Delivered', 2),
(103, '2025-01-03', 4200.00, 'Debit Card', 'Shipped', 1),
(104, '2025-01-04', 999.00, 'Cash on Delivery', 'Pending', 3),
(105, '2025-01-05', 3500.00, 'UPI', 'Delivered', 5),
(106, '2025-01-06', 4999.00, 'Credit Card', 'Delivered', 1),
(107, '2025-01-07', 799.00, 'UPI', 'Delivered', 2),
(108, '2025-01-08', 1299.00, 'Debit Card', 'Shipped', 3),
(109, '2025-01-09', 5999.00, 'UPI', 'Delivered', 4),
(110, '2025-01-10', 1999.00, 'Cash on Delivery', 'Pending', 5),
(111, '2025-01-11', 7499.00, 'UPI', 'Delivered', 6),
(112, '2025-01-12', 2999.00, 'Credit Card', 'Shipped', 7),
(113, '2025-01-13', 1599.00, 'Debit Card', 'Delivered', 1),
(114, '2025-01-14', 3499.00, 'UPI', 'Delivered', 2),
(115, '2025-01-15', 9999.00, 'Credit Card', 'Delivered', 8),
(116, '2025-01-16', 899.00, 'Cash on Delivery', 'Pending', 4),
(117, '2025-01-17', 2599.00, 'UPI', 'Delivered', 6),
(118, '2025-01-18', 4599.00, 'Debit Card', 'Shipped', 7),
(119, '2025-01-19', 1899.00, 'UPI', 'Delivered', 3),
(120, '2025-01-20', 6999.00, 'Credit Card', 'Delivered', 8),
(121, '2025-01-21', 1499.00, 'UPI', 'Delivered', 9),
(122, '2025-01-22', 3299.00, 'Credit Card', 'Delivered', 10),
(123, '2025-01-23', 799.00, 'Cash on Delivery', 'Pending', 11),
(124, '2025-01-24', 5499.00, 'Debit Card', 'Delivered', 12),
(125, '2025-01-25', 2199.00, 'UPI', 'Delivered', 13),
(126, '2025-01-26', 9999.00, 'Credit Card', 'Delivered', 14),
(127, '2025-01-27', 4599.00, 'Debit Card', 'Shipped', 15),
(128, '2025-01-28', 1899.00, 'UPI', 'Delivered', 9),
(129, '2025-01-29', 2799.00, 'Credit Card', 'Delivered', 10),
(130, '2025-01-30', 899.00, 'Cash on Delivery', 'Pending', 11),
(131, '2025-02-01', 3499.00, 'UPI', 'Delivered', 12),
(132, '2025-02-02', 5999.00, 'Credit Card', 'Delivered', 13),
(133, '2025-02-03', 2499.00, 'Debit Card', 'Shipped', 14),
(134, '2025-02-04', 1299.00, 'UPI', 'Delivered', 15),
(135, '2025-02-05', 4599.00, 'Credit Card', 'Delivered', 9),
(136, '2025-02-06', 7999.00, 'UPI', 'Delivered', 10),
(137, '2025-02-07', 1599.00, 'Cash on Delivery', 'Pending', 11),
(138, '2025-02-08', 3299.00, 'Debit Card', 'Delivered', 12),
(139, '2025-02-09', 2199.00, 'UPI', 'Delivered', 13),
(140, '2025-02-10', 6799.00, 'Credit Card', 'Delivered', 14),
(141, '2025-02-11', 1999.00, 'UPI', 'Delivered', 15),
(142, '2025-02-12', 4899.00, 'Credit Card', 'Delivered', 9),
(143, '2025-02-13', 2599.00, 'Debit Card', 'Shipped', 10),
(144, '2025-02-14', 999.00, 'Cash on Delivery', 'Pending', 11),
(145, '2025-02-15', 7499.00, 'UPI', 'Delivered', 12),
(146, '2025-02-16', 3299.00, 'Credit Card', 'Delivered', 13),
(147, '2025-02-17', 1799.00, 'Debit Card', 'Delivered', 14),
(148, '2025-02-18', 2199.00, 'UPI', 'Delivered', 15),
(149, '2025-02-19', 5699.00, 'Credit Card', 'Delivered', 9),
(150, '2025-02-20', 899.00, 'Cash on Delivery', 'Pending', 10);



# TASK 2: Dataset Understanding & Concepts

# Q1. Primary Key Understanding
# a) What is a Primary Key?
-- A Primary Key is a column (or a set of columns) in a relational database table that uniquely identifies each row. 
-- It guarantees two fundamental rules:   
-- Uniqueness: No two rows can have the same primary key value.
-- Entity Integrity: A primary key column can never contain NULL values.

# Identify Primary Keys from the Dataset
-- Table Name: customers
   -- Column Name: customer_id
-- Table Name: sales_orders
   -- Column Name: order_id
   
# c) Why is Primary Key Important in This Dataset?
-- Uniquely Identifying Records: Real-world customers might share identical names (e.g., multiple people named "Priya Singh" or "Rahul Mehta"). By assigning a unique customer_id, the system distinguishes between individual customer entities without confusion.
-- Avoiding Duplicate Data: It prevents duplicate transactions. If order 101 is processed, MySQL rejects any duplicate attempt to insert another record with order_id = 101, preventing double-billing or duplicate shipping records.
-- Managing Customers and Orders in Real E-Commerce Systems: Primary keys act as reference anchors. When an order is placed, updated, or returned, the company relies on order_id to track fulfillment status and billing.


# Q2. Foreign Key Understanding

# a) What is a Foreign Key?
-- A Foreign Key is a column in a child table that references the primary key of a parent table. It enforces referential integrity by ensuring a child record cannot reference a non-existent parent entity.

# b) Identify Foreign Key from the Dataset
-- Child Table   Foreign Key Column   References Table   References Column   
-- sales_orders    customer_id         customers          customer_id



# Q3. Constraints Used in the Dataset
 
# a) Constraints in customers Table
-- Column Name            Constraint Used                              Why it is Needed   
-- customer_id            PRIMARY KEY (Implicitly UNIQUE + NOT NULL)   Uniquely identifies each customer and prevents duplicate customer profiles.   
-- customer_name          NOT NULL                                     Ensures every customer profile has a valid name recorded.   
-- email                  UNIQUE, NOT NULL                             Prevents multiple accounts under the same email address and guarantees contact information exists.   
-- phone                  UNIQUE, NOT NULL                             Ensures two customers do not share the same mobile contact number and prevents missing phone records for delivery.   
-- city                   NOT NULL                                     Ensures a delivery city is always recorded for regional logistics and order dispatch. 

# b) Constraints in sales_orders Table
 -- Column Name           Constraint Used                              Why it is Needed   
 -- order_id              PRIMARY KEY (Implicitly UNIQUE + NOT NULL)   Uniquely identifies each sales order transaction and prevents duplicate invoice numbers.   
 -- order_date            NOT NULL                                     Ensures every sales transaction has a valid timestamp for accounting and tracking.   
 -- order_amount          NOT NULL, CHECK (order_amount > 0)           Enforces positive revenue numbers and prevents zero or negative amounts caused by calculation errors.   
 -- payment_mode          NOT NULL                                     Guarantees that the transaction records how payment was processed (UPI, Card, COD).   
 -- order_status          DEFAULT 'Pending'                            Automatically marks new orders as 'Pending' if no initial status is explicitly provided.   
 -- customer_id           NOT NULL, FOREIGN KEY                        Guarantees an order is linked to a registered customer and prevents orphaned transactions.
 
 
 # TASK 3: WHERE Clause (Filtering Data)
 
 # PART A: WHERE with Comparison Operators
 
 -- 1. Show all orders where order_amount > 5000
SELECT * FROM sales_orders 
WHERE order_amount > 5000;

-- 2. Display orders where order_amount < 2000
SELECT * FROM sales_orders 
WHERE order_amount < 2000;

-- 3. Find orders where order_status = 'Delivered'
SELECT * FROM sales_orders 
WHERE order_status = 'Delivered';

-- 4. Get customers where city = 'Bangalore'
SELECT * FROM customers 
WHERE city = 'Bangalore';

-- 5. Show customer whose customer_id = 10
SELECT * FROM customers 
WHERE customer_id = 10;

-- 6. Find orders where order_amount >= 3000
SELECT * FROM sales_orders 
WHERE order_amount >= 3000;

-- 7. Display orders where order_amount <= 4000
SELECT * FROM sales_orders 
WHERE order_amount <= 4000;



# PART B: WHERE with Logical Operators

-- 1. Find orders where order_amount > 3000 AND order_status = 'Delivered'
SELECT * FROM sales_orders 
WHERE order_amount > 3000 AND order_status = 'Delivered';

-- 2. Display customers from Delhi OR Mumbai
SELECT * FROM customers 
WHERE city = 'Delhi' OR city = 'Mumbai';

-- 3. Show orders where payment_mode = 'UPI' AND order_amount > 2000
SELECT * FROM sales_orders 
WHERE payment_mode = 'UPI' AND order_amount > 2000;

-- 4. Find orders that are NOT Delivered
SELECT * FROM sales_orders 
WHERE order_status != 'Delivered';
-- Alternative standard syntax:
-- SELECT * FROM sales_orders WHERE NOT order_status = 'Delivered';

-- 5. Display customers who are NOT from Bangalore
SELECT * FROM customers 
WHERE city != 'Bangalore';
-- Alternative standard syntax:
-- SELECT * FROM customers WHERE NOT city = 'Bangalore';

-- 6. Find orders where order_status = 'Shipped' OR order_status = 'Delivered'
SELECT * FROM sales_orders 
WHERE order_status = 'Shipped' OR order_status = 'Delivered';



# PART C: WHERE with Range Operator (BETWEEN)

-- 1. Find orders where order_amount BETWEEN 2000 AND 5000
SELECT * FROM sales_orders 
WHERE order_amount BETWEEN 2000.00 AND 5000.00;

-- 2. Get customers with customer_id BETWEEN 5 AND 15
SELECT * FROM customers 
WHERE customer_id BETWEEN 5 AND 15;

-- 3. Show orders with amount between 1000 and 3000
SELECT * FROM sales_orders 
WHERE order_amount BETWEEN 1000.00 AND 3000.00;



# PART D: WHERE with Membership Operator (IN / NOT IN)

-- 1. Find orders with payment_mode IN ('UPI', 'Credit Card')
SELECT * FROM sales_orders 
WHERE payment_mode IN ('UPI', 'Credit Card');

-- 2. Show customers from cities IN ('Bangalore', 'Hyderabad', 'Chennai')
SELECT * FROM customers 
WHERE city IN ('Bangalore', 'Hyderabad', 'Chennai');

-- 3. Get orders with status IN ('Delivered', 'Shipped')
SELECT * FROM sales_orders 
WHERE order_status IN ('Delivered', 'Shipped');




# TASK 4: GROUP BY and HAVING Clause (Aggregation Level)

# PART A: GROUP BY (Basic Aggregations)

-- 1. Find total sales amount per customer
SELECT customer_id, SUM(order_amount) AS total_sales_amount 
FROM sales_orders 
GROUP BY customer_id;

-- 2. Count total orders per customer
SELECT customer_id, COUNT(order_id) AS total_orders 
FROM sales_orders 
GROUP BY customer_id;

-- 3. Find total sales per payment mode
SELECT payment_mode, SUM(order_amount) AS total_sales 
FROM sales_orders 
GROUP BY payment_mode;

-- 4. Find total sales per order_status
SELECT order_status, SUM(order_amount) AS total_sales 
FROM sales_orders 
GROUP BY order_status;

-- 5. Find number of orders per city
SELECT c.city, COUNT(s.order_id) AS total_orders 
FROM customers c 
JOIN sales_orders s ON c.customer_id = s.customer_id 
GROUP BY c.city;

-- 6. Find average order value per customer
SELECT customer_id, ROUND(AVG(order_amount), 2) AS avg_order_value 
FROM sales_orders 
GROUP BY customer_id;

-- 7. Find minimum and maximum order amount per payment mode
SELECT payment_mode, 
       MIN(order_amount) AS min_order_amount, 
       MAX(order_amount) AS max_order_amount 
FROM sales_orders 
GROUP BY payment_mode;




# PART B: HAVING Clause (Filtering Aggregated Data)

-- 1. Show customers whose total sales > 10000
SELECT customer_id, SUM(order_amount) AS total_sales 
FROM sales_orders 
GROUP BY customer_id 
HAVING SUM(order_amount) > 10000.00;

-- 2. Find payment modes where total sales > 20000
SELECT payment_mode, SUM(order_amount) AS total_sales 
FROM sales_orders 
GROUP BY payment_mode 
HAVING SUM(order_amount) > 20000.00;

-- 3. Display customers with more than 3 orders
SELECT customer_id, COUNT(order_id) AS order_count 
FROM sales_orders 
GROUP BY customer_id 
HAVING COUNT(order_id) > 3;

-- 4. Find cities with more than 5 orders
SELECT c.city, COUNT(s.order_id) AS order_count 
FROM customers c 
JOIN sales_orders s ON c.customer_id = s.customer_id 
GROUP BY c.city 
HAVING COUNT(s.order_id) > 5;

-- 5. Show order_status having total sales > 15000
SELECT order_status, SUM(order_amount) AS total_sales 
FROM sales_orders 
GROUP BY order_status 
HAVING SUM(order_amount) > 15000.00;




# TASK 5: ORDER BY and LIMIT Clause (Result Control)

# PART A: ORDER BY Clause

-- 1. Display all orders sorted by order_amount (ascending)
SELECT * FROM sales_orders 
ORDER BY order_amount ASC;

-- 2. Display all orders sorted by order_amount (descending)
SELECT * FROM sales_orders 
ORDER BY order_amount DESC;

-- 3. Show customers sorted by customer_name
SELECT * FROM customers 
ORDER BY customer_name ASC;

-- 4. Sort orders by order_date (latest first)
SELECT * FROM sales_orders 
ORDER BY order_date DESC;

-- 5. Sort orders by order_status and then order_amount
SELECT * FROM sales_orders 
ORDER BY order_status ASC, order_amount DESC;


# PART B: LIMIT Clause

-- 1. Show top 5 highest value orders
SELECT * FROM sales_orders 
ORDER BY order_amount DESC 
LIMIT 5;

-- 2. Show top 3 customers with highest order_amount
-- Note: Evaluates customer-level highest total spending
SELECT customer_id, SUM(order_amount) AS total_order_amount 
FROM sales_orders 
GROUP BY customer_id 
ORDER BY total_order_amount DESC 
LIMIT 3;

-- 3. Display first 10 orders from sales_orders
SELECT * FROM sales_orders 
ORDER BY order_id ASC 
LIMIT 10;

-- 4. Show bottom 5 lowest value orders
SELECT * FROM sales_orders 
ORDER BY order_amount ASC 
LIMIT 5;

-- 5. Show latest 5 orders
SELECT * FROM sales_orders 
ORDER BY order_date DESC, order_id DESC 
LIMIT 5;