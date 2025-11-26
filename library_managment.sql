DROP DATABASE IF EXISTS LIBRARY_MANAGMENT;


CREATE DATABASE LIBRARY_MANAGMENT;
USE LIBRARY_MANAGMENT;

CREATE TABLE Authors (
    author_id      INT PRIMARY KEY AUTO_INCREMENT,
    name           VARCHAR(100) NOT NULL,
    email          VARCHAR(100)
);

CREATE TABLE Books (
    book_id         INT PRIMARY KEY AUTO_INCREMENT,
    author_id       INT,
    title           VARCHAR(200) NOT NULL,
    category        VARCHAR(50),
    isbn            VARCHAR(20),
    published_date  DATE,
    price           DECIMAL(10,2),
    available_copies INT DEFAULT 0,
    CONSTRAINT fk_books_authors
        FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);


CREATE TABLE Members (
    member_id        INT PRIMARY KEY AUTO_INCREMENT,
    name             VARCHAR(100) NOT NULL,
    email            VARCHAR(100),
    phone_number     VARCHAR(15),
    membership_date  DATE NOT NULL
);


CREATE TABLE Transactions (
    transaction_id  INT PRIMARY KEY AUTO_INCREMENT,
    member_id       INT,
    book_id         INT,
    borrow_date     DATE NOT NULL,
    return_date     DATE,
    fine_amount     DECIMAL(10,2) DEFAULT 0,
    CONSTRAINT fk_trans_members
        FOREIGN KEY (member_id) REFERENCES Members(member_id),
    CONSTRAINT fk_trans_books
        FOREIGN KEY (book_id) REFERENCES Books(book_id)
);


INSERT INTO Authors (name, email) VALUES
('Isaac Newton',        'newton@example.com'),
('Albert Einstein',     'einstein@example.com'),
('Stephen Hawking',     'hawking@example.com'),
('Chetan Bhagat',       NULL),
('APJ Abdul Kalam',     'kalam@example.com');


INSERT INTO Books (author_id, title, category, isbn, published_date, price, available_copies) VALUES
(1, 'Principia Mathematica',   'Science', 'ISBN001', '1998-01-01', 800.00,  2),
(2, 'Relativity: The Special and the General Theory', 'Science', 'ISBN002', '2018-06-10', 650.00,  0),
(3, 'A Brief History of Time', 'Science', 'ISBN003', '2005-03-15', 500.00,  5),
(4, '2 States',                'Fiction', 'ISBN004', '2010-09-01', 300.00, 10),
(4, 'Half Girlfriend',         'Fiction', 'ISBN005', '2014-08-01', 350.00,  4),
(5, 'Wings of Fire',           'Biography', 'ISBN006','2000-01-26', 400.00,  3),
(5, 'Ignited Minds',           'Biography', 'ISBN007','2021-01-26', 450.00,  1);


INSERT INTO Members (name, email, phone_number, membership_date) VALUES
('Riya Shah',  'riya@example.com',  '9876543210', '2019-05-10'),
('Aman Patel', NULL,                '9123456780', '2021-11-20'),
('Sara Khan',  'sara@example.com',  '9988776655', '2023-01-15'),
('John Doe',   NULL,                '9090909090', '2022-07-01'),
('Meera Joshi','meera@example.com', '9000011111', '2020-02-25');


INSERT INTO Transactions (member_id, book_id, borrow_date, return_date, fine_amount) VALUES
(1, 1, '2023-01-01', '2023-01-10',  0),
(1, 3, '2023-03-05', '2023-03-25', 50),
(2, 4, '2024-01-10', '2024-01-15',  0),
(2, 5, '2024-02-01', NULL,          0),
(3, 3, '2024-03-01', '2024-03-20', 20),
(3, 7, '2024-04-05', NULL,          0),
(5, 6, '2023-11-10','2023-11-25',  10);



INSERT INTO Books (author_id, title, category, isbn, published_date, price, available_copies)
VALUES (1, 'Opticks', 'Science', 'ISBN008', '2016-01-01', 550.00, 2);

INSERT INTO Authors (name, email)
VALUES ('New Author', 'newauthor@example.com');

INSERT INTO Members (name, email, phone_number, membership_date)
VALUES ('New Member', 'newmember@example.com', '9999999999', '2024-08-01');



UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 3;


UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 3;


DELETE FROM Members
WHERE member_id NOT IN (
    SELECT member_id
    FROM (
        SELECT DISTINCT member_id
        FROM Transactions
        WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
    ) AS active_members
);


SELECT *
FROM Books
WHERE available_copies > 0;

SELECT *
FROM Books
WHERE YEAR(published_date) > 2015;

SELECT *
FROM Books
ORDER BY price DESC
LIMIT 5;

SELECT *
FROM Members
WHERE membership_date < '2022-01-01';



SELECT *
FROM Books
WHERE category = 'Science' AND price < 500;


SELECT *
FROM Books
WHERE available_copies = 0;



SELECT 
    m.member_id, 
    m.name, 
    COUNT(t.transaction_id) AS total_borrowed
