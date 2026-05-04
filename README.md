# Library Management System (SQL Project)

## Overview

This project is a Library Management System implemented using MySQL. It demonstrates database design, data manipulation, and advanced SQL queries including joins, aggregations, subqueries, and window functions.

The system manages:

* Authors
* Books
* Members
* Transactions (borrow/return records)

---

## Database Structure

### 1. Authors

Stores information about book authors.

* `author_id` (Primary Key)
* `name`
* `email`

---

### 2. Books

Contains details of books available in the library.

* `book_id` (Primary Key)
* `author_id` (Foreign Key)
* `title`
* `category`
* `isbn`
* `published_date`
* `price`
* `available_copies`

---

### 3. Members

Stores library member details.

* `member_id` (Primary Key)
* `name`
* `email`
* `phone_number`
* `membership_date`

---

### 4. Transactions

Tracks borrowing and returning of books.

* `transaction_id` (Primary Key)
* `member_id` (Foreign Key)
* `book_id` (Foreign Key)
* `borrow_date`
* `return_date`
* `fine_amount`

---

## Features and Functionalities

### Data Initialization

* Inserts sample data for authors, books, members, and transactions.

### CRUD Operations

* Create: Add new authors, books, members
* Update: Modify available book copies
* Delete: Remove inactive members

### Filtering and Sorting

* Books with available copies
* Books published after a specific year
* Top expensive books
* Members based on membership date

### Aggregations

* Count books per category
* Average book price
* Total fines collected
* Most borrowed book

### Joins

* Inner Join: Books with authors
* Left Join: Members with transactions
* Right Join: Books never borrowed

### Subqueries

* Members who never borrowed books
* Books borrowed by recent members

### Date Functions

* Calculate borrowing duration
* Format dates
* Monthly borrowing trends

### Window Functions

* Ranking books by popularity
* Cumulative borrowing per member
* Moving average of monthly borrowings

### Conditional Logic

* Categorizing books (New, Classic, Regular)
* Identifying active vs inactive members

---

## Advanced Concepts Used

* Foreign Key Constraints
* Nested Subqueries
* Window Functions (`RANK()`, `SUM() OVER`)
* CASE Statements
* Aggregate Functions (`COUNT`, `AVG`, `SUM`)
* Date Functions (`DATEDIFF`, `DATE_FORMAT`)

---

## How to Run

1. Open MySQL Workbench or Command Line Interface
2. Run the SQL script:

   ```sql
   SOURCE your_file_name.sql;
   ```
3. Select the database:

   ```sql
   USE LIBRARY_MANAGMENT;
   ```
4. Execute queries as needed

---

## Example Queries Included

* Find most borrowed book
* Get total fines collected
* List inactive members
* Rank books by popularity
* Monthly borrowing trends with moving averages

---

## Notes

* Database name: `LIBRARY_MANAGMENT` (as defined in the script)
* MySQL version 8 or above is recommended for window functions

---

## Future Improvements

* Add book reservation system
* Implement user roles (Admin/Member)
* Add automated late return penalties
* Create stored procedures and triggers
* Build a frontend interface (web or application)
