# Innomatics Research Labs – Coaching SQL Module

<p align="center"> 
  <img src="https://img.shields.io/badge/SQL-Database%20Programming-4479A1?logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/MySQL-Database%20Management-4479A1?logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Database%20Design-Relational%20Databases-blue" />
  <img src="https://img.shields.io/badge/SQL%20Queries-Data%20Retrieval-orange" />
  <img src="https://img.shields.io/badge/Case%20Study-Retail%20Sales%20%26%20Inventory-green" />
  <img src="https://img.shields.io/badge/GitHub-Version%20Control-181717?logo=github&logoColor=white" />
</p>

<p align="center">
  <strong>Domain:</strong> SQL Programming and Database Management 
  <br/>
  <strong>Database Management System:</strong> MySQL
  <br/> 
  <strong>Query Language:</strong> Structured Query Language (SQL)
  <br/>
  <strong>Database Concepts:</strong> Database Creation, Tables, Columns, Data Types
  <br/>
  <strong>DDL Commands:</strong> CREATE, ALTER, DROP, TRUNCATE
  <br/>
  <strong>DML Commands:</strong> INSERT, UPDATE, DELETE
  <br/>
  <strong>DQL Commands:</strong> SELECT
  <br/>
  <strong>Filtering:</strong> WHERE, AND, OR, BETWEEN, IN, LIKE
  <br/>
  <strong>Aggregation:</strong> COUNT, SUM, AVG, MIN, MAX
  <br/>
  <strong>Data Analysis:</strong> Joins, Grouping, Sorting, Subqueries
  <br/>
  <strong>Development Tool:</strong> MySQL Workbench
  <br/>
  <strong>Learning Focus:</strong> SQL Practice, Case Studies, Database Exercises, Interview Preparation
</p>

---

## 1. Project Overview

Welcome to my **Innomatics Research Labs – Coaching SQL Module Repository**!

This repository contains my SQL learning materials, database practice exercises, class notes, case studies, project resources, and MySQL interview preparation materials completed as part of the Innomatics Research Labs Coaching Program.

The main objective of this repository is to develop practical database management and SQL querying skills by learning how to create databases, design tables, retrieve records, manipulate data, and work with relational database concepts.

It includes SQL practice scripts, a Retail Sales & Inventory Management case study, hotel-related resources, project materials, and supporting documentation.
 
## 2. Project Objectives

- Understand relational database concepts.
- Learn SQL syntax and query structure.
- Create and manage databases using MySQL.
- Create tables with appropriate columns and data types.
- Insert, retrieve, update, and delete records.
- Apply filtering and sorting operations.
- Perform aggregate calculations.
- Understand primary keys and foreign keys.
- Work with relationships between tables.
- Practice SQL joins and subqueries.
- Develop database design skills.
- Solve practical SQL problems.
- Prepare for MySQL technical interviews.
- Apply SQL concepts to business-oriented case studies.

## 3. Individual Projects and Learning Modules

### Project 1: SQL Fundamentals and Database Creation
 
<badge color="success">Verified SQL Practice</badge>

**Reference File:** `practie.sql`

**Objective**

To understand the fundamentals of SQL and learn how to create and manage relational databases using MySQL.

**Problem Statement**

Before storing and analyzing information, a database environment must be created and organized. SQL provides commands to create databases, define tables, and retrieve stored information.

This exercise focuses on understanding the basic database creation and management workflow.
 
**Technologies Used**

- MySQL
- SQL
- MySQL Workbench

**Concepts and Commands Practiced**

- Database creation.
- Database selection.
- Table creation.
- Column definition.
- SQL data types.
- Record retrieval.
- Database deletion.

**Implementation Workflow**

1. Create a database named `innomatics_db`.
2. Display the available databases.
3. Select the database using `USE`.
4. Create a `students` table.
5. Define columns and their data types.
6. Retrieve table records using `SELECT`.
7. Create another database named `Batch_548_552`.
8. Create the `students_548_552` table.
9. Retrieve records from the new table.
10. Practice dropping the database.

**SQL Implementation Examples**

Create a database:

```sql
CREATE DATABASE innomatics_db;
```

Display databases:

```sql
SHOW DATABASES;
```

Select a database:

```sql
USE innomatics_db;
```

Create a students table:

```sql
CREATE TABLE students (
    id INT,
    name VARCHAR(50),
    Batch_No INT,
    Course VARCHAR(100),
    Branch VARCHAR(100)
);
```

