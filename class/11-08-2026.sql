# Database --> Admission_db


create database Admission_db;
use Admission_db;

# Departments Table
-- Dept_id , Dept_Name
create table department(
Dept_id int primary key, # Not null + unique
Dept_Name char(50) Not Null 
        check (Dept_Name in ("DS","IT","Civil","CSE")
)
);

select * from Department;

# Students
-- student_id, Name, Gender, Age, Email, city, Total_fees

create table students(
stud_id int primary key,
Name varchar(100) Not Null,
Gender char(6) Not Null 
        check (Gender in ("Male", "Female")),
Age int Not Null check(age>=18), 
Email varchar(50) Unique,
City varchar(50) Not Null default "Hyd",
Total_Fees Float Not Null check (total_Fees >=0),
dept_id int,
foreign key (Dept_id) references department(dept_id)
);

select * from students;

insert into department
values(101, "CSE");

select * from department;

# 2nd record
insert into department
values(102, "IT");

insert into department
values(103, "Civil"),
	  (104, "DS");
select * from department;


insert into students
values(1, "Bonu", "Male","21", "bhuvaneshwari@gmail.com", "HYD", 20000, 101);

select * from students;

# Task :- Insert atleast 4 to 5 records
insert into students
values(2, "sony", "Female", 22, "sony@gmail.com", "HYD", 20000, 102);

select * from students;

insert into students
values(3, "sravan", "Male", 23, "sravan@gmail.com", "HYD", 20000, 103);

select * from students;

insert into students
values(4, "palli", "female", 22, "pallavi@gmail.com", "HYD", 20000, 104);
select * from students;