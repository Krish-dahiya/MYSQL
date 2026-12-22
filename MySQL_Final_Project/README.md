<div align="center">

# 🎓 University Student & Course Management System

### MySQL Programming — Final Project

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Project](https://img.shields.io/badge/Project-Final%20Year%2FAssignment-success)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

**A relational database project to manage students, courses, instructors, departments, and enrollments.**

</div>

---

## 📌 About the Project

The **University Student & Course Management System** is developed using MySQL. It stores university-related information in five connected tables and uses SQL queries to insert, update, delete, and retrieve records.

This project demonstrates beginner-to-intermediate SQL programming, including CRUD operations, filtering, aggregate functions, grouping, joins, subqueries, date functions, string functions, conditional statements, and window functions.

## 🎯 Project Objectives

- Organize student, course, instructor, and department information.
- Record which students are enrolled in which courses.
- Retrieve information from one or more related tables.
- Practise SQL commands and database relationships.
- Generate useful summaries using aggregate functions.

## 🧰 Technologies & Tools

| Tool | Use |
|---|---|
| MySQL 8.0+ | Create and manage the database |
| SQL | Define tables and query data |
| MySQL Workbench / phpMyAdmin | Run SQL statements and view results |
| GitHub | Store and share the project |
| Mermaid | Render the relationship diagram in GitHub |

## 🗃️ Database Tables

| Table | Purpose | Primary Key |
|---|---|---|
| `Students` | Student personal and enrollment details | `StudentID` |
| `Courses` | Course name, department, and credits | `CourseID` |
| `Instructors` | Instructor details and salary | `InstructorID` |
| `Enrollments` | Connects students with courses | `EnrollmentID` |
| `Departments` | Department names | `DepartmentID` |

### Table Structure

<details>
<summary><strong>1. Students</strong></summary>

| Column | Data Type | Description |
|---|---|---|
| StudentID | INT | Primary key |
| FirstName | VARCHAR(50) | Student first name |
| LastName | VARCHAR(50) | Student last name |
| Email | VARCHAR(100) | Student email |
| BirthDate | DATE | Date of birth |
| EnrollmentDate | DATE | University enrollment date |

</details>

<details>
<summary><strong>2. Courses</strong></summary>

| Column | Data Type | Description |
|---|---|---|
| CourseID | INT | Primary key |
| CourseName | VARCHAR(100) | Course title |
| DepartmentID | INT | References Departments |
| Credits | INT | Course credits |

</details>

<details>
<summary><strong>3. Instructors</strong></summary>

| Column | Data Type | Description |
|---|---|---|
| InstructorID | INT | Primary key |
| FirstName | VARCHAR(50) | Instructor first name |
| LastName | VARCHAR(50) | Instructor last name |
| Email | VARCHAR(100) | Instructor email |
| DepartmentID | INT | References Departments |
| Salary | DECIMAL(10,2) | Instructor salary |

</details>

<details>
<summary><strong>4. Enrollments</strong></summary>

| Column | Data Type | Description |
|---|---|---|
| EnrollmentID | INT | Primary key |
| StudentID | INT | References Students |
| CourseID | INT | References Courses |
| EnrollmentDate | DATE | Course enrollment date |

</details>

<details>
<summary><strong>5. Departments</strong></summary>

| Column | Data Type | Description |
|---|---|---|
| DepartmentID | INT | Primary key |
| DepartmentName | VARCHAR(100) | Department name |

</details>

## 🧩 Entity Relationship Diagram (ERD)

The ER diagram shows how the five tables are connected.

![University database ER diagram](assets/erd.png)

### Relationship Summary

| Parent Table | Related Table | Relationship |
|---|---|---|
| Departments | Courses | One-to-Many |
| Departments | Instructors | One-to-Many |
| Students | Enrollments | One-to-Many |
| Courses | Enrollments | One-to-Many |

A student can enrol in many courses, and a course can contain many students. The `Enrollments` table connects the two.

## 🧠 SQL Concepts Demonstrated

| Category | SQL Concepts |
|---|---|
| Database and tables | `CREATE DATABASE`, `CREATE TABLE` |
| Data manipulation | `INSERT`, `UPDATE`, `DELETE` |
| Data retrieval | `SELECT`, `DISTINCT`, `WHERE`, `IN`, `LIMIT` |
| Grouping | `GROUP BY`, `HAVING` |
| Aggregate functions | `COUNT()`, `AVG()`, `MAX()`, `SUM()` |
| Joins | `INNER JOIN`, `LEFT JOIN` |
| Advanced retrieval | Subqueries |
| Date functions | `YEAR()`, `TIMESTAMPDIFF()`, `CURDATE()` |
| String functions | `CONCAT()` |
| Conditional logic | `CASE` |
| Window functions | `SUM() OVER()` |
| Database relationships | Primary keys and foreign keys |

## 🔎 Queries Included

1. Insert, display, update, and delete student records.
2. Find students enrolled after 2022.
3. Find courses offered by the Mathematics department.
4. Count students in each course where the count is greater than 5.
5. Find students enrolled in both SQL and Data Structures.
6. Find students enrolled in either of those courses.
7. Calculate the average credits of all courses.
8. Find the maximum instructor salary in Computer Science.
9. Count enrolled students in each department.
10. Display students with their course names using `INNER JOIN`.
11. Display all students, including those without enrollments, using `LEFT JOIN`.
12. Find students in courses with more than 5 students using a subquery.
13. Extract the enrollment year.
14. Combine instructor first and last names.
15. Calculate a running total of students by course.
16. Classify students as Senior or Junior using `CASE`.

## ▶️ How to Run

1. Download `University_Student_Course_Management.sql`.
2. Open MySQL Workbench or phpMyAdmin.
3. Connect to your MySQL server.
4. Open the downloaded `.sql` file.
5. Execute the complete script.
6. Check the output grids and run individual queries again when needed.

The SQL script creates a database named `UniversityDB`, creates all five tables, inserts sample data, and runs the project queries.

## 📁 Repository Structure

```text
University_Student_Course_Management/
│
├── README.md
├── University_Student_Course_Management.sql
└── assets/
    └── erd.png
```

## 📸 Screenshots

After running the SQL file, add your real MySQL output screenshots inside an `assets/screenshots/` folder. Then display them here by adding image paths, for example:

```markdown
![Students table output](assets/screenshots/students.png)
![Courses table output](assets/screenshots/courses.png)
![Join query output](assets/screenshots/join-output.png)
```

**Important:** These are example image paths. Upload screenshots with the same names, or change the paths to match your actual filenames. GitHub cannot display screenshots that have not been uploaded.

## 🚀 Future Improvements

- Add more student, course, and enrollment records.
- Add views for frequently used reports.
- Add indexes for frequently searched columns.
- Add an instructor-course assignment table.
- Create reports for department-wise enrollment.

## 👨‍💻 Author

**Krish Kumar Prajapat**

GitHub: [@Krish-dahiya](https://github.com/Krish-dahiya)

---


## 🎥 Project Presentation Video

<div align="center">

  <h3>✨ Watch My Project Presentation ✨</h3>

  <a href="https://drive.google.com/file/d/1SGNXi2jHhn491CgvZC3aSEW-ybtG4NQB/view?usp=sharing" target="_blank">
    <img src="https://img.shields.io/badge/▶%20WATCH%20PRESENTATION-Click%20Here-8A2BE2?style=for-the-badge&logo=google-drive&logoColor=white" alt="Watch Presentation Video"/>
  </a>

  <br><br>

  <p>🚀 Click the button above to watch my complete project presentation.</p>

</div>

<div align="center">

**⭐ Thank you for visiting my MySQL Final Project! ⭐**

</div>