Retrieve records:

```sql
SELECT * FROM students;
```

Create another database:

```sql
CREATE DATABASE Batch_548_552;
```

Create a table:

```sql
CREATE TABLE students_548_552 (
    enrollment_id INT,
    Full_name VARCHAR(100),
    Last_name VARCHAR(100),
    city VARCHAR(100),
    Gender CHAR(10),
    Salary INT,
    Dob DATE
);
```

Delete a database:

```sql
DROP DATABASE innomatics_db;
```

**Project Outcome**

Developed practical understanding of MySQL database creation, database selection, table definition, SQL data types, record retrieval, and database deletion.

---

### Project 2: Retail Sales & Inventory Management – SQL Case Study

<badge color="info">Business Case Study</badge>

**Reference File:** `Case Study_ Retail Sales & Inventory Management.docx`

**Objective**

To explore how SQL can be applied to a retail business scenario involving sales information and inventory management.

**Problem Statement**

Retail businesses manage products, sales transactions, inventory levels, and business records. Organizing this information in a relational database makes it easier to retrieve and analyze business data.

This case study provides a business-oriented context for applying SQL and database management concepts.

**Domain**

- Retail Sales.
- Inventory Management.
- Database Management.
- Business Data Analysis.

**Potential Analytical Areas**

- Product information management.
- Sales transaction records.
- Inventory information.
- Product-level data retrieval.
- Business record management.
- Sales and inventory reporting.

**SQL Concepts Relevant to the Case Study**

- Database and table creation.
- Data insertion.
- Data retrieval.
- Filtering.
- Sorting.
- Aggregate functions.
- Grouping.
- Relational table relationships.
- Joins.

**Implementation Approach**

1. Understand the retail business requirements.
2. Identify the information that needs to be stored.
3. Determine suitable database tables.
4. Define appropriate columns and data types.
5. Organize related business information.
6. Apply SQL queries to retrieve and analyze records.
7. Interpret the information for business reporting.

**Project Outcome**

Provides a practical business context for understanding how relational databases and SQL can support retail sales and inventory information management.

---

### Project 3: Hotel Database Learning Resources

**Repository Folder:** `hotel/`

**Objective**

To maintain hotel-related SQL learning resources and practice material as part of the coaching module.

**Domain**

- Hotel Management.
- Relational Database Concepts.
- SQL Practice.

**Potential Database Learning Areas**

Hotel management systems commonly involve information such as:

- Guest details.
- Room information.
- Reservations.
- Booking records.
- Payments.
- Customer transactions.

**Relevant SQL Concepts**

- Table creation.
- Data insertion.
- Data retrieval.
- Filtering.
- Table relationships.
- Joins.
- Aggregate functions.

**Learning Outcome**

The hotel folder provides a separate area for hotel-related learning resources. Specific tables, queries, and implemented functionality should be documented after reviewing its individual files.

---

### Project 4: SQL Practice and Assignments

**Repository Folders:** `SQL/` and `Task/`

**Objective**

To organize SQL practice exercises and assignments completed during the coaching program.

**Learning Areas**

- SQL syntax.
- Database creation.
- Table creation.
- Data types.
- Data retrieval.
- Data manipulation.
- Query execution.
- Database management.

**SQL Command Categories**

| Category | Commands | Purpose |
|---|---|---|
| DDL | CREATE, ALTER, DROP, TRUNCATE | Define and manage database structures |
| DML | INSERT, UPDATE, DELETE | Modify table records |
| DQL | SELECT | Retrieve records |
| DCL | GRANT, REVOKE | Manage database permissions |
| TCL | COMMIT, ROLLBACK, SAVEPOINT | Manage transactions |

**Learning Outcome**

Developed familiarity with SQL command categories and practical database querying concepts.

---

### Project 5: MySQL Interview Preparation

**Reference File:** `MySQL Interview Preparation.docx`

**Objective**

To organize SQL and MySQL preparation material for technical interviews and improve understanding of database concepts.

**Preparation Areas**

- SQL fundamentals.
- Database concepts.
- MySQL syntax.
- Data types.
- Database creation.
- Table creation.
- SQL command categories.
- Query writing.
- Relational database concepts.
- Query execution.

**Important Interview Topics**

