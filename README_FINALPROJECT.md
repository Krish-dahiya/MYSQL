# 🎓 University Student & Course Management System

### MySQL Programming --- Final Project

```{=html}
<p align="center">
```
`<img src="https://img.shields.io/badge/Database-MySQL%208.0-blue?logo=mysql&logoColor=white" alt="MySQL 8.0">`{=html}
`<img src="https://img.shields.io/badge/Language-SQL-orange" alt="SQL">`{=html}
`<img src="https://img.shields.io/badge/Project-Final%20Project-success" alt="Final Project">`{=html}
`<img src="https://img.shields.io/badge/Status-Completed-brightgreen" alt="Completed">`{=html}
```{=html}
</p>
```
## 📌 Project Overview

The **University Student & Course Management System** is a database
project developed using **MySQL**. It stores and manages information
about students, courses, instructors, departments, and student
enrollments.

The project demonstrates important SQL concepts, including database
table creation, data insertion, CRUD operations, filtering, grouping,
aggregate functions, joins, subqueries, string and date functions,
`CASE` statements, and window functions.

## 🎯 Objectives

-   Store student, course, instructor, and department information.
-   Manage student registrations in different courses.
-   Retrieve useful information using SQL queries.
-   Understand relationships between multiple tables.
-   Practise basic and advanced MySQL programming concepts.

## 🧰 Technologies Used

  Tool / Technology              Purpose
  ------------------------------ ---------------------------------------
  MySQL 8.0                      Database management system
  SQL                            Creating, managing, and querying data
  MySQL Workbench / phpMyAdmin   Writing and executing SQL queries
  GitHub                         Project hosting and version control
  Mermaid                        Database relationship diagram

## 🗂️ Database Tables

The project contains **5 main tables**:

  -----------------------------------------------------------------------
  Table Name              Purpose                 Important Columns
  ----------------------- ----------------------- -----------------------
  `Students`              Stores student details  StudentID, FirstName,
                                                  LastName, Email,
                                                  BirthDate,
                                                  EnrollmentDate

  `Courses`               Stores course           CourseID, CourseName,
                          information             DepartmentID, Credits

  `Instructors`           Stores instructor       InstructorID,
                          details                 FirstName, LastName,
                                                  Email, DepartmentID,
                                                  Salary

  `Enrollments`           Stores student-course   EnrollmentID,
                          registrations           StudentID, CourseID,
                                                  EnrollmentDate

  `Departments`           Stores department       DepartmentID,
                          information             DepartmentName
  -----------------------------------------------------------------------

## 🧩 Entity Relationship Diagram (ERD)

The diagram below shows the intended relationships between the five
tables.

``` mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    DEPARTMENTS ||--o{ INSTRUCTORS : has
    STUDENTS ||--o{ ENROLLMENTS : registers
    COURSES ||--o{ ENROLLMENTS : includes

    STUDENTS {
        INT StudentID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Email
        DATE BirthDate
        DATE EnrollmentDate
    }

    COURSES {
        INT CourseID PK
        VARCHAR CourseName
        INT DepartmentID FK
        INT Credits
    }

    INSTRUCTORS {
        INT InstructorID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Email
        INT DepartmentID FK
        DECIMAL Salary
    }

    ENROLLMENTS {
        INT EnrollmentID PK
        INT StudentID FK
        INT CourseID FK
        DATE EnrollmentDate
    }

    DEPARTMENTS {
        INT DepartmentID PK
        VARCHAR DepartmentName
    }
```

> **Note:** The ERD represents the logical relationships used by the
> queries. The SQL supplied for this project does not yet declare
> foreign-key constraints. You can add those constraints to enforce the
> relationships in MySQL.

## 🔗 Table Relationship Summary

  Parent Table   Child Table   Relationship
  -------------- ------------- --------------
  Departments    Courses       One-to-Many
  Departments    Instructors   One-to-Many
  Students       Enrollments   One-to-Many
  Courses        Enrollments   One-to-Many

A student can enrol in multiple courses, and a course can have multiple
students. The `Enrollments` table connects `Students` and `Courses`.

## ⚙️ SQL Concepts Covered

### 1. Database Design

-   `CREATE TABLE`
-   Primary keys
-   Data types such as `INT`, `VARCHAR`, `DATE`, and `DECIMAL`

### 2. CRUD Operations

