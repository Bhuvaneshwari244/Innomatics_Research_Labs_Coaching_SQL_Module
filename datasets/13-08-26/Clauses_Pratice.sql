
-- DATABASE SETUP
CREATE DATABASE IF NOT EXISTS College_db;
USE College_db;
-- STUDENTS TABLE

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('Male','Female')),
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(11) NOT NULL UNIQUE,
    total_fees DECIMAL(10,2) NOT NULL CHECK (total_fees >= 0),
    fees_paid DECIMAL(10,2) NOT NULL CHECK (fees_paid >= 0),
    city VARCHAR(100) NOT NULL,
    admission_year INT NOT NULL,
    scholarship_status VARCHAR(10) NOT NULL CHECK (scholarship_status IN ('Yes','No')),
    department_name VARCHAR(100) NOT NULL
);


-- INSERT DATA

INSERT INTO students 
(name, gender, dob, email, phone_number, total_fees, fees_paid, city, admission_year, scholarship_status, department_name)
VALUES
('Rahul Das','Male','2002-12-11','rahul.das@example.com','9000000001',30000,15000,'Kolkata',2022,'No','Mechanical'),
('Anjali Singh','Female','2001-10-05','anjali.singh@example.com','9000000002',70000,50000,'Delhi',2021,'Yes','Computer Science'),
('Kiran Kumar','Male','2003-04-21','kiran.kumar@example.com','9000000003',55000,20000,'Hyderabad',2023,'No','Civil'),
('Pooja Sharma','Female','2002-06-15','pooja.sharma@example.com','9000000004',45000,45000,'Pune',2024,'Yes','Electronics'),
('Manoj Yadav','Male','2000-01-01','manoj.yadav@example.com','9000000005',80000,60000,'Lucknow',2020,'No','Information Technology'),
('Divya Patel','Female','2003-09-09','divya.patel@example.com','9000000006',52000,10000,'Ahmedabad',2022,'Yes','Computer Science'),
('Nikhil Jain','Male','2002-03-03','nikhil.jain@example.com','9000000007',47000,47000,'Jaipur',2021,'No','Electronics'),
('Swathi Rao','Female','2001-08-19','swathi.rao@example.com','9000000008',60000,25000,'Chennai',2023,'Yes','Information Technology'),
('Aditya Verma','Male','2003-11-30','aditya.verma@example.com','9000000009',35000,5000,'Bhopal',2024,'No','Mechanical'),
('Ritika Sen','Female','2002-02-14','ritika.sen@example.com','9000000010',50000,30000,'Kolkata',2021,'Yes','Computer Science'),
('Yash Thakur','Male','2001-07-07','yash.thakur@example.com','9000000011',65000,65000,'Delhi',2020,'No','Civil'),
('Simran Kaur','Female','2003-05-25','simran.kaur@example.com','9000000012',48000,20000,'Chandigarh',2022,'Yes','Electronics'),
('Harish Naidu','Male','2002-09-18','harish.naidu@example.com','9000000013',51000,30000,'Hyderabad',2023,'No','Computer Science'),
('Lavanya Iyer','Female','2001-03-11','lavanya.iyer@example.com','9000000014',62000,40000,'Chennai',2020,'Yes','Information Technology'),
('Tarun Kapoor','Male','2003-06-06','tarun.kapoor@example.com','9000000015',45000,15000,'Delhi',2024,'No','Mechanical'),
('Neeraj Mishra','Male','2002-01-19','neeraj.mishra@example.com','9000000016',50000,10000,'Patna',2022,'No','Civil'),
('Aisha Khan','Female','2003-12-01','aisha.khan@example.com','9000000017',55000,55000,'Mumbai',2023,'Yes','Computer Science'),
('Gaurav Joshi','Male','2001-02-28','gaurav.joshi@example.com','9000000018',60000,35000,'Pune',2021,'No','Electronics'),
('Sana Sheikh','Female','2002-10-10','sana.sheikh@example.com','9000000019',47000,20000,'Hyderabad',2022,'Yes','Information Technology'),
('Rohit Agarwal','Male','2000-11-11','rohit.agarwal@example.com','9000000020',75000,50000,'Kolkata',2020,'No','Computer Science');

-- BASIC SELECT
-- Q1: View all students
select * from students;

