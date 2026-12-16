
CREATE DATABASE college_db;

USE college_db;

-- 1. Create Table
CREATE TABLE student (
    student_id VARCHAR(10) NOT NULL PRIMARY KEY,
    student_name VARCHAR(10) NOT NULL,
    age INT NOT NULL,
    place VARCHAR(20) NOT NULL
);

-- 2. Insert Records
INSERT INTO student
(student_id, student_name, age, place)
VALUES
('s1', 'Alex', 21, 'Kochi'),
('s2', 'Maria', 22, 'Delhi');

-- 3. Display Records
SELECT * FROM student;

-- 4. Update Student
UPDATE student
SET student_name = 'Ronaldo',
    place = 'Mumbai'
WHERE student_id = 's1';

-- 5. Delete Student
DELETE FROM student
WHERE student_id = 's2';

-- 6. Add Email
ALTER TABLE student
ADD email VARCHAR(255);

-- 7. Drop Email
ALTER TABLE student
DROP COLUMN email;

-- 8. Modify Place
ALTER TABLE student
MODIFY place VARCHAR(10) NOT NULL;

-- 9. Check Final Table
SELECT * FROM student;
