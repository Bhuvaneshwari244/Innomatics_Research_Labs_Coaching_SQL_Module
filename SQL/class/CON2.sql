use tcsl;

select * from employees;

select @@autocommit;

update employees
set salary = 25000
where e_id = 1;

select * from employees;