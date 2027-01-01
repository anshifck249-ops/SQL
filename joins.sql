
CREATE DATABASE sql_joins2;
USE sql_joins2;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO students VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(50)
);

INSERT INTO courses VALUES
(101, 1, 'Math'),
(102, 2, 'English'),
(103, 1, 'Science'),
(104, 3, 'History');

-- 1. INNER JOIN
SELECT students.name, courses.course_name
FROM students
INNER JOIN courses
ON students.student_id = courses.student_id;

-- 2. LEFT JOIN
SELECT students.name, courses.course_name
FROM students
LEFT JOIN courses
ON students.student_id = courses.student_id;

-- 3. RIGHT JOIN
SELECT students.name, courses.course_name
FROM students
RIGHT JOIN courses
ON students.student_id = courses.student_id;

-- 4. JOIN + GROUP BY + HAVING
SELECT students.name, COUNT(courses.course_id) AS total_courses
FROM students
INNER JOIN courses
ON students.student_id = courses.student_id
GROUP BY students.student_id, students.name
HAVING COUNT(courses.course_id) > 1;
