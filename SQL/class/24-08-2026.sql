create database tcsl;
use tcsl;

create table employees(
e_id int primary key, 
e_name varchar(20),
salary int,
e_dept varchar(10)
);

describe employees;

insert into employees 
values(1, "Rahul", 15000, "IT"),
(2, "Priya", 20000, "HR"),
(3, "Raj", 25000, "IT");

select * from employees;

select @@autocommit;

select * from employees;

update employees
set salary = 5000
where e_id = 1;

select * from employees;

rollback;

commit;

update employees
set e_dept = "IT"
where e_id = 2;

update employees
set e_dept = "HR"
where e_id = 3;

select * from employees;

rollback;

commit;

update employees
set e_dept = "FINANCE"
where e_id = 2;

SAVEPOINT SP1;

update employees
set e_dept = "MARKETING"
where e_id = 3;

SAVEPOINT SP2;

SELECT * FROM EMPLOYEES;

ROLLBACK TO SP1;

SELECT * FROM EMPLOYEES;


CREATE USER "USER1"@"LOCALHOST" IDENTIFIED BY "12345";
CREATE USER "USER2"@"LOCALHOST" IDENTIFIED BY "12345";

GRANT SELECT ON TCSL.EMPLOYEES TO "USER1"@"LOCALHOST";

REVOKE ALL PRIVILEGES, GRANT OPTION FROM "USER1"@"LOCALHOST";