				!!!!!!!!!!SMART LIBRARY MANAGEMENT SYSTEM!!!!!!!!!!

CREATE DATABASE SmartLibraryDB;
USE SmartLibraryDB;

-- 1. CREATE TABLES:-
 CREATE TABLE Authors (
  author_id INT PRIMARY KEY,
   name VARCHAR(100),
   email VARCHAR(100)
);
CREATE TABLE Books (
  book_id INT PRIMARY KEY, title VARCHAR(150) NOT NULL,
  author_id INT, category VARCHAR(50), isbn VARCHAR(20),
  published_date DATE, price DECIMAL(10,2), available_copies INT,
	FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);
CREATE TABLE Members (
  member_id INT PRIMARY KEY, name VARCHAR(100) NOT NULL,
  email VARCHAR(100), phone_number VARCHAR(20), membership_date DATE
);
CREATE TABLE Transactions (
  transaction_id INT PRIMARY KEY, member_id INT, book_id INT,
  borrow_date DATE NOT NULL, return_date DATE, fine_amount DECIMAL(10,2) DEFAULT 0,
	FOREIGN KEY (member_id) REFERENCES Members(member_id),
FOREIGN KEY (book_id) REFERENCES Books(book_id)
 );

-- 2. INSERT SAMPLE DATA:-
INSERT INTO Authors VALUES
(1,'R K Sharma','rk@gmail.com'),
(2,'Anita Verma','anita@gmail.com'),
(3,'James Clear','james@gmail.com'),
(4,'Robert Martin','robert@gmail.com'),
(5,'A P J Abdul Kalam','apj@gmail.com'),
(6,'  Chetan Bhagat  ','chetanbhagat@gmail.com');

INSERT INTO Books VALUES
(101,'Learn SQL',1,'Science','ISBN1001','2018-05-10',450,8),
(102,'Python Basics',2,'Technology','ISBN1002','2021-02-15',550,6),
(103,'Atomic Habits',3,'Self Help','ISBN1003','2018-10-16',650,5),
(104,'Clean Code',4,'Technology','ISBN1004','2008-08-01',800,4),
(105,'Wings of Fire',5,'Biography','ISBN1005','1999-01-01',300,10),
(106,'One Indian Girl',6,'Fiction','ISBN1006','2021-10-01',399,7),
(107,'Data Science Guide',2,'Science','ISBN1007','2023-04-12',700,0),
(108,'My Journey',5,'Biography','ISBN1008','2015-06-01',500,2);

INSERT INTO Transactions VALUES
(1,1,101,CURDATE()-INTERVAL 160 DAY,CURDATE()-INTERVAL 150 DAY,0),
(2,1,102,CURDATE()-INTERVAL 100 DAY,CURDATE()-INTERVAL 90 DAY,20),
(3,1,103,CURDATE()-INTERVAL 20 DAY,CURDATE()-INTERVAL 160 DAY,0),
(4,2,101,CURDATE()-INTERVAL 130 DAY,CURDATE()-INTERVAL 120 DAY,0),
(5,2,104,CURDATE()-INTERVAL 15 DAY,CURDATE()-INTERVAL 360 DAY,0),
(6,3,103,CURDATE()-INTERVAL 70 DAY,CURDATE()-INTERVAL 60 DAY,10),
(7,3,107,CURDATE()-INTERVAL 10 DAY,CURDATE()-INTERVAL 180 DAY,0),
(8,4,101,CURDATE()-INTERVAL 45 DAY,CURDATE()-INTERVAL 135 DAY,0),
(9,4,106,CURDATE()-INTERVAL 250 DAY,CURDATE()-INTERVAL 240 DAY,0),
(10,5,105,CURDATE()-INTERVAL 250 DAY,CURDATE()-INTERVAL 240 DAY,0),
(11,5,102,CURDATE()-INTERVAL 30 DAY,CURDATE()-INTERVAL 20 DAY,15),
(12,7,103,CURDATE()-INTERVAL 200 DAY,CURDATE()-INTERVAL 190 DAY,0),
(13,7,101,CURDATE()-INTERVAL 25 DAY,CURDATE()-INTERVAL 15 DAY,0),
(14,8,108,CURDATE()-INTERVAL 500 DAY,CURDATE()-INTERVAL 490 DAY,5);

-- ####QUESTIONS STARTING:-#####

-- #inserting data into authors,books and members:-

(-- 3. CRUD OPERATIONS)

INSERT INTO Authors VALUES (7,'Meera Joshi','meera@gmail.com');
INSERT INTO Books VALUES (109,'SQL Made Easy',7,'Technology','ISBN1009','2024-01-10',475,4);
INSERT INTO Members VALUES (9,'Riya Patel','riya@gmail.com','9876543218',CURDATE());
INSERT INTO Transactions VALUES (15,9,109,CURDATE(),NULL,0);


UPDATE Books SET available_copies=available_copies-1
WHERE book_id=109 AND available_copies>0;
UPDATE Transactions SET return_date=CURDATE() WHERE transaction_id=15;
UPDATE Books SET available_copies=available_copies+1 WHERE book_id=109;

DELETE FROM Members
WHERE NOT EXISTS (
    SELECT 1
    FROM Transactions
    WHERE Transactions.member_id = Members.member_id
    AND borrow_date >= CURDATE() - INTERVAL 1 YEAR
);

SELECT * FROM Books;
SELECT * FROM Books WHERE available_copies > 0;


-- 4. WHERE, HAVING AND LIMIT:-