| Topic | Description |
|---|---|
| DBMS | Database Management System |
| RDBMS | Relational Database Management System |
| Primary Key | Uniquely identifies records |
| Foreign Key | Establishes a relationship between tables |
| Constraints | Enforce rules on table data |
| Joins | Combine data from related tables |
| Subqueries | Queries nested inside other queries |
| Aggregate Functions | Calculate summaries from records |
| Normalization | Organize data to reduce redundancy |
| Indexing | Improve data retrieval performance |
| Views | Store reusable SQL query definitions |
| Transactions | Manage database operations reliably |

**Learning Outcome**

Organized MySQL preparation topics and strengthened the foundation required for SQL technical interviews.

---

### Project 6: SQL Class Notes and Learning Resources

**Reference File:** `sql_class_notes.pdf`

**Objective**

To maintain SQL class notes and reference material for learning, revision, and practical database exercises.

**Purpose**

- Revise SQL concepts.
- Understand query syntax.
- Refer to database examples.
- Practice SQL commands.
- Strengthen database fundamentals.
- Support assignment completion.

**Learning Outcome**

Created a reference resource for continuing SQL learning and revising important database concepts.

---

## 4. Repository Highlights

- MySQL database creation and management.
- SQL table creation and column definitions.
- SQL data types.
- Database selection and retrieval.
- SQL command categories.
- Database and table management.
- Retail Sales & Inventory Management case study.
- Hotel-related SQL resources.
- SQL practice assignments.
- MySQL interview preparation.
- SQL class notes and reference documents.
- Practical database creation scripts.

## 5. Technologies and Tools Used

| Technology / Tool | Purpose |
|---|---|
| SQL | Database querying and management |
| MySQL | Relational Database Management System |
| MySQL Workbench | SQL development and query execution |
| Relational Databases | Structured data storage |
| Microsoft Word | Case study and interview preparation documents |
| PDF | SQL class notes and learning references |
| Git | Version control |
| GitHub | Repository hosting and documentation |

## 6. SQL Commands and Techniques

### 6.1 Data Definition Language (DDL)

DDL commands define and manage database structures.

| Command | Purpose |
|---|---|
| CREATE | Creates databases and tables |
| ALTER | Modifies table structures |
| DROP | Deletes database objects |
| TRUNCATE | Removes all rows from a table |

Example:

```sql
CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(100),
    salary DECIMAL(10,2)
);
```

### 6.2 Data Manipulation Language (DML)

DML commands modify the records stored in tables.

| Command | Purpose |
|---|---|
| INSERT | Adds records |
| UPDATE | Modifies existing records |
| DELETE | Deletes records |

Example:

```sql
INSERT INTO employees
(employee_id, employee_name, salary)
VALUES
(101, 'John', 35000);
```

### 6.3 Data Query Language (DQL)

The `SELECT` statement retrieves information from tables.

Example:

```sql
SELECT * FROM employees;
```

Retrieve selected columns:

```sql
SELECT employee_name, salary
FROM employees;
```

### 6.4 Filtering and Sorting

Important SQL clauses:

- WHERE
- AND
- OR
- NOT
- IN
- BETWEEN
- LIKE
- ORDER BY
- DISTINCT
- LIMIT

Example:

```sql
SELECT *
FROM employees
WHERE salary > 30000
ORDER BY salary DESC;
```

### 6.5 Aggregate Functions

| Function | Purpose |
|---|---|
| COUNT() | Counts records |
| SUM() | Calculates total |
| AVG() | Calculates average |
| MIN() | Finds minimum value |
| MAX() | Finds maximum value |

Example:

```sql
SELECT
    COUNT(*) AS total_employees,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary
FROM employees;
```

### 6.6 Grouping

`GROUP BY` groups records based on common values.

Example:

```sql
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;
```

### 6.7 Joins

Joins combine records from multiple related tables.

| Join | Purpose |
|---|---|
| INNER JOIN | Returns matching records |
| LEFT JOIN | Returns all left-table records and matching right-table records |
| RIGHT JOIN | Returns all right-table records and matching left-table records |
| CROSS JOIN | Returns combinations of records from both tables |

Example:

```sql
SELECT
    employees.employee_name,
    departments.department_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id;
```

*These additional SQL commands are included as learning and reference examples. The verified `practie.sql` script specifically demonstrates database creation, table creation, database selection, SELECT queries, and DROP DATABASE.*

## 7. SQL Learning Workflow

