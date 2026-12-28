
CREATE DATABASE student_db;
USE student_db;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    class VARCHAR(10),
    marks INT
);

INSERT INTO students VALUES
(1, 'Aarav', '10A', 76),
(2, 'Bhavya', '10A', 89),
(3, 'Chirag', '10B', 55),
(4, 'Diya', '10C', 92),
(5, 'Eshan', '10A', 65),
(6, 'Fatima', '10B', 78),
(7, 'Gaurav', '10C', 81),
(8, 'Heena', '10B', 95),
(9, 'Ishaan', '10A', 84),
(10, 'Jiya', '10C', 88);

-- 1
SELECT * FROM students
WHERE marks > 80;

-- 2
SELECT class, COUNT(*) AS total_students
FROM students
GROUP BY class;

-- 3
SELECT class, AVG(marks) AS average_marks
FROM students
GROUP BY class;

-- 4
SELECT class, AVG(marks) AS average_marks
FROM students
GROUP BY class
HAVING AVG(marks) > 80;

-- 5
SELECT * FROM students
WHERE class = '10B'
ORDER BY marks ASC;

-- 6
SELECT class, SUM(marks) AS total_marks
FROM students
GROUP BY class;

-- 7
SELECT name, marks
FROM students
ORDER BY marks DESC;
