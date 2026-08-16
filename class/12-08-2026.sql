# Step -1 Create a Database --> Books_db
# Step -2 Create tables
	   -- 1. Books
       -- 2. Customers
       -- 3. Orders
# Step -3 Import Dataset
# Step -4 Write Queries

# Create a database --> Books_db
create database Books_db;

use Books_db;

# Table 1 :- Books
-- Book_id int
-- Title Varchar(250)
-- Author Varchar(250)
-- Genere Varchar(80)
-- Published_Year year
-- Price Decimal(10, 2)
-- Stock int

create table Books(
Book_id int primary key,
Title Varchar(250) Not Null,
Author Varchar(250) Not Null,
Genre Varchar(80),
Published_year Year,
Price Decimal(10,2),
Stock int
);

select * from Books;

# Customers
-- customer_id int
-- Name Varchar(120)
-- Email Varchar(150)
-- Phone Varchar(20)
-- City Varchar(100)
-- Country Varchar(100)

create table customers(
customer_id int primary key,
name varchar(120),
Email varchar(150) Unique,
Phone Varchar(20),
city Varchar(100),
country Varchar(100)
);

select * from customers;

# Table 3 :- Orders
-- Order_id 
-- Order_date date
-- Quantity Int
-- Total_Amount Decimal(10, 2)
-- Customer_id Int
-- Book_id int

create table Orders(
Order_id int primary key,
customer_id int,
Book_id int,
Order_date date,
Quantity int,
Total_amount Decimal(10, 2),
constraint FK_Orders_customers
foreign key(customer_id) references customers(customer_id),
constraint FK_Orders_Books
foreign key(Book_id) references Books(Book_id)
);

select * from Orders;


select * from Books;
select * from customers;
select * from Orders;

select city, country from customers;

select Title, price from Books;

select Customer_id, Total_Amount from Orders;