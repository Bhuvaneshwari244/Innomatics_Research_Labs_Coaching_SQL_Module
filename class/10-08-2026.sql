# database --> batch_552_548
# students --> id, name, gender, age, Course, Branch

create database batch_552_546;

use batch_552_546;

# create table

CREATE TABLE students(
id int,
name varchar(100),
Gender char(5),
age int,
course varchar(50),
Branch varchar(50)
);

select * from students;

## Add a column city

Alter table students Add column city varchar(100);

select * from students;

# Add multiple columns
-- Batch no and email 

Alter table students 
		add column Batch_No int,
        add column email varchar(100);
        
select * from students;

# Modify the datatype

Alter table students
 modify Batch_No char(4);
 
select * from students;

# task modify the datatype of geneder from 5 char 2 char 
Alter table students
 modify gender char(2);
 
select * from students;

# Rename a column
Alter table students
Rename column id to enrollmentid;

select * from students;


# Insert using Implicit insert

Insert into students 
values(1, "Bonu", "F", 21, "DS", "JNTUH", "HYD", "552", "bhuvaneshwari@gmail.com");

select * from students;

Insert into students 
values(2, "sony", "F", 22, "DS", "JNTUH", "HYD", "552", "sonykommu83@gmail.com");

select * from students;

# Explicit

Insert into students
(enrollmentid, name, gender, age, course, branch, city, batch_no, email)
values(4, "sravan", "M", 26, "DS", "DSAI", "JNTUH", "HYD", "552", "sravangoud@gmail.com");

select * from students;

Insert into students 
(enrollmentid, name, gender, age, course, branch, city, batch_no, email)
values
(5, "prashanth", "M", 25, "DSAI", "JNTUH", "HYD", "552", "prashanth@gmail.com"),
(6, "venu", "M", 25, "DSAI", "JNTUH", "HYD", "552", "venubommisetti@gmail.com");
      
select * from students;

set sql_safe_updates = 0;

update students 
set course = "Data Science"
where enrollmentid = 1;

select * from students;

# delete a record

delete from students
where enrollmentid = 2;

select * from students;