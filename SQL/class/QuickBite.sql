-- 3. Create Database
CREATE DATABASE QuickBite;
USE QuickBite;

-- 4. Create Tables
-- Table 1: customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    city VARCHAR(50),
    registration_date DATE
);



-- Table 2: restaurants
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    cuisine VARCHAR(50),
    rating DECIMAL(2,1)
);


-- Table 3: orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2),
    payment_mode VARCHAR(30),
    order_status VARCHAR(30),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(restaurant_id)
);


-- 5. Insert Data
-- Customers
INSERT INTO customers
(customer_id, customer_name, gender, city, registration_date)
VALUES
(101, 'Rahul Sharma', 'Male', 'Hyderabad', '2025-01-15'),
(102, 'Priya Reddy', 'Female', 'Hyderabad', '2025-02-10'),
(103, 'Arjun Mehta', 'Male', 'Bangalore', '2025-03-05'),
(104, 'Sneha Kapoor', 'Female', 'Mumbai', '2025-03-18'),
(105, 'Kiran Rao', 'Male', 'Hyderabad', '2025-04-12'),
(106, 'Anjali Singh', 'Female', 'Pune', '2025-05-20'),
(107, 'Rohit Verma', 'Male', 'Bangalore', '2025-06-08'),
(108, 'Neha Patel', 'Female', 'Mumbai', '2025-07-14'),
(109, 'Vikram Reddy', 'Male', 'Hyderabad', '2025-08-01'),
(110, 'Pooja Nair', 'Female', 'Chennai', '2025-08-22'),
(111, 'Amit Kumar', 'Male', 'Pune', '2025-09-10'),
(112, 'Divya Rao', 'Female', 'Bangalore', '2025-10-03');

-- Restaurants
INSERT INTO restaurants
(restaurant_id, restaurant_name, city, cuisine, rating)
VALUES
(201, 'Paradise Biryani', 'Hyderabad', 'Biryani', 4.5),
(202, 'Cafe Coffee House', 'Hyderabad', 'Cafe', 4.1),
(203, 'Spice Garden', 'Bangalore', 'Indian', 4.3),
(204, 'Pizza Corner', 'Mumbai', 'Italian', 4.0),
(205, 'Burger Point', 'Hyderabad', 'Fast Food', 3.9),
(206, 'South Indian Meals', 'Chennai', 'South Indian', 4.4),
(207, 'Royal Tandoor', 'Pune', 'North Indian', 4.2),
(208, 'The Pasta House', 'Bangalore', 'Italian', 4.5),
(209, 'Mumbai Masala', 'Mumbai', 'Indian', 4.1),
(210, 'Healthy Bites', 'Pune', 'Healthy Food', 4.6);



-- Orders
INSERT INTO orders
(order_id, customer_id, restaurant_id, order_date,
 order_amount, payment_mode, order_status)
VALUES
(1001, 101, 201, '2026-07-01', 850.00, 'UPI', 'Delivered'),
(1002, 102, 202, '2026-07-02', 450.00, 'Card', 'Delivered'),
(1003, 103, 203, '2026-07-03', 720.00, 'UPI', 'Delivered'),
(1004, 104, 204, '2026-07-03', 1250.00, 'Card', 'Delivered'),
(1005, 105, 205, '2026-07-04', 680.00, 'Cash', 'Cancelled'),
(1006, 101, 201, '2026-07-05', 1100.00, 'UPI', 'Delivered'),
(1007, 106, 207, '2026-07-05', 950.00, 'Card', 'Delivered'),
(1008, 107, 208, '2026-07-06', 1450.00, 'UPI', 'Delivered'),
(1009, 108, 209, '2026-07-07', 820.00, 'Cash', 'Delivered'),
(1010, 109, 201, '2026-07-08', 1350.00, 'UPI', 'Delivered'),
(1011, 110, 206, '2026-07-09', 550.00, 'Card', 'Delivered'),
(1012, 111, 210, '2026-07-10', 780.00, 'UPI', 'Delivered'),
(1013, 112, 203, '2026-07-10', 920.00, 'Card', 'Cancelled'),
(1014, 102, 201, '2026-07-11', 1550.00, 'UPI', 'Delivered'),
(1015, 103, 208, '2026-07-12', 1800.00, 'Card', 'Delivered'),
(1016, 104, 204, '2026-07-13', 950.00, 'UPI', 'Delivered'),
(1017, 105, 205, '2026-07-14', 720.00, 'Cash', 'Delivered'),
(1018, 101, 202, '2026-07-15', 380.00, 'UPI', 'Delivered'),
(1019, 106, 207, '2026-07-16', 1250.00, 'Card', 'Delivered'),
(1020, 107, 208, '2026-07-17', 1650.00, 'UPI', 'Delivered'),
(1021, 108, 209, '2026-07-18', 740.00, 'Card', 'Delivered'),
(1022, 109, 201, '2026-07-18', 980.00, 'UPI', 'Delivered'),
(1023, 110, 206, '2026-07-19', 620.00, 'Cash', 'Delivered'),
(1024, 111, 210, '2026-07-20', 890.00, 'UPI', 'Delivered'),
(1025, 112, 203, '2026-07-21', 1150.00, 'Card', 'Delivered'),
(1026, 102, 202, '2026-07-22', 520.00, 'UPI', 'Delivered'),
(1027, 103, 203, '2026-07-23', 840.00, 'Card', 'Delivered'),
(1028, 104, 209, '2026-07-24', 1300.00, 'UPI', 'Delivered'),
(1029, 101, 201, '2026-07-25', 1450.00, 'UPI', 'Delivered'),
(1030, 105, 205, '2026-07-26', 610.00, 'Cash', 'Delivered');