```text
        Understand Requirements
                  |
                  v
          Create Database
                  |
                  v
          Select Database
                  |
                  v
            Create Tables
                  |
                  v
        Define Columns and Types
                  |
                  v
          Insert / Manage Data
                  |
                  v
           Write SQL Queries
                  |
                  v
       Retrieve and Analyze Data
                  |
                  v
         Validate Query Results
```

## 8. Repository Structure

```text
Innomatics_Research_Labs_Coaching_SQL_Module/
│
├── .kiro/
│   └── hooks/
│
├── SQL/
│   └── SQL learning and practice resources
│
├── Task/
│   └── SQL assignments
│
├── class/
│   └── Class materials
│
├── datasets/
│   └── Dataset resources
│
├── docs/
│   └── Supporting documentation
│
├── hotel/
│   └── Hotel-related learning resources
│
├── projects/
│   └── SQL project resources
│
├── Case Study_ Retail Sales & Inventory Management.docx
│
├── MySQL Interview Preparation.docx
│
├── Task_01.docx
│
├── practie.sql
│
├── projects.zip
│
├── sql_class_notes.pdf
│
└── README.md
```

## 9. Installation and Execution

### Step 1: Install MySQL

Download MySQL Community Server:

https://dev.mysql.com/downloads/mysql/

### Step 2: Install MySQL Workbench

Download MySQL Workbench:

https://dev.mysql.com/downloads/workbench/

### Step 3: Clone the Repository

```bash
git clone https://github.com/Bhuvaneshwari244/Innomatics_Research_Labs_Coaching_SQL_Module.git
```

### Step 4: Navigate to the Repository

```bash
cd Innomatics_Research_Labs_Coaching_SQL_Module
```

### Step 5: Open MySQL Workbench

1. Launch MySQL Workbench.
2. Connect to your local MySQL server.
3. Open a new SQL query tab.
4. Open the `practie.sql` file.
5. Execute the SQL statements.
6. Review the output in the result panel.

### Step 6: Explore Other Resources

- Review `SQL/` for SQL learning materials.
- Explore `Task/` for assignments.
- Review `projects/` for project resources.
- Explore `hotel/` for hotel-related materials.
- Read the retail sales case study.
- Refer to the MySQL interview preparation document.
- Review the SQL class notes.

## 10. Learning Outcomes

Through this coaching module, I have developed and practiced:

- SQL fundamentals.
- MySQL database management.
- Database and table creation.
- SQL data types.
- DDL, DML, and DQL concepts.
- SQL query writing.
- Database selection and management.
- Data retrieval using SELECT.
- Filtering and sorting.
- Aggregate functions.
- Grouping and joins as important SQL learning concepts.
- Relational database design.
- Business-oriented database case studies.
- SQL practice and technical interview preparation.

## 11. Future Enhancements

- Add detailed documentation for every SQL assignment.
- Include individual project explanations.
- Add database schema diagrams.
- Document table relationships.
- Include more complex SQL queries.
- Practice advanced joins and subqueries.
- Explore Common Table Expressions (CTEs).
- Practice window functions.
- Implement database normalization.
- Explore stored procedures, views, and triggers.
- Add screenshots of query execution and results.
- Document business insights from case studies.

## 12. Conclusion

The Innomatics Research Labs Coaching SQL Module has helped me build a foundation in SQL programming and relational database management.

Through database creation exercises, SQL practice scripts, case study resources, and interview preparation materials, I have developed an understanding of how databases are structured, managed, and queried.

Working with MySQL and SQL has strengthened my ability to write queries, organize structured data, and understand how relational databases support real-world business applications.

This repository represents my continuous learning journey in SQL, MySQL, and database management.

## 13. Acknowledgement

I sincerely thank **Innomatics Research Labs**, my trainers, and mentors for providing the coaching, practical exercises, learning materials, and guidance that supported my SQL learning journey.

## 14. Connect With Me

- **GitHub:** [Bhuvaneshwari244](https://github.com/Bhuvaneshwari244)
- **Project Repository:** [Innomatics Research Labs – Coaching SQL Module](https://github.com/Bhuvaneshwari244/Innomatics_Research_Labs_Coaching_SQL_Module)
- **LinkedIn:** Add your LinkedIn profile URL

---

⭐ Thank you for visiting my repository!

**Learn | Query | Manage | Analyze** 🚀
