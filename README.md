::: {align="center"}
# 🔎 DATA DIGGER

### 🛒 E-Commerce Database Management System

```{=html}
<p>
```
`<b>`{=html}Dig into data. Discover insights. Make smarter
decisions.`</b>`{=html}
```{=html}
</p>
```
![MySQL](https://img.shields.io/badge/Database-MySQL_8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge&logo=databricks&logoColor=white)
![Project](https://img.shields.io/badge/Project-Data%20Digger-7C3AED?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-16A34A?style=for-the-badge)

`<br>`{=html}

`<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=22&pause=1000&color=38BDF8&center=true&vCenter=true&width=650&lines=Explore+the+data.;Manage+the+database.;Turn+SQL+queries+into+insights." alt="Animated typing intro" />`{=html}
:::

------------------------------------------------------------------------

## ✨ About the Project

**Data Digger** is a beginner-friendly MySQL project based on an
E-Commerce Store. It demonstrates how a relational database can be
created, populated, updated, queried and managed using SQL.

The project contains four connected tables --- **Customers, Orders,
Products and OrderDetails** --- and covers practical SQL operations such
as CRUD, primary keys, foreign keys, filtering, sorting, joins and
aggregate functions.

> 🎯 **Goal:** Build a structured database and use SQL queries to
> retrieve useful information from store data.

## 🧰 Tech Stack

  -----------------------------------------------------------------------
  Tool / Concept                      Purpose
  ----------------------------------- -----------------------------------
  MySQL 8.0                           Relational database management

  SQL                                 Creating and manipulating data

  MySQL Workbench                     Writing and executing queries

  Primary Key                         Uniquely identifies each record

  Foreign Key                         Connects related tables

  JOIN                                Combines information from multiple
                                      tables

  Aggregate Functions                 Calculates totals, averages,
                                      minimums and maximums
  -----------------------------------------------------------------------

## 🗂️ Database Structure

Database name: `DataDigger`

  -----------------------------------------------------------------------
  Table                   Main columns            Description
  ----------------------- ----------------------- -----------------------
  `Customers`             CustomerID, Name,       Stores customer
                          Email, Address          information

  `Orders`                OrderID, CustomerID,    Stores customer orders
                          OrderDate, TotalAmount  

  `Products`              ProductID, ProductName, Stores product
                          Price, Stock            information

  `OrderDetails`          OrderDetailID, OrderID, Stores products
                          ProductID, Quantity,    included in each order
                          SubTotal                
  -----------------------------------------------------------------------

### 🔗 Table Relationships

``` mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDERDETAILS : contains
    PRODUCTS ||--o{ ORDERDETAILS : included_in

    CUSTOMERS {
        int CustomerID PK
        varchar Name
        varchar Email
        varchar Address
    }
    ORDERS {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    PRODUCTS {
        int ProductID PK
        varchar ProductName
        decimal Price
        int Stock
    }
    ORDERDETAILS {
        int OrderDetailID PK
        int OrderID FK
        int ProductID FK
        int Quantity
        decimal SubTotal
    }
```

## ⚙️ Features & SQL Concepts

-   🏗️ Create a database and four relational tables.
-   ➕ Insert sample customer, order, product and order-detail records.
-   📖 Retrieve records using `SELECT`.
-   ✏️ Modify customer addresses and order/product prices using
    `UPDATE`.
-   🗑️ Remove selected records using `DELETE`.
-   🔍 Filter records using `WHERE` and `BETWEEN`.
-   ↕️ Sort product prices using `ORDER BY`.
-   📅 Find orders from the last 30 days.
-   📊 Calculate values using `SUM()`, `MAX()`, `MIN()`, `AVG()` and
    `COUNT()`.
-   🔗 Combine tables using `JOIN`.
-   🥇 Find the three most ordered products using `GROUP BY` and
    `LIMIT`.

## 🧪 Sample Data

### Customers

    CustomerID Name    Email             Address
  ------------ ------- ----------------- -----------
             1 Alice   alice@gmail.com   Delhi
             2 Rahul   rahul@gmail.com   Mumbai
             3 Priya   priya@gmail.com   Ahmedabad
             4 Aman    aman@gmail.com    Jaipur
             5 Neha    neha@gmail.com    Pune

### Orders

    OrderID   CustomerID OrderDate                  TotalAmount (₹)
  --------- ------------ ------------------------ -----------------
        101            1 Current date − 5 days               16,000
        102            2 Current date − 10 days               3,200
        103            1 Current date − 15 days               3,900
        104            3 Current date − 20 days              19,000
        105            5 Current date − 40 days                 500

### Products

    ProductID ProductName     Price (₹)   Stock
  ----------- ------------- ----------- -------
            1 Smartphone         15,000      10
            2 Mouse                 500      25
            3 Keyboard            1,200      15
            4 Headphones          2,000      20
            5 USB Cable             300       0

### OrderDetails

    OrderDetailID   OrderID   ProductID   Quantity   SubTotal (₹)
  --------------- --------- ----------- ---------- --------------
                1       101           1          1         15,000
                2       101           2          2          1,000
                3       102           3          1          1,200
                4       103           2          3          1,500
                5       104           4          2          4,000

## 📸 Query Results / Expected Outputs

The following are the expected results from the sample data **after the
INSERT and UPDATE queries, but before the final DELETE queries**. The
order dates are relative to the day the script is executed.

### 1. Customer address update

After setting Alice's address to Surat:

    CustomerID Name    Address
  ------------ ------- ---------
             1 Alice   Surat

### 2. Orders in the last 30 days

    OrderID   CustomerID   TotalAmount (₹)
  --------- ------------ -----------------
        101            1            17,000
        102            2             3,200
        103            1             3,900
        104            3            19,000

Order `105` is not included because it was created 40 days ago.

### 3. Order amount aggregate results

  Function               Expected result
  -------------------- -----------------
  `MAX(TotalAmount)`             ₹19,000
  `MIN(TotalAmount)`                ₹500
  `AVG(TotalAmount)`              ₹8,720

### 4. Products sorted by price (descending)

After updating the Smartphone price to ₹15,500:

  ProductName     Price (₹)
  ------------- -----------
  Smartphone         15,500
  Headphones          2,000
  Keyboard            1,200
  Mouse                 500
  USB Cable             300

### 5. Products priced between ₹500 and ₹2,000

`BETWEEN` includes both boundary values.

  ProductName     Price (₹)
  ------------- -----------
  Mouse                 500
  Keyboard            1,200
  Headphones          2,000

### 6. Product price aggregate results

  Function         Expected result
  -------------- -----------------
  `MAX(Price)`             ₹15,500
  `MIN(Price)`                ₹300

### 7. Total revenue from OrderDetails

  Calculation         Expected result
  ----------------- -----------------
  `SUM(SubTotal)`             ₹22,700

### 8. Top 3 most ordered products

  ProductName     Total_Ordered
  ------------- ---------------
  Mouse                       5
  Headphones                  2
  Smartphone                  1

*Note: Keyboard also has quantity 1. Since the query sorts only by
quantity, the order of products tied at the same quantity may vary.*

### 9. Count sales records for Smartphone (ProductID = 1)

    Total_Sales
  -------------
              1

`COUNT(*)` counts matching OrderDetails rows, not the total quantity
sold.

## ▶️ How to Run the Project

1.  Install and open **MySQL Workbench**.
2.  Connect to your MySQL Server.
3.  Open a new SQL query tab.
4.  Copy the SQL script from this repository.
5.  Run the database and table creation statements first.
6.  Insert all sample records.
7.  Run the `SELECT`, `UPDATE` and aggregate queries.
8.  Run the `DELETE` statements at the end.
9.  Use `SHOW TABLES;` and `SELECT * FROM table_name;` to verify the
    data.

## ⚠️ Important Execution Order

Because the tables use foreign keys, related records must exist before
child records are inserted.

**For a successful run, follow this order:**

1.  Create the database and all four tables.
2.  Insert all five Customers.
3.  Insert all five Orders.
4.  Insert all five Products.
5.  Insert all five OrderDetails.
6.  Run the SELECT, UPDATE, JOIN and aggregate queries.
7.  Run DELETE queries at the end, in this order:
    -   Delete OrderDetails that refer to a record you plan to delete,
        if any.
    -   Delete Order `105`.
    -   Delete Customer `5`.
    -   Delete the out-of-stock product `5` (only if no OrderDetails row
        references it).

**Important correction to the original script:** It deletes CustomerID
`5` before inserting Orders, but Order `105` refers to CustomerID `5`.
MySQL will reject that order insert because its foreign key customer
does not exist. Move the customer deletion to the end. Also, move the
`DELETE FROM Orders WHERE OrderID = 105;` and
`DELETE FROM Products WHERE Stock = 0;` statements to the final deletion
section so the sample data remains available for the other queries.

## 📚 Quick SQL Reference

  SQL command         What it does
  ------------------- ---------------------------------------
  `CREATE DATABASE`   Creates a database
  `CREATE TABLE`      Creates a table
  `INSERT INTO`       Adds records
  `SELECT`            Reads records
  `UPDATE`            Changes existing records
  `DELETE`            Deletes records
  `WHERE`             Filters records
  `ORDER BY`          Sorts query results
  `BETWEEN`           Filters a range
  `JOIN`              Combines related tables
  `GROUP BY`          Groups matching values
  `SUM()`             Calculates a total
  `MAX()` / `MIN()`   Finds the highest / lowest value
  `AVG()`             Calculates an average
  `COUNT()`           Counts matching rows
  `LIMIT`             Restricts the number of returned rows

## 🚀 Future Improvements

-   Add a payment table and payment status.
-   Add product categories.
-   Create views for frequently used reports.
-   Add constraints such as `NOT NULL` and `CHECK`.
-   Build a simple dashboard to visualize sales.

## 👨‍💻 Author

**Krish Kumar Prajapat**

Student \| Aspiring Data Scientist

------------------------------------------------------------------------

::: {align="center"}
### ⭐ If you found this project useful, consider giving it a star!

**Thanks for visiting Data Digger!** 💙

`<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F172A,50:2563EB,100:38BDF8&height=100&section=footer" width="100%" alt="Decorative footer" />`{=html}
:::