show tables;

# 6. Customer Analysis
# Practice Questions
# Q1. Display all customer details.
select * from customers;

# Q2. Display customer name, city, and gender.
select customer_name, city, gender from customers;

# Q3. Find customers from Hyderabad.
select * from customers
where city = "Hyderabad";

# Q4. Find customers who registered after 2025-06-01.
select * from customers
where registration_date > 2025-06-01;

select * from customers
where registration_date > "2025-06-01";

# Q5. Find customers whose names start with 'A'.

select * from customers
where customer_name like "A%"; # starts with

select * from customers
where customer_name like "%A"; # ends with

# Find customers whose names start with 'b'.

select * from customers
where customer_name like "B%"; # ends with

# Business Scenarios

# Scenario 1: The marketing team wants a list of customers from Hyderabad for a targeted campaign.

select * from customers
where city = "Hyderabad";

# Scenario 2: The customer acquisition team wants to analyze customers who registered after June 1, 2025.

select * from customers
where registration_date > 2025-06-01;

# Scenario 3: The marketing team wants to find customers whose names start with "A" for a personalized campaign.

select * from customers
where customer_name like "%A";

# 7. Restaurant Analysis
# Practice Questions
# Q6. Display all restaurant details.

select * from restaurants;

# Q7. Find restaurants with a rating greater than 4.3.

select * from restaurants 
where rating > 4.3;

# Q8. Find restaurants serving Indian or Italian cuisine.

select * from restaurants
where cuisine in ("Indian", "italian");

# Q9. Display all unique cuisines.

select distinct cuisine from restaurants;

# Q10. Find the top 3 highest-rated restaurants.

select * from restaurants
order by rating desc
limit 3;

# Business Scenarios
# Scenario 1: QuickBite wants to identify highly-rated restaurants for its recommended section.
select distinct city from restaurants;

# Scenario 2: The food category team wants to identify restaurants serving Indian or Italian cuisine.
select * from restaurants
where cuisine in ("Indian", "italian");

# Scenario 3: Management wants to identify the top 3 highest-rated restaurants.
select * from restaurants
order by rating desc
limit 3;


# 8. Order Analysis
# Practice Questions

# Q11. Display all orders.
select * from orders;

# Q12. Find all delivered orders.
select * from orders
where order_status = "Delivered";

# Q13. Find orders with an amount between ₹500 and ₹1,500.
select * from orders
where order_amount between 500 and 1500;

# Q14. Find orders that were delivered and paid using UPI.
SELECT * FROM orders
WHERE order_status = 'Delivered' 
  AND payment_mode = 'UPI';

# Q15. Display the 5 highest-value orders.
select * from orders
order by order_amount desc
limit 5;


# Business Scenarios
# Scenario 1: The operations team wants to analyze successfully delivered orders.
SELECT * FROM orders
WHERE order_status = 'Delivered';

# Scenario 2: The finance team wants to identify orders between ₹500 and ₹1,500.
select * from orders
where order_amount between 500 and 1500;

# Scenario 3: Management wants to identify the 5 highest-value orders.
select * from orders
order by order_amount desc
limit 5;

# Q16. Find the total number of orders.
select count(order_id) as total_numberof_orders from orders;

# Q17. Find the total revenue generated from all orders.
select * from orders;

SELECT SUM(order_amount) AS total_revenue FROM orders;


# Q18. Find the average order value.
select AVG(order_amount) as order_value from orders;

# Q19. Find the number of orders for each payment mode.
select payment_mode, count(*) from orders
group by payment_mode;

# Q20. Find the total revenue generated through each payment mode.
select payment_mode, sum(order_amount) as total_revenue from orders
group by payment_mode;

#Business Scenarios
#Scenario 1: Management wants to know the total revenue generated by QuickBite.
#Scenario 2: The finance team wants to compare revenue generated through different payment methods.
#Scenario 3: The operations team wants to identify the most frequently used payment method


#Q21. Find payment modes used for more than 5 orders.
select payment_mode, count(payment_mode) as no_payment from orders
group by payment_mode
having no_payment > 5;

#Q22. Find dates where total order revenue exceeded ₹2,000.
select order_date, sum(order_amount) as total_revenue from orders
group by order_date
having total_revenue > 2000;

#Q23. Find payment modes where average order value is greater than ₹800.
select payment_mode, avg(order_amount) as total_revenue from orders
group by payment_mode
having total_revenue > 800;

#Q24. Find order statuses having more than 5 orders.
select order_status, count(order_status) as no_orders from orders
group by order_status
having no_orders > 5;

#Q25. Find the top 3 dates based on total revenue.
select order_date, sum(order_amount) as total_revenue from orders
group by order_date
order by total_revenue desc
limit 3;