-- E-Commerce Customer & Sales Analytics
-- MySQL Relational Database

CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

# 1. Customers

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT,
    gender VARCHAR(20),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(50),
    signup_date DATE,
    tenure_months INT,
    membership_tier VARCHAR(20),
    occupation VARCHAR(100),
    income_group VARCHAR(20),
    marital_status VARCHAR(20),
    education VARCHAR(50),
    preferred_device VARCHAR(30),
    referral_source VARCHAR(50)
);
# 2. Engagement
select * from customers;

CREATE TABLE engagement (
    customer_id INT PRIMARY KEY,
    app_usage_minutes INT,
    website_sessions INT,
    avg_session_duration DECIMAL(10,2),
    search_frequency INT,
    pages_viewed INT,
    wishlist_items INT,
    cart_abandon_rate DECIMAL(5,3),
    notification_click_rate DECIMAL(5,3),
    email_open_rate DECIMAL(5,3),
    days_since_last_login INT,
    CONSTRAINT fk_engagement_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

select * from engagement;
# 3. Orders

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    product_category VARCHAR(50),
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(12,2),
    discount_percent DECIMAL(5,2),
    order_amount DECIMAL(12,2),
    payment_method VARCHAR(50),
    coupon_used VARCHAR(10),
    delivery_days INT,
    order_status VARCHAR(30),
    returned VARCHAR(10),
    return_reason VARCHAR(100),
    seller_rating DECIMAL(3,2),
    customer_rating INT,

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
select * from orders;

# 4. Payments


CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    payment_failures INT DEFAULT 0,
    refund_amount DECIMAL(12,2) DEFAULT 0,
    subscription_active VARCHAR(10),
    subscription_fee DECIMAL(10,2),
    average_monthly_spend DECIMAL(12,2),
    last_payment_date DATE,

    CONSTRAINT fk_payments_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
select * from orders;

# 5. Support Tickets


CREATE TABLE support_tickets (
    ticket_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    tickets_last_year INT,
    complaint_category VARCHAR(100),
    avg_resolution_hours DECIMAL(10,2),
    satisfaction_score DECIMAL(3,2),
    escalated VARCHAR(10),
    issue_status VARCHAR(30),

    CONSTRAINT fk_support_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
select * from support_tickets;


-- Customer Exploration
-- 11. What is the total number of customers?
select count(*) from customers;

-- 12. What are the different membership tiers available?
select distinct membership_tier from customers;

-- 13. What are the different income groups available?
select distinct income_group from customers;

-- 14. What are the different education levels available?
select distinct education from customers;

-- 15. What are the different referral sources available?
select distinct referral_source from customers;

-- Engagement Exploration
-- 16. What is the average app usage time?
select avg (app_usage_minutes) from engagement;

-- 17. What is the average number of website sessions?
select avg(website_sessions) from engagement;

-- 18. What is the average session duration?
select avg(avg_session_duration) from engagement;

-- 19. What is the average email open rate?
select avg(email_open_rate) from engagement;

-- 20. What is the average cart abandonment rate?
select avg(cart_abandon_rate) from engagement;

-- Order Exploration
-- 21. What is the total number of orders?
select count(*) from orders;

-- 22. What are the different product categories available?
select distinct product_category from orders;

-- 23. What are the different order statuses available?
select distinct order_status from orders;

-- 24. What is the total order revenue?
select SUM(order_amount) from orders;
-- 25. What is the average order value?
select AVG(order_amount) from orders;

-- Payment Exploration
-- 26. What are the different payment methods available?
select distinct payment_method from payments;

-- 27. What are the different payment statuses available?
select distinct payment_status from payments;

-- 28. What is the total refund amount?
select sum(refund_amount) from payments;

-- 29. How many customers have active subscriptions?
SELECT COUNT(customer_id) FROM payments 
WHERE subscription_active = 'yes';


-- Support Exploration
-- 30. What are the different complaint categories?

-- 31. How many support tickets are recorded?
-- 32. How many support tickets have been escalated?
-- 33. What is the average customer satisfaction score?















-- Business Objective
-- The company wants to understand its customer base and identify differences between customer groups.
-- Things to Consider While Analyzing
-- Compare customers across membership tiers.
-- Compare customers by age groups.
-- Analyze gender distribution.
-- Compare customers across cities and states.
-- Analyze income groups.
-- Compare education levels.
-- Analyze occupation.
-- Examine marital status.
-- Analyze customer tenure.
-- Compare referral sources.
-- Analyze preferred devices.
-- Possible Business Questions
-- Students should formulate questions such as:
-- Which membership tier has the highest number of customers?
-- Which membership tier contributes the highest revenue?

-- Which income group has the highest average order value?
select income_group, avg(order_amount) as Highest_order_value 
from customers as c
join orders as o
on c.customer_id = o.customer_id
group by income_group
order by Highest_order_value desc;

-- Which cities have the highest customer concentration?

-- Which referral sources acquire the most customers?
select referral_source, count(referral_source) as most_customers
from customers
group by referral_source;

-- Which referral sources acquire customers with higher spending?
select c.referral_source, max(o.order_amount) as higher_spending 
from customers as c
join orders as o
on c.customer_id = o.customer_id
group by c.referral_source
order by higher_spending desc;

-- Does customer tenure differ across membership tiers?

select membership_tier, sum(tenure_months) as total_tenure_month
from customers
group by membership_tier;

-- Which customer groups have the highest average spending?
select income_group, avg(average_monthly_spend) as avg_spending
from customers as c
join payments as p
on c.customer_id = p.customer_id
group by income_group;

-- Which preferred devices are most commonly used by high-value customers?
select preferred_device, count(preferred_device) most_common_use
-- If a customer segment is required, students should create a derived segment using available metrics such as spending, order frequency, engagement, or membership tier.