SELECT * FROM Books WHERE published_date > '2015-12-31';
SELECT * FROM Books ORDER BY price DESC LIMIT 5;
SELECT * FROM Members WHERE membership_date < '2022-01-01';
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category
HAVING COUNT(*) > 1;



-- 5. AND, OR, NOT OPERATORS:-

SELECT * FROM Books
WHERE category = 'Science' AND price < 500;

SELECT * FROM Books
WHERE NOT available_copies > 0;

SELECT m.member_id, m.name, m.membership_date,
       COUNT(t.transaction_id) AS books_borrowed
FROM Members AS m
LEFT JOIN Transactions AS t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name, m.membership_date
HAVING m.membership_date > '2020-12-31'
    OR COUNT(t.transaction_id) > 3;


-- 6. ORDER BY AND GROUP BY:-
SELECT * FROM Books ORDER BY title ASC;

SELECT m.member_id, m.name, COUNT(t.transaction_id) AS borrowed_count
FROM Members AS m
LEFT JOIN Transactions AS t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name
ORDER BY borrowed_count DESC;

SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;


-- 7. AGGREGATE FUNCTIONS22888
-- #####Average, maximum and minimum book prices.####

SELECT AVG(price) AS average_book_price FROM Books;
SELECT MAX(price) AS highest_book_price FROM Books;
SELECT MIN(price) AS lowest_book_price FROM Books;

SELECT b.book_id, b.title, COUNT(t.transaction_id) AS times_borrowed
FROM Books AS b
LEFT JOIN Transactions AS t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC
LIMIT 1;

SELECT SUM(fine_amount) AS total_fines_collected
FROM Transactions;

-- 8. PRIMARY KEY AND FOREIGN KEY RELATIONSHIPS:-

SELECT b.book_id, b.title, a.name AS author_name
FROM Books AS b
INNER JOIN Authors AS a ON b.author_id = a.author_id;

-- 9. JOINS:-

SELECT b.book_id, b.title, a.name AS author_name
FROM Books AS b
INNER JOIN Authors AS a ON b.author_id = a.author_id;

SELECT m.member_id, m.name, t.book_id, b.title, t.borrow_date
FROM Members AS m
LEFT JOIN Transactions AS t ON m.member_id = t.member_id
LEFT JOIN Books AS b ON t.book_id = b.book_id;

SELECT b.book_id, b.title
FROM Transactions AS t
RIGHT JOIN Books AS b ON t.book_id = b.book_id
WHERE t.transaction_id IS NULL;


SELECT m.member_id, m.name, t.transaction_id, t.book_id
FROM Members AS m
LEFT JOIN Transactions AS t ON m.member_id = t.member_id
UNION
SELECT m.member_id, m.name, t.transaction_id, t.book_id
FROM Members AS m
RIGHT JOIN Transactions AS t ON m.member_id = t.member_id;

-- 10. SUBQUERIES

SELECT * FROM Books
WHERE book_id IN (
    SELECT DISTINCT t.book_id
    FROM Transactions AS t
    JOIN Members AS m ON t.member_id = m.member_id
    WHERE m.membership_date >= '2023-01-01'
);


SELECT * FROM Books
WHERE book_id = (
    SELECT book_id
    FROM Transactions
    GROUP BY book_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

SELECT * FROM Members
WHERE member_id NOT IN (
    SELECT member_id FROM Transactions
);


-- 11. DATE AND TIME FUNCTIONS


SELECT YEAR(published_date) AS publication_year,
       COUNT(*) AS total_books
FROM Books
GROUP BY YEAR(published_date)
ORDER BY publication_year;


SELECT transaction_id, borrow_date, return_date,
       DATEDIFF(return_date, borrow_date) AS days_taken,
       fine_amount
FROM Transactions;


SELECT transaction_id,
       DATE_FORMAT(borrow_date, '%d-%m-%Y') AS formatted_borrow_date
FROM Transactions;




-- 12. STRING FUNCTIONS:-


UPDATE Books SET title = UPPER(title);
SELECT book_id, title FROM Books;


UPDATE Authors SET name = TRIM(name);
SELECT author_id, name FROM Authors;


UPDATE Authors
SET email = 'Not Provided'
WHERE email IS NULL OR TRIM(email) = '';


SELECT author_id, name, email FROM Authors;

-- 13. WINDOW FUNCTIONS

SELECT book_id, COUNT(*) AS total,
RANK() OVER(ORDER BY COUNT(*) DESC) AS ranking
FROM Transactions
GROUP BY book_id;


SELECT member_id, borrow_date,
COUNT(*) OVER(PARTITION BY member_id ORDER BY borrow_date) AS total
FROM Transactions;


SELECT month, total,
AVG(total) OVER(ORDER BY month ROWS 2 PRECEDING) AS average
FROM (
    SELECT MONTH(borrow_date) AS month, COUNT(*) AS total
    FROM Transactions
    GROUP BY MONTH(borrow_date)
) AS T;


-- 14. CASE EXPRESSIONS

SELECT m.member_id, m.name,
       CASE
           WHEN EXISTS (
               SELECT 1
               FROM Transactions AS t
               WHERE t.member_id = m.member_id
                 AND t.borrow_date >= CURDATE() - INTERVAL 6 MONTH
           ) THEN 'Active'
           ELSE 'Inactive'
       END AS Membership_Status
FROM Members AS m;

-- Categorize books by publication date.

SELECT book_id, title, published_date,
       CASE
           WHEN published_date > '2020-12-31' THEN 'New Arrival'
           WHEN published_date < '2000-01-01' THEN 'Classic'
           ELSE 'Regular'
       END AS book_type
FROM Books;


-- ###FINAL CHECK####

SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Transactions;

				