FROM Members m
LEFT JOIN Transactions t 
    ON m.member_id = t.member_id
GROUP BY m.member_id, m.name, m.membership_date
HAVING 
    m.membership_date > '2020-12-31'
    OR COUNT(t.transaction_id) > 3;
    
SELECT *
FROM Books
ORDER BY title ASC;


SELECT m.member_id, m.name, COUNT(t.transaction_id) AS total_borrowed
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name;


SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;



SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;


SELECT AVG(price) AS avg_price
FROM Books;


SELECT b.book_id, b.title, COUNT(t.transaction_id) AS borrow_count
FROM Books b
JOIN Transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;

SELECT SUM(fine_amount) AS total_fines
FROM Transactions;



CREATE TABLE your_table_name (
    author_id INT,
    member_id INT,
    book_id INT,
    transaction_id INT,
    
    PRIMARY KEY (author_id, member_id, book_id, transaction_id),

    FOREIGN KEY (author_id)  REFERENCES Authors(author_id),
    FOREIGN KEY (member_id)  REFERENCES Members(member_id),
    FOREIGN KEY (book_id)    REFERENCES Books(book_id)
);



SELECT b.book_id, b.title, a.name AS author_name
FROM Books b
INNER JOIN Authors a ON b.author_id = a.author_id;


SELECT m.member_id, m.name, t.transaction_id, t.book_id
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id;


SELECT b.book_id, b.title
FROM Transactions t
RIGHT JOIN Books b ON t.book_id = b.book_id
WHERE t.transaction_id IS NULL;


SELECT m.*
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
WHERE t.transaction_id IS NULL;


SELECT DISTINCT b.*
FROM Books b
JOIN Transactions t ON b.book_id = t.book_id
WHERE t.member_id IN (
    SELECT member_id
    FROM Members
    WHERE membership_date > '2022-12-31'
);


SELECT *
FROM (
    SELECT b.book_id, b.title, COUNT(t.transaction_id) AS borrow_count
    FROM Books b
    JOIN Transactions t ON b.book_id = t.book_id
    GROUP BY b.book_id, b.title
) AS x
ORDER BY borrow_count DESC
LIMIT 1;

-- Members who have never borrowed a book (subquery style)
SELECT *
FROM Members
WHERE member_id NOT IN (
    SELECT DISTINCT member_id FROM Transactions
);


SELECT YEAR(published_date) AS pub_year,
       COUNT(*) AS total_books
FROM Books
GROUP BY YEAR(published_date);


SELECT transaction_id, member_id, book_id,
       borrow_date, return_date,
       DATEDIFF(return_date, borrow_date) AS days_taken
FROM Transactions
WHERE return_date IS NOT NULL;


SELECT transaction_id,
       DATE_FORMAT(borrow_date, '%d-%m-%Y') AS borrow_date_formatted
FROM Transactions;


SELECT UPPER(title) AS upper_title
FROM Books;


SELECT TRIM(name) AS trimmed_name
FROM Authors;


SELECT name,
       IFNULL(email, 'Not Provided') AS email_display
FROM Members;


SELECT book_id, title, borrow_count,
       RANK() OVER (ORDER BY borrow_count DESC) AS borrow_rank
FROM (
    SELECT b.book_id, b.title, COUNT(t.transaction_id) AS borrow_count
    FROM Books b
    LEFT JOIN Transactions t ON b.book_id = t.book_id
    GROUP BY b.book_id, b.title
) AS x;


SELECT member_id, borrow_date, daily_count,
       SUM(daily_count) OVER (PARTITION BY member_id
                              ORDER BY borrow_date) AS cumulative_borrowed
FROM (
    SELECT member_id, borrow_date, COUNT(*) AS daily_count
    FROM Transactions
    GROUP BY member_id, borrow_date
) AS t
ORDER BY member_id, borrow_date;


SELECT 
    borrow_month,
    total_borrowed,
    AVG(total_borrowed) OVER (
        ORDER BY borrow_month_date
        RANGE BETWEEN INTERVAL 2 MONTH PRECEDING AND CURRENT ROW
    ) AS moving_avg_3_months
FROM (
    SELECT 
        DATE_FORMAT(borrow_date, '%Y-%m-01') AS borrow_month,
        CAST(DATE_FORMAT(borrow_date, '%Y-%m-01') AS DATETIME) AS borrow_month_date,
        COUNT(*) AS total_borrowed
    FROM Transactions
    GROUP BY DATE_FORMAT(borrow_date, '%Y-%m-01')
) AS m
ORDER BY borrow_month_date;



SELECT m.member_id, m.name,
       CASE
           WHEN EXISTS (
               SELECT 1
               FROM Transactions t
               WHERE t.member_id = m.member_id
                 AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
           ) THEN 'Active'
           ELSE 'Inactive'
       END AS Membership_Status
FROM Members m;


SELECT b.book_id, b.title, b.published_date,
       CASE
           WHEN YEAR(published_date) > 2020  THEN 'New Arrival'
           WHEN YEAR(published_date) < 2000  THEN 'Classic'
           ELSE 'Regular'
       END AS Book_Category
FROM Books b;







