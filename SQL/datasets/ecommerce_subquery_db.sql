

# 1. Create Database


CREATE DATABASE ecommerce_subquery_db;

USE ecommerce_subquery_db;

# 2. Create Tables

## Table 1: customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    customer_type VARCHAR(30)
);

## Table 2: orders


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    order_amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


# 3. Insert Customers

INSERT INTO customers
(customer_id, customer_name, city, customer_type)
VALUES
(1, 'Rahul Sharma', 'Mumbai', 'Premium'),
(2, 'Priya Singh', 'Delhi', 'Regular'),
(3, 'Amit Kumar', 'Bangalore', 'Premium'),
(4, 'Sneha Patel', 'Mumbai', 'Regular'),
(5, 'Kiran Rao', 'Hyderabad', 'Premium'),
(6, 'Neha Verma', 'Delhi', 'Regular'),
(7, 'Arjun Mehta', 'Pune', 'Premium'),
(8, 'Pooja Shah', 'Mumbai', 'Regular'),
(9, 'Vikas Reddy', 'Hyderabad', 'Regular'),
(10, 'Anjali Gupta', 'Bangalore', 'Premium'),
(11, 'Rohit Jain', 'Pune', 'Regular'),
(12, 'Meena Iyer', 'Chennai', 'Premium');


# 4. Insert Orders
INSERT INTO orders
(order_id, customer_id, product_name, category, quantity, order_amount, order_date)
VALUES
(1001, 1, 'Laptop', 'Electronics', 1, 65000, '2026-01-10'),
(1002, 2, 'Smartphone', 'Electronics', 2, 60000, '2026-01-12'),
(1003, 3, 'Headphones', 'Electronics', 3, 15000, '2026-01-15'),
(1004, 4, 'Office Chair', 'Furniture', 1, 12000, '2026-01-18'),
(1005, 5, 'Desk', 'Furniture', 2, 36000, '2026-01-20'),
(1006, 6, 'Monitor', 'Electronics', 1, 22000, '2026-01-22'),
(1007, 7, 'Laptop', 'Electronics', 1, 65000, '2026-02-01'),
(1008, 8, 'Backpack', 'Accessories', 3, 9000, '2026-02-05'),
(1009, 9, 'Smartphone', 'Electronics', 1, 30000, '2026-02-08'),
(1010, 10, 'Headphones', 'Electronics', 2, 10000, '2026-02-10'),
(1011, 1, 'Monitor', 'Electronics', 2, 44000, '2026-02-12'),
(1012, 3, 'Mouse', 'Electronics', 4, 6000, '2026-02-15'),
(1013, 5, 'Laptop', 'Electronics', 2, 130000, '2026-02-18'),
(1014, 7, 'Desk', 'Furniture', 1, 18000, '2026-02-20'),
(1015, 10, 'Office Chair', 'Furniture', 2, 24000, '2026-02-22'),
(1016, 2, 'Monitor', 'Electronics', 2, 44000, '2026-03-01'),
(1017, 4, 'Smartphone', 'Electronics', 1, 30000, '2026-03-05'),
(1018, 5, 'Headphones', 'Electronics', 2, 10000, '2026-03-08'),
(1019, 9, 'Laptop', 'Electronics', 1, 65000, '2026-03-12'),
(1020, 11, 'Backpack', 'Accessories', 2, 6000, '2026-03-15'),
(1021, 12, 'Laptop', 'Electronics', 1, 65000, '2026-03-18'),
(1022, 12, 'Monitor', 'Electronics', 2, 44000, '2026-03-20'),
(1023, 6, 'Office Chair', 'Furniture', 1, 12000, '2026-03-22'),
(1024, 8, 'Desk', 'Furniture', 1, 18000, '2026-03-25');

# 5. Scalar Subquery Questions

# Q1 Find orders whose `order_amount` is greater than the **average order amount**.

# Q2 Find orders whose `order_amount` is equal to the **maximum order amount**.

# Q3 Find orders whose `order_amount` is less than the **average order amount**.

# Q4 Find customers whose `customer_id` is equal to the customer who placed the **highest-value order**.

# Q5 Find orders whose quantity is greater than the **average quantity ordered**.



# 6. Multiple / Column Subquery Questions


# Q1 Find customers who have placed at least one order.

# Q2 Find customers who have **never placed an order**.

# Q3 Find customers who have placed orders for **Electronics** products.

# Q4 Find customers who have placed orders for **Furniture** products.

# Q5 Find customers who have placed orders with an amount greater than ₹50,000.


### Using `ANY`

# Q6 Find orders whose amount is greater than **ANY** order amount from the Furniture category.

### Using `ALL`

# Q7 Find orders whose amount is greater than **ALL** order amounts from the Furniture category.


# 7. Correlated Subquery Questions


# Q1 Find customers whose order amount is greater than the **average order amount of that customer**.

# Q2 Find customers whose order amount is equal to the **highest order amount placed by that customer**.

### Q3 Find customers who have placed **more than one order**.

