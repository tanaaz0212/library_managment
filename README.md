# library_managment

## Overview

This project implements a complete **Library Management System** using MySQL.
It includes database creation, table structures, relationships, sample data insertion, updates, deletes, joins, subqueries, window functions, ranking, categorization, and analytical queries.

The system manages:

* **Authors**
* **Books**
* **Members**
* **Transactions (borrowing/returning)**

This README explains the database schema, sample data, and SQL queries included in the script.

---

##  Database Setup

### Create & Select Database

```sql
DROP DATABASE IF EXISTS LIBRARY_MANAGMENT;
CREATE DATABASE LIBRARY_MANAGMENT;
USE LIBRARY_MANAGMENT;
```

---

##  Table Structure

### 1. **Authors**

Stores information about book authors.

```sql
CREATE TABLE Authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);
```

### 2. **Books**

Stores book details along with author reference.

```sql
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    author_id INT,
    title VARCHAR(200) NOT NULL,
    category VARCHAR(50),
    isbn VARCHAR(20),
    published_date DATE,
    price DECIMAL(10,2),
    available_copies INT DEFAULT 0,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);
```

### 3. **Members**

Stores library member data.

```sql
CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    membership_date DATE NOT NULL
);
```

### 4. **Transactions**

Tracks book borrowing and returning.

```sql
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    borrow_date DATE NOT NULL,
    return_date DATE,
    fine_amount DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);
```

---

## Sample Data Insertions

The script inserts:

* **5 authors**
* **8 books**
* **5 members**
* **7 transaction records**
* Additional books, authors, and members for testing.

Example:

```sql
INSERT INTO Authors (name, email) VALUES
('Isaac Newton', 'newton@example.com'), ...
```

---

## Update Operations

Examples include modifying book inventory:

```sql
UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 3;
```

---

## Delete Operations

Delete inactive members:

```sql
DELETE FROM Members
WHERE member_id NOT IN (
    SELECT member_id FROM (
        SELECT DISTINCT member_id
        FROM Transactions
        WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
    ) AS active_members
);
```

---

##  Select Queries

### Basic Queries

* Books available
* Books by year
* Members before 2022
* Books with zero copies
* Science books under ₹500
  and more.

### Joins

* Inner join Books ↔ Authors
* Left join Members ↔ Transactions
* Right join Books ↔ Transactions
* Anti-joins (members who never borrowed)

### Aggregations

* Count books by category
* Average book price
* Most borrowed book
* Total fines collected

### Subqueries

* Books borrowed by certain members
* Members with no transactions

### Window Functions

Includes:

* Ranking borrowed books:

```sql
RANK() OVER (ORDER BY borrow_count DESC)
```

* Cumulative borrows per member
* Moving average of monthly borrowing (3-month window)

---

##  Analytics Queries

### Moving Average Borrowing Trend

```sql
AVG(total_borrowed) OVER (
    ORDER BY borrow_month_date
    RANGE BETWEEN INTERVAL 2 MONTH PRECEDING AND CURRENT ROW
)
```

### Member Activity Status

```sql
CASE WHEN t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
```

### Categorizing Books by Year

```sql
CASE
  WHEN YEAR(published_date) > 2020 THEN 'New Arrival'
```

---

##  Final Notes

This SQL project demonstrates:

✔ Relational database design
✔ Proper use of primary & foreign keys
✔ Data insertion & manipulation
✔ Complex joins & subqueries
✔ Window functions (RANK, AVG, SUM)
✔ Real-life library management operations

You can directly run the full script in **MySQL Workbench**, **phpMyAdmin**, or any SQL-compatible environment.
