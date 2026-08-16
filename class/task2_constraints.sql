create database task_2;
use task_2;

create table departments(
dept_id int PRIMARY KEY,
dept_name VARCHAR(50) NOT NULL,
location VARCHAR(50) DEFAULT 'Head Office'
);
select * from departments;

insert into departments
values (1, "HR", "Head Office"),
       (2, "IT", "Head Office"),
       (3, "Sales", "Mumbai Branch");
       
select * from departments;

create table employees(
emp_id int PRIMARY KEY,
emp_name VARCHAR(50) NOT NULL,
age int NOT NULL,
dept_id int,
FOREIGN KEY (dept_id) references departments(dept_id),
salary DECIMAL(10,2)
);

insert into employees
values(101, "Amit", 28, 1, 55000.00),
      (102, "Neha", 26, 2, 48000.00),
      (103, "Raj", 30, 2, 62000.75),
      (104, "Kiran", 27, 3, 50000.00),
      (105, "Priya", 25, 3, 45000.00);
select * from employees;

# Try inserting an employee without a name or age.
insert into employees
values(106, 32, 2, 55000.00);

# without age
insert into employees
values(107, "sony", 2, 40000.00);

# Try inserting an employee with an existing emp_id.
insert into employees
values(101, "sony", 22, 2, 55000.00);

# Try inserting an employee with a dept_id that does not exist.
insert into employees
values(106, "sony", 22, 4, 55000.00);

# Insert a department without specifying location.
insert into departments
values(4, "Accounts");

select * from departments;
select * from employees;