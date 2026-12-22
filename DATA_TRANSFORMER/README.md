<div align="center">

# 🔄 DataTransformer
### MySQL Data Transformation & Analysis Project

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Database](https://img.shields.io/badge/Database-DataTransformer-blue)
![Project](https://img.shields.io/badge/Type-MySQL%20Project-success)

**A practical SQL project demonstrating joins, subqueries, data transformation, date functions, string functions, window functions, and conditional logic.**

</div>

---

## 🎬 Project in Motion

![Animated SQL data flow](assets/sql-data-flow.gif)

## 📌 About the Project

**DataTransformer** is a MySQL project that stores customer, order, and employee information and demonstrates how SQL can combine, transform, and analyse data.

It contains three tables — `Customers`, `Orders`, and `Employees` — and 17 practical SQL queries. The queries demonstrate different ways to retrieve related records, calculate values, format data, and categorize results.

## 🎯 Objectives

- Understand relationships between customers and their orders.
- Retrieve matching and non-matching records using different JOIN types.
- Use subqueries to compare values with averages.
- Extract and format dates.
- Clean and transform text values.
- Calculate running totals and ranks with window functions.
- Categorize order amounts and employee salaries using `CASE`.

## 🧰 Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL 8.0+ | Database engine |
| SQL | Database creation and queries |
| MySQL Workbench / phpMyAdmin | Execute SQL and inspect results |
| GitHub | Project version control and documentation |
| Mermaid | GitHub-rendered database diagram |

## 🗂️ Database Overview

This project contains **3 tables**:

| Table | Description | Primary Key |
|---|---|---|
| `Customers` | Customer details and registration date | `CustomerID` |
| `Orders` | Customer orders, dates, and amounts | `OrderID` |
| `Employees` | Employee details, department, hire date, and salary | `EmployeeID` |

### 1. Customers

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT | Primary key |
| FirstName | VARCHAR(50) | Customer first name |
| LastName | VARCHAR(50) | Customer last name |
| Email | VARCHAR(100) | Customer email |
| RegistrationDate | DATE | Registration date |

### 2. Orders

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT | Primary key |
| CustomerID | INT | Foreign key referencing Customers |
| OrderDate | DATE | Date of order |
| TotalAmount | DECIMAL(10,2) | Total order amount |

### 3. Employees

| Column | Data Type | Description |
|---|---|---|
| EmployeeID | INT | Primary key |
| FirstName | VARCHAR(50) | Employee first name |
| LastName | VARCHAR(50) | Employee last name |
| Department | VARCHAR(50) | Employee department |
| HireDate | DATE | Date hired |
| Salary | DECIMAL(10,2) | Employee salary |

## 🧩 Entity Relationship Diagram

![DataTransformer database ER diagram](assets/database-erd.png)

### Mermaid Diagram

GitHub supports Mermaid diagrams in Markdown. This is a second, editable representation of the relationship:

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CUSTOMERS {
        INT CustomerID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Email
        DATE RegistrationDate
    }
    ORDERS {
        INT OrderID PK
        INT CustomerID FK
        DATE OrderDate
        DECIMAL TotalAmount
    }
    EMPLOYEES {
        INT EmployeeID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Department
        DATE HireDate
        DECIMAL Salary
    }
```

**Relationship:** One customer can place many orders. Each order belongs to one customer. `Employees` is independent in the supplied database design; no employee relationship is defined.

## 🔍 SQL Topics Covered

| No. | Topic | SQL Feature |
|---:|---|---|
| 1 | Inner Join | `INNER JOIN` |
| 2 | Left Join | `LEFT JOIN` |
| 3 | Right Join | `RIGHT JOIN` |
| 4 | Full Outer Join equivalent | `LEFT JOIN`, `RIGHT JOIN`, `UNION` |
| 5 | Customer subquery | Nested subquery, `AVG()` |
| 6 | Employee salary subquery | Subquery, `AVG()` |
| 7 | Extract year and month | `YEAR()`, `MONTH()` |
| 8 | Date difference | `DATEDIFF()`, `CURDATE()` |
| 9 | Format date | `DATE_FORMAT()` |
| 10 | Combine names | `CONCAT()` |
| 11 | Replace text | `REPLACE()` |
| 12 | Change letter case | `UPPER()`, `LOWER()` |
| 13 | Clean email spaces | `TRIM()` |
| 14 | Running total | `SUM() OVER()` |
| 15 | Rank orders | `RANK() OVER()` |
| 16 | Order discount category | `CASE` |
| 17 | Employee salary category | `CASE` |

## 🧪 Query Guide

<details>
<summary><strong>01 — INNER JOIN</strong></summary>

Returns only customers who have matching orders.

</details>

<details>
<summary><strong>02 — LEFT JOIN</strong></summary>

Returns all customers, including customers who do not have an order. Their order columns appear as `NULL`.

</details>

<details>
<summary><strong>03 — RIGHT JOIN</strong></summary>

Returns all orders and their matching customer details.

</details>

<details>
<summary><strong>04 — FULL OUTER JOIN equivalent</strong></summary>

MySQL does not directly support `FULL OUTER JOIN`. The project combines a `LEFT JOIN` and a `RIGHT JOIN` using `UNION`.

</details>

<details>
<summary><strong>05–06 — Subqueries</strong></summary>

Find customers with an order above the average order amount and employees whose salary is above the average salary.

</details>

<details>
<summary><strong>07–09 — Date functions</strong></summary>

Extract year/month, calculate days since an order, and format dates as day-month-year.

</details>

<details>
<summary><strong>10–13 — String functions</strong></summary>

Combine names, replace a displayed name, change letter case, and trim extra spaces from email values.

</details>

<details>
<summary><strong>14–15 — Window functions</strong></summary>

Calculate a running total and rank orders from highest amount to lowest amount.

</details>

<details>
<summary><strong>16–17 — CASE expressions</strong></summary>

Assign discount labels to orders and High/Medium/Low categories to employee salaries.

</details>

## ▶️ How to Run the Project

1. Download `DataTransformer.sql` from this repository.
2. Open MySQL Workbench or phpMyAdmin.
3. Connect to your MySQL server.
4. Open the SQL file.
5. Execute the complete script.
6. Check the result grids for each query.

The script creates the `DataTransformer` database, creates all three tables, inserts sample records, and runs the 17 queries.

## 📊 Sample Data

The included SQL script has:

| Table | Sample Records |
|---|---:|
| Customers | 3 |
| Orders | 4 |
| Employees | 4 |

A customer without an order is included so the `LEFT JOIN` and `FULL OUTER JOIN` equivalent can demonstrate an unmatched customer. The order amounts include values in different discount categories.

## 📸 Output Screenshots

To show real query results, upload screenshots from MySQL Workbench into `assets/screenshots/`. Then use Markdown image references like:

```markdown
![INNER JOIN output](assets/screenshots/inner-join.png)
![LEFT JOIN output](assets/screenshots/left-join.png)
![Window function output](assets/screenshots/window-functions.png)
```

These are example paths. The screenshots will display only after you upload image files with those exact names, or update the paths to match your filenames.

## 📁 Repository Structure

```text
DataTransformer/
│
├── README.md
├── DataTransformer.sql
└── assets/
    ├── database-erd.png
    └── sql-data-flow.gif
```

## 💡 Important MySQL Notes

- **FULL OUTER JOIN:** MySQL does not provide a direct `FULL OUTER JOIN` syntax. This project uses `LEFT JOIN UNION RIGHT JOIN` as an equivalent for the shown tables.
- **REPLACE():** The query changes the returned text only; it does not permanently update the value stored in the table.
- **TRIM():** Removes leading and trailing spaces. It does not change the stored email unless used in an `UPDATE`.
- **Window functions:** `SUM() OVER()` and `RANK() OVER()` require MySQL 8.0 or later.
- **Date difference:** `DATEDIFF(CURDATE(), OrderDate)` returns the number of days from the order date up to the current date.

## 🚀 Future Enhancements

- Add more customer and order records.
- Add product and payment tables.
- Create views for sales summaries.
- Add indexes for frequently searched columns.
- Build a dashboard to visualize customer and order information.

## 👨‍💻 Author

**Krish Kumar Prajapat**  
GitHub: [@Krish-dahiya](https://github.com/Krish-dahiya)

---

<div align="center">

### ⭐ Thanks for visiting DataTransformer! ⭐

</div>



## 🎥 Project Presentation Video

<div align="center">

  <h3>✨ Watch My Project Presentation ✨</h3>

  <a href="https://drive.google.com/file/d/1Q7YY8ZopzZCHy417tqcJCIFsrV0hC-pH/view?usp=sharing" target="_blank">
    <img src="https://img.shields.io/badge/▶%20WATCH%20PRESENTATION-Click%20Here-8A2BE2?style=for-the-badge&logo=google-drive&logoColor=white" alt="Watch Presentation Video"/>
  </a>

  <br><br>

  <p>🚀 Click the button above to watch my complete project presentation.</p>

</div>
