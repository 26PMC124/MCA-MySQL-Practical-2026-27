
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : CREATE INDEX
Purpose      : Index Creation and Testing
Author       : Deepankumar M
Register No  : 26PMC124
--------------------------------------------------
*/

-- Select database
USE college_db;

-- Q1. Create an index on student_name

CREATE INDEX idx_student_name
ON student(student_name);

-- Display student indexes
SHOW INDEX FROM student;


-- Q2. Create a unique index on course_code

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

-- Display course indexes
SHOW INDEX FROM course;

-- Test duplicate course code
-- This insert should fail because course_code
-- already has a UNIQUE constraint.

INSERT INTO course
(course_name, course_code, course_duration, course_fee)
VALUES
('BCA Computer Science', 'CS101', 3, 40000.00);


-- Q3. Create a composite index

CREATE INDEX idx_dept_status
ON student(department_id, status);

-- Display student indexes
SHOW INDEX FROM student;

-- Query using composite index columns
SELECT *
FROM student
WHERE department_id = 1
AND status = 'Active';


-- Q4. Drop the student_name index

DROP INDEX idx_student_name
ON student;

-- Verify index removal
SHOW INDEX FROM student;




-- Q6. Add phone column to student table

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

-- Verify
DESCRIBE student;


-- Q7. Modify phone column to VARCHAR(20)
-- Place it immediately after email

ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20) AFTER email;

-- Verify column order
DESCRIBE student;


-- Q8. Rename phone to mobile_number

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

-- Verify
DESCRIBE student;


-- Q9. Add CHECK constraint (age <= 60)

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

-- Test CHECK constraint
-- This INSERT should produce an error

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('John Mathew', 'john@gmail.com', 65, '2026-12-30', 1);

-- Verify student records
SELECT * FROM student;

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('John Mathew', 'john@gmail.com', 25, '2026-12-30', 1);

SELECT * FROM student;

-- Q10. Set DEFAULT value for building

ALTER TABLE department
ALTER COLUMN building SET DEFAULT 'Main Block';

-- Test DEFAULT value
-- Building is not specified

INSERT INTO department (department_name)
VALUES ('Management');

-- Verify default value
SELECT * FROM department;


-- Q11. Drop mobile_number column

ALTER TABLE student
DROP COLUMN mobile_number;

-- Verify
DESCRIBE student;


-- Q12. Rename course table to course_master

ALTER TABLE course
RENAME TO course_master;

-- Verify table name
SHOW TABLES;

-- Rename course_master back to course

ALTER TABLE course_master
RENAME TO course;

-- Verify final table names
SHOW TABLES;







-- Q13. Create a copy of department table

CREATE TABLE department_copy AS
SELECT * FROM department;

-- Insert existing department records into the copy
INSERT INTO department_copy
SELECT * FROM department;

-- Verify inserted records
SELECT * FROM department_copy;

-- Count records before truncating
SELECT COUNT(*) AS before_truncate
FROM department_copy;

-- Remove all records
TRUNCATE TABLE department_copy;

-- Verify after truncating
SELECT COUNT(*) AS after_truncate
FROM department_copy;


-- Q15. Test TRUNCATE on department table

-- Check foreign key relationship
SHOW CREATE TABLE student;

-- Attempt to truncate department
-- This statement is expected to fail

TRUNCATE TABLE department;







-- Q16. Create a temporary test table

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

-- Insert one row
INSERT INTO temp_test (id, note)
VALUES (1, 'Testing DROP TABLE');

-- Verify inserted record
SELECT * FROM temp_test;

-- Drop the table
DROP TABLE temp_test;

-- Verify table removal
SHOW TABLES;


-- Q17. Drop department_copy only if it exists

DROP TABLE IF EXISTS department_copy;

-- Verify table removal
SHOW TABLES;


-- Q18. Foreign key explanation
-- Do not execute DROP TABLE department.
-- department is referenced by student.
-- Dropping the parent table while the foreign key exists
-- is prevented by MySQL.





-

-- Select library database
USE library_db;


-- Q19. Integrated script

-- Step 1: List all tables
SHOW TABLES;

-- Step 2: Display book and member structures
DESCRIBE book;
DESCRIBE member;

-- Step 3: Create index on book title
CREATE INDEX idx_book_title
ON book(title);

-- Step 4: Add publisher column
ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

-- Step 5: Rename publisher to publisher_name
ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

-- Step 6: Show final book structure
DESCRIBE book;

-- Display indexes
SHOW INDEX FROM book;


-- Q20. Reset book table for fresh testing

-- Remove all records and reset AUTO_INCREMENT
TRUNCATE TABLE book;

-- Confirm row count is zero
SELECT COUNT(*) AS total_books
FROM book;

-- Verify AUTO_INCREMENT
SHOW TABLE STATUS LIKE 'book';


-- Q21. Written answer (do not execute)

-- ALTER TABLE is generally better because:
-- 1. It preserves existing records and table data.
-- 2. It preserves the existing table structure,
--    indexes and relationships unless explicitly changed.
--
-- DROP TABLE and recreate is acceptable when:
-- A temporary test table needs to be completely
-- rebuilt and its existing data is not required.
