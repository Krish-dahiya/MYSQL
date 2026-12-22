<div align="center">

# 📚 SMART LIBRARY MANAGEMENT SYSTEM

### A Powerful SQL-Based Database Management Project

**Manage Books • Track Members • Monitor Transactions • Analyze Library Data**

<br>

![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge&logo=databricks&logoColor=white)
![Database](https://img.shields.io/badge/Database-Relational-green?style=for-the-badge)
![Status](https://img.shields.io/badge/Project-Completed-success?style=for-the-badge)

<br>

**A complete database solution designed to simplify and organize library operations using MySQL.**

</div>

---

## 📌 About The Project

The **Smart Library Management System** is a database management project developed using MySQL.

The main purpose of this project is to manage library information efficiently, including books, authors, members, and borrowing transactions.

This project demonstrates practical SQL concepts through real-world library operations.

### 🎯 Project Objectives

- Manage book and author information.
- Store and organize library member details.
- Track book borrowing and returning activities.
- Monitor available book copies.
- Calculate and manage library fines.
- Analyze library data using SQL queries.
- Perform database operations efficiently.

---

## 🏗️ Database Architecture

The project uses a relational database named `SmartLibraryDB`.

It contains four main tables:

| Table Name | Description |
|---|---|
| Authors | Stores author information |
| Books | Stores book details |
| Members | Stores library member information |
| Transactions | Stores borrowing and returning records |

### 📊 Database Architecture Diagram

```mermaid
flowchart TD
    A[SmartLibraryDB]

    A --> B[Authors]
    A --> C[Books]
    A --> D[Members]
    A --> E[Transactions]

    B --> C
    C --> E
    D --> E

    style A fill:#2563eb,color:#fff
    style B fill:#16a34a,color:#fff
    style C fill:#0891b2,color:#fff
    style D fill:#9333ea,color:#fff
    style E fill:#ea580c,color:#fff
```

---

## 🔗 Entity Relationship Diagram (ER Diagram)

The following diagram represents the logical relationships between the four database tables.

```mermaid
erDiagram

    AUTHORS ||--o{ BOOKS : writes
    BOOKS ||--o{ TRANSACTIONS : involved_in
    MEMBERS ||--o{ TRANSACTIONS : makes

    AUTHORS {
        INT author_id PK
        VARCHAR name
        VARCHAR email
    }

    BOOKS {
        INT book_id PK
        VARCHAR title
        INT author_id FK
        VARCHAR category
        VARCHAR isbn
        DATE published_date
        DECIMAL price
        INT available_copies
    }

    MEMBERS {
        INT member_id PK
        VARCHAR name
        VARCHAR email
        VARCHAR phone_number
        DATE membership_date
    }

    TRANSACTIONS {
        INT transaction_id PK
        INT member_id FK
        INT book_id FK
        DATE borrow_date
        DATE return_date
        DECIMAL fine_amount
    }
```

**Note:** The diagram shows the intended logical relationships. Add actual FOREIGN KEY constraints to your SQL table definitions to enforce these relationships in MySQL.

---

## ⚙️ Project Workflow

```mermaid
flowchart TD

    A([Start])
    B[Create Database]
    C[Create Tables]
    D[Insert Sample Data]
    E[Manage Books and Members]
    F[Borrow Book]
    G[Update Transactions]
    H[Return Book]
    I[Update Available Copies]
    J[Calculate Fines]
    K[Generate Reports]
    L([End])

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
    H --> I
    I --> J
    J --> K
    K --> L

    style A fill:#16a34a,color:#fff
    style L fill:#16a34a,color:#fff
    style F fill:#2563eb,color:#fff
    style H fill:#ea580c,color:#fff
    style K fill:#9333ea,color:#fff
```

---

## 🗂️ Database Tables

### 1. Authors Table

Stores information about book authors.

| Column | Data Type | Description |
|---|---|---|
| author_id | INT | Primary Key |
| name | VARCHAR(100) | Author Name |
| email | VARCHAR(100) | Author Email |

### 2. Books Table

Stores information about available library books.

| Column | Data Type | Description |
|---|---|---|
| book_id | INT | Primary Key |
| title | VARCHAR(150) | Book Title |
| author_id | INT | Author Reference |
| category | VARCHAR(50) | Book Category |
| isbn | VARCHAR(20) | ISBN Number |
| published_date | DATE | Publication Date |
| price | DECIMAL(10,2) | Book Price |
| available_copies | INT | Available Copies |

### 3. Members Table

Stores library member information.

| Column | Data Type | Description |
|---|---|---|
| member_id | INT | Primary Key |
| name | VARCHAR(100) | Member Name |
| email | VARCHAR(100) | Email Address |
| phone_number | VARCHAR(20) | Contact Number |
| membership_date | DATE | Joining Date |

### 4. Transactions Table

Stores book borrowing and returning records.

| Column | Data Type | Description |
|---|---|---|
| transaction_id | INT | Primary Key |
| member_id | INT | Member Reference |
| book_id | INT | Book Reference |
| borrow_date | DATE | Borrowing Date |
| return_date | DATE | Returning Date |
| fine_amount | DECIMAL(10,2) | Fine Amount |

---

## 💻 SQL Concepts Covered

This project demonstrates the following SQL concepts:

| No. | SQL Concept | Usage |
|---|---|---|
| 01 | CREATE DATABASE | Creating database |
| 02 | CREATE TABLE | Creating tables |
| 03 | INSERT | Inserting records |
| 04 | UPDATE | Updating records |
| 05 | DELETE | Deleting records |
| 06 | SELECT | Retrieving information |
| 07 | WHERE | Filtering records |
| 08 | HAVING | Filtering grouped data |
| 09 | LIMIT | Limiting results |
| 10 | AND, OR, NOT | Logical operations |
| 11 | ORDER BY | Sorting records |
| 12 | GROUP BY | Grouping records |
| 13 | Aggregate Functions | AVG, MAX, MIN, SUM, COUNT |
| 14 | PRIMARY KEY | Unique identification |
| 15 | FOREIGN KEY | Table relationships |
| 16 | INNER JOIN | Matching records |
| 17 | LEFT JOIN | Retrieving left table records |
| 18 | RIGHT JOIN | Retrieving right table records |
| 19 | UNION | Combining query results |
| 20 | Subqueries | Nested SQL queries |
| 21 | Date Functions | YEAR, DATEDIFF, CURDATE |
| 22 | String Functions | UPPER, TRIM |
| 23 | Window Functions | RANK, COUNT, AVG OVER |
| 24 | CASE Expressions | Conditional logic |

---

## 📈 Important SQL Operations

### 📚 Book Management

- Add new books.
- Update available book copies.
- Display all available books.
- Find books based on categories.
- Sort books according to their prices.

### 👥 Member Management

- Add new library members.
- Retrieve member information.
- Find members who have not borrowed books.
- Identify active and inactive members.

### 🔄 Transaction Management

- Record book borrowing activities.
- Track book return dates.
- Calculate borrowing duration.
- Monitor collected fines.

### 📊 Data Analysis

- Calculate average book prices.
- Find the highest and lowest book prices.
- Identify the most borrowed book.
- Calculate total fines collected.
- Rank books according to borrowing frequency.

---

## 🔍 Example SQL Queries

**1. Display all available books**

```sql
SELECT *
FROM Books
WHERE available_copies > 0;
```

**2. Find the most expensive book**

```sql
SELECT MAX(price) AS highest_book_price
FROM Books;
```

**3. Count books in each category**

```sql
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;
```

**4. Display books with author names**

```sql
SELECT b.book_id, b.title, a.name AS author_name
FROM Books AS b
INNER JOIN Authors AS a
ON b.author_id = a.author_id;
```

**5. Find the most borrowed book**

```sql
SELECT b.book_id, b.title,
COUNT(t.transaction_id) AS times_borrowed
FROM Books AS b
LEFT JOIN Transactions AS t
ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC
LIMIT 1;
```

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management System |
| SQL | Database Queries |
| MySQL Workbench | Writing and Executing Queries |
| GitHub | Project Storage and Documentation |
| Mermaid | Database and Workflow Diagrams |

---

## 🚀 How To Run This Project

Follow these steps to execute the project:

**Step 1:** Install MySQL Server or MySQL Workbench.

**Step 2:** Open MySQL Workbench.

**Step 3:** Create the database.

```sql
CREATE DATABASE SmartLibraryDB;

USE SmartLibraryDB;
```

**Step 4:** Create all four tables.

**Step 5:** Insert the sample records into the tables.

**Step 6:** Execute the SQL queries section by section.

**Step 7:** Verify the output using:

```sql
SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Transactions;
```

---

## ⚠️ Important Execution Notes

Before executing the complete SQL file, make these corrections:

1. Remove the extra comma after `available_copies INT` in the Books table.
2. Correct the missing closing quote in `'robert@gmail.com'`.
3. Insert sample records into the Members table before inserting transactions.
4. Correct transaction return dates that are earlier than their borrowing dates.
5. Add foreign key constraints if you want the database to enforce table relationships.

---

## 🌟 Key Features

- Relational database structure.
- Organized library information.
- Book availability tracking.
- Member record management.
- Borrowing and returning records.
- Fine management.
- Advanced SQL queries.
- Data filtering and sorting.
- Multiple types of JOIN operations.
- Subqueries and window functions.
- Conditional data analysis.

---

## 🎓 Learning Outcomes

Through this project, I gained practical knowledge of:

- Database creation and management.
- SQL query writing.
- Relational database concepts.
- Data manipulation operations.
- Advanced SQL functions.
- Working with multiple tables.
- Database relationships.
- Data analysis using SQL.

---

## 👨‍💻 Author

<div align="center">

### KRISH KUMAR PRAJAPAT

**Aspiring Data Scientist | SQL | Python | Data Analytics**

<br>

[![GitHub](https://img.shields.io/badge/GitHub-Krish--dahiya-black?style=for-the-badge&logo=github)](https://github.com/Krish-dahiya)

<br>

**Thank You For Visiting My Project!**

⭐ If you find this project useful, don't forget to star the repository.

</div>

---

<div align="center">

### 📚 SMART LIBRARY MANAGEMENT SYSTEM

**Designed & Developed Using MySQL**

*Learn • Practice • Build • Improve*

</div>