-   **Create:** `INSERT INTO`
-   **Read:** `SELECT`
-   **Update:** `UPDATE`
-   **Delete:** `DELETE`

### 3. Filtering and Sorting

-   `WHERE`
-   `IN`
-   `LIMIT`

### 4. Aggregate and Grouping Functions

-   `COUNT()`
-   `AVG()`
-   `MAX()`
-   `SUM()`
-   `GROUP BY`
-   `HAVING`

### 5. Joins

-   `INNER JOIN`
-   `LEFT JOIN`

### 6. Advanced SQL

-   Subqueries
-   `DISTINCT`
-   `CASE`
-   `TIMESTAMPDIFF()`
-   `YEAR()`
-   `CONCAT()`
-   Window function: `SUM() OVER()`

## 🔍 Main Project Queries

  ------------------------------------------------------------------------
                           No. Query / Operation     SQL Concept
  ---------------------------- --------------------- ---------------------
                             1 Insert a new student  INSERT

                             2 Display all students  SELECT

                             3 Update a student's    UPDATE
                               email                 

                             4 Delete a student      DELETE
                               record                

                             5 Find students         WHERE
                               enrolled after 2022   

                             6 Find Mathematics      WHERE, LIMIT
                               department courses    

                             7 Count students in     GROUP BY, HAVING
                               each course where     
                               count is above 5      

                             8 Find students         JOIN, GROUP BY,
                               enrolled in both      HAVING
                               selected courses      

                             9 Find students         IN, DISTINCT
                               enrolled in either    
                               selected course       

                            10 Calculate average     AVG
                               course credits        

                            11 Find maximum          MAX
                               instructor salary in  
                               Computer Science      

                            12 Count students in     JOIN, COUNT, GROUP BY
                               each department       

                            13 Display students with INNER JOIN
                               their courses         

                            14 Display all students, LEFT JOIN
                               including those       
                               without a course      

                            15 Find students in      Subquery
                               courses with more     
                               than 10 students      

                            16 Extract the           YEAR
                               enrollment year       

                            17 Combine instructor    CONCAT
                               first and last names  

                            18 Calculate running     Window Function
                               student totals by     
                               course                

                            19 Label students as     CASE
                               Senior or Junior      
  ------------------------------------------------------------------------

## 📊 Sample Data Included

The supplied SQL script inserts sample records into all five tables:

-   **Students:** 2 records
-   **Courses:** 2 records
-   **Instructors:** 2 records
-   **Enrollments:** 2 records
-   **Departments:** 2 records

You can insert more records to test the queries that use
`HAVING COUNT(...) > 5` and `HAVING COUNT(...) > 10`. With only two
enrollment records, those queries will return no rows.

## ▶️ How to Run the Project

1.  Install and open MySQL Workbench, phpMyAdmin, or another MySQL
    client.
2.  Connect to your MySQL server.
3.  Create or select the database in which you want to run the project.
4.  Execute the five `CREATE TABLE` statements.
5.  Execute the `INSERT INTO` statements to add sample data.
6.  Run the CRUD and retrieval queries one by one.
7.  View the output in the result grid.

## ⚠️ Important Correction Before Execution

In the original `Courses` insert statement, the column list says
`Department`, but the table defines the column as `DepartmentID`.

**Incorrect:**

``` sql
INSERT INTO Courses (CourseID, CourseName, Department, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);
```

**Correct:**

``` sql
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);
```

Use `DepartmentID` so the insert statement matches the table structure.

## 💡 Learning Outcomes

By completing this project, I practised:

-   Designing a relational database with multiple tables.
-   Inserting, updating, deleting, and retrieving records.
-   Using joins to combine information from related tables.
-   Applying aggregate functions and grouping.
-   Writing subqueries for more advanced data retrieval.
-   Using date, string, conditional, and window functions.

## 🚀 Future Improvements

-   Add foreign-key constraints to enforce table relationships.
-   Add more students, courses, and enrollment records.
-   Add an instructor-course assignment table if instructors need to be
    linked directly to courses.
-   Create views for commonly used reports.
-   Add indexes to columns frequently used in joins and searches.

## 👨‍💻 Author

**Krish Kumar Prajapat**\
GitHub: [@Krish-dahiya](https://github.com/Krish-dahiya)

------------------------------------------------------------------------

```{=html}
<p align="center">
```
⭐ Thank you for checking out my MySQL Final Project! ⭐
```{=html}
</p>
```
