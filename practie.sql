# step 1 :- Create A Database -> Innomatics_db
create database innomatics_db;
show databases;

# Step 2 :- use the database
use innomatics_db;

# step 3:- Create a students table
-- id
-- name
-- batch no
-- course 
-- branch
-- doj

create table students(
id int,
name varchar(50),
Batch_No int,
Course varchar(100),
Branch varchar(100)
);

select * from students;


# Session task
## Create a database with name Batch_548_552
## Use the Database
## Create a table with name students_548_552
## with columns like enrollment_id, Full_name, Last_name, city,Gender,Salary,Dob

create database Batch_548_552;

use Batch_548_552;

create table students_548_552(
enrollment_id int,
Full_name varchar(100),
Last_name varchar(100),
city varchar(100),
Gender char(10),
Salary int,
Dob date
);

select * from students_548_552;



# Delete innomatics_db
## Drop
# Syntax :- Drop table tablename
            # Drop database databasename
            
drop database innomatics_db;