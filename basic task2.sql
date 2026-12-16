
CREATE DATABASE sql_task;
USE sql_task;

-- 1. Departments Table
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- 2. Insert Duplicate dept_id
INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT');

-- Error: Duplicate Primary Key
-- INSERT INTO Departments VALUES (1, 'Sales');


-- 3. Teachers Table
CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(50)
);


-- 4. Subjects Table
CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(50),
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);


-- 5. Insert Teachers and Subjects
INSERT INTO Teachers VALUES
(101, 'Anshif'),
(102, 'Salman');

INSERT INTO Subjects VALUES
(1, 'Python', 101),
(2, 'SQL', 102);

-- Error: Foreign Key
-- INSERT INTO Subjects VALUES (3, 'Java', 105);


-- 6. Customers Table
CREATE TABLE Customers (
    cust_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE
);


-- 7. Insert Customers
INSERT INTO Customers VALUES
(1, 'Anshif', '9876543210', 'a@gmail.com'),
(2, 'Anfas', '9876543211', 'b@gmail.com'),
(3, 'Salman', '9876543212', 'c@gmail.com');

-- Error: Duplicate Phone
-- INSERT INTO Customers VALUES (4, 'Alex', '9876543210', 'd@gmail.com');


-- 8. Library Table
CREATE TABLE Library (
    book_id INT PRIMARY KEY,
    book_name VARCHAR(100) NOT NULL,
    author VARCHAR(50) NOT NULL
);


-- 9. Insert Library
INSERT INTO Library VALUES
(1, 'Python Basics', 'Guido');

-- Error: Author cannot be NULL
-- INSERT INTO Library (book_id, book_name)
-- VALUES (2, 'SQL Basics');


-- 10. Payments Table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    amount INT CHECK (amount BETWEEN 100 AND 10000),
    method VARCHAR(30)
);


-- 11. Insert Payments
INSERT INTO Payments VALUES
(1, 500, 'UPI');

-- Error: CHECK Constraint
-- INSERT INTO Payments VALUES (2, 50, 'Cash');


-- 12. Accounts Table
CREATE TABLE Accounts (
    acc_id INT PRIMARY KEY,
    holder_name VARCHAR(50),
    balance INT DEFAULT 1000,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 13. Insert Accounts
INSERT INTO Accounts (acc_id, holder_name)
VALUES (1, 'Anshif');


-- 14. Feedback Table
CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50),
    message VARCHAR(200)
);


-- 15. Insert Multiple Feedback Records
INSERT INTO Feedback (username, message)
VALUES
('Anshif', 'Good'),
('Anfas', 'Excellent'),
('Salman', 'Very Nice');


-- Display All Tables
SELECT * FROM Departments;
SELECT * FROM Teachers;
SELECT * FROM Subjects;
SELECT * FROM Customers;
SELECT * FROM Library;
SELECT * FROM Payments;
SELECT * FROM Accounts;
SELECT * FROM Feedback;