-- name, gender, total_fees
select name, gender,total_fees from students;

# Top 5 records
select name, gender, total_fees 
	from students
limit 5;


-- WHERE CONDITIONS


-- Q2: Retrieve students where total_fees > 50000

# select
# where
# from

select * from students
where total_fees > 50000;

-- Q3: Retrieve students where total_fees >= 50000

select * from students
where total_fees >= 50000;

# specific
select name, email, city, scholarship_status from students
where total_fees >= 50000;

-- Q4: Retrieve students where total_fees = 50000

select * from students
where total_fees = 50000;

-- Q5: Retrieve students where total_fees != 50000
select * from students
where total_fees != 50000;
-- Q6: Retrieve name, gender, total_fees where gender = Female

select name, gender, total_fees from students
where gender = "Female";

-- Q7: Retrieve students admitted in 2023

select * from students
where admission_year = 2023;

-- Q8: Retrieve name, gender, city, scholarship, dob where fees_paid >= 30000

select name, gender, city, scholarship_status, dob from students
where fees_paid >= 30000;

-- Q9: Retrieve students where gender = Male AND total_fees > 30000

select * from students
where gender = "Male" and total_fees > 30000;

select * from students
where (Gender = "Male") and (total_fees> 30000);

-- Q10: Retrieve students where gender = Male OR total_fees > 30000

select * from students
where gender = "Male" or total_fees > 30000;

select * from students
where (gender = "Male") or (total_fees > 30000);

-- Q11: Retrieve students who paid fees between 30000 and 50000

select * from students
where fees_paid between 30000 and 50000;

-- retrieve students who took admission year between 2021 to 2024

select * from students
where admission_year between 2021 and 2024;

-- Q12: Retrieve students where total_fees IN (45000, 50000)

select * from students
where total_fees = 45000 or total_fees = 50000;

select * from students
where total_fees in (45000, 50000);

-- retrieve students who are from computer science, civil, mechanical department

select * from students
where department_name = "Computer Science" or department_name = "Civil" or department_name = "Mechanical";

select * from students 
where department_name in("Computer Science", "Civil", "Mechanical");

-- Q13: Retrieve students where total_fees NOT IN (45000, 50000)

select * from students
where total_fees not in (45000, 50000);

-- Q14: Retrieve students admitted in 2021, 2022, 2023

select * from students
where admission_year between 2021 and 2023;

-- ORDER BY & LIMIT

-- Q15: Sort students by total_fees ascending

select * from students
order by total_fees;

select * from students
order by total_fees asc;

select * from students
order by total_fees desc;

select * from students
order by fees_paid asc;

-- Q16: Sort students by total_fees descending


-- Q17: Retrieve top 5 students

select * from students
order by total_fees desc
limit 10;

select * from students
order by total_fees
limit 10;

-- Q18: Retrieve 5 students sorted by admission_year

-- AGGREGATE FUNCTIONS

-- Q19: Average total_fees

select avg(total_fees) from students;

# rename
select avg(total_fees) as Avg_fees from students;

select sum(total_fees) as Total_fees from students;

-- Q20: Minimum total_fees

select min(total_fees) as lower_fees 
from students;

-- Q21: Maximum total_fees

select max(total_fees) as High_fees from students;

-- Q22: Count total students

select count(*) as No_of_students from students;

-- GROUP BY

-- Q23: Count of students by gender
select * from students;

select count(*) from students
where gender = "Male";

select count(*) from students
where gender = "Female";

# syntax :- 
-- select column, numerical_col(column)
-- From table
-- Group by column ;

select gender, count(gender) as Total_students
from students
group by gender;


-- Q24: Average fees_paid by city

select city, avg(fees_paid) as AVG_fees_paid from students
Group by city;

-- Q25: Total fees by admission_year
select * from students;

select admission_year, SUM(total_fees) as Total_fees from students
Group by admission_year;

-- HAVING

-- Q26: Avg fees_paid > 30000 for scholarship students


-- FUNCTIONS


-- Q27: Round fees_paid

-- Q28: Absolute total_fees

-- Q29: Power of fees_paid

-- Q30: Convert names to uppercase

-- Q31: Convert names to lowercase

-- Q32: Length of names

-- Q33: Extract year from DOB

-- Q34: Calculate age


