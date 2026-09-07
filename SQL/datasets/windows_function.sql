# window functions
create database team;
use team;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    salary DECIMAL(10,2),
    hire_date DATE
);

INSERT INTO employees VALUES
(1, 'Amit',     10, 60000, '2020-01-15'),
(2, 'Rahul',    10, 75000, '2019-03-10'),
(3, 'Sakshi',   20, 55000, '2021-07-01'),
(4, 'Deepak',   10, 80000, '2018-11-23'),
(5, 'Priya',    20, 58000, '2022-05-17'),
(6, 'Anil',     20, 72000, '2020-09-12'),
(7, 'Neha',     10, 60000, '2021-04-30'),
(8, 'Riya',     10, 60000, '2023-04-30'),
(9, 'Kiran',    10, 59000, '2021-04-30');

select * from employees;

# sum
select dept_id, salary from employees;

select dept_id, salary,
sum(salary) over(partition by dept_id) as Total_salary
from employees;

