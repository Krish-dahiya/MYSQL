-- ==========================================================
-- UNIVERSITY STUDENT & COURSE MANAGEMENT SYSTEM
-- MySQL 8.0+ | Final Project
-- ==========================================================

CREATE DATABASE IF NOT EXISTS UniversityDB;
USE UniversityDB;

-- Drop tables in child-to-parent order so the script can be rerun.
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Instructors;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Departments;

-- 1. Departments
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

-- 2. Students
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);

-- 3. Courses
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    CONSTRAINT fk_courses_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 4. Instructors
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    Salary DECIMAL(10,2),
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 5. Enrollments
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- Sample departments
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

-- Sample students
INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1, 'John',  'Doe',   'john.doe@email.com',   '2000-01-15', '2022-08-01'),
(2, 'Jane',  'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Ali',   'Khan',  'ali.khan@email.com',   '2001-03-10', '2023-08-01'),
(4, 'Sara',  'Patel', 'sara.patel@email.com', '2002-07-19', '2023-08-01'),
(5, 'David', 'Roy',   'david.roy@email.com',  '2000-11-02', '2020-08-01'),
(6, 'Mia',   'Shah',  'mia.shah@email.com',   '2001-09-12', '2024-08-01');

-- Sample courses
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures',     1, 4),
(103, 'Applied Mathematics', 2, 3);

-- Sample instructors
INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 80000.00),
(2, 'Bob',   'Lee',     'bob.lee@univ.com',       2, 75000.00);

-- Sample enrollments: enough rows to demonstrate HAVING > 5 and > 10.
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 101, '2021-08-01'),
(3, 3, 101, '2023-08-01'),
(4, 4, 101, '2023-08-01'),
(5, 5, 101, '2020-08-01'),
(6, 6, 101, '2024-08-01'),
(7, 1, 102, '2022-08-01'),
(8, 2, 102, '2021-08-01'),
(9, 3, 102, '2023-08-01'),
(10, 4, 102, '2023-08-01'),
(11, 5, 102, '2020-08-01'),
(12, 1, 103, '2022-08-01'),
(13, 2, 103, '2021-08-01');

-- ==========================================================
-- CRUD OPERATIONS
-- ==========================================================

-- INSERT
INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES (7, 'Riya', 'Mehta', 'riya.mehta@email.com', '2002-02-14', '2025-08-01');

-- READ
SELECT * FROM Students;

-- UPDATE
UPDATE Students
SET Email = 'riya.updated@email.com'
WHERE StudentID = 7;

-- DELETE
DELETE FROM Students
WHERE StudentID = 7;

-- ==========================================================
-- PROJECT QUERIES
-- ==========================================================

-- 1. Students enrolled after 2022
SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';

-- 2. Courses offered by the Mathematics department (maximum 5)
SELECT c.*
FROM Courses AS c
JOIN Departments AS d ON d.DepartmentID = c.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- 3. Number of students in each course where count is more than 5
SELECT CourseID, COUNT(DISTINCT StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(DISTINCT StudentID) > 5;

-- 4. Students enrolled in BOTH SQL and Data Structures
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e ON e.StudentID = s.StudentID
WHERE e.CourseID IN (101, 102)
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT e.CourseID) = 2;

-- 5. Students enrolled in EITHER SQL OR Data Structures
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e ON e.StudentID = s.StudentID
WHERE e.CourseID IN (101, 102);

-- 6. Average credits of all courses
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- 7. Maximum instructor salary in Computer Science
SELECT MAX(i.Salary) AS MaxSalary
FROM Instructors AS i
JOIN Departments AS d ON d.DepartmentID = i.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- 8. Count students enrolled in each department
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments AS d
JOIN Courses AS c ON c.DepartmentID = d.DepartmentID
JOIN Enrollments AS e ON e.CourseID = c.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- 9. INNER JOIN: students and their courses
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students AS s
INNER JOIN Enrollments AS e ON e.StudentID = s.StudentID
INNER JOIN Courses AS c ON c.CourseID = e.CourseID;

-- 10. LEFT JOIN: all students, including students without enrollments
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students AS s
LEFT JOIN Enrollments AS e ON e.StudentID = s.StudentID
LEFT JOIN Courses AS c ON c.CourseID = e.CourseID;

-- 11. Subquery: students in courses with more than 5 students
SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(DISTINCT StudentID) > 5
    )
);

-- 12. Extract year from EnrollmentDate
SELECT StudentID, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 13. Concatenate instructor first and last name
SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- 14. Running total of enrolled students by course
SELECT
    CourseID,
    COUNT(DISTINCT StudentID) AS TotalStudents,
    SUM(COUNT(DISTINCT StudentID)) OVER (ORDER BY CourseID) AS RunningTotal
FROM Enrollments
GROUP BY CourseID;

-- 15. Label students as Senior or Junior based on years since enrollment
SELECT
    StudentID,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Students;

-- Helpful checks
SHOW TABLES;
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
