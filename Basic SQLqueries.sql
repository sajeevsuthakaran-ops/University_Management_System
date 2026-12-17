
USE UniversityDB;

-- 1. Display all students
SELECT *
FROM Students;

-- 2. Display students from department 1
SELECT * FROM Students
WHERE department_id = 1;

-- 3. Display students alphabetically
SELECT * FROM Students
ORDER BY student_name ASC;

-- 4. Display unique department IDs
SELECT DISTINCT department_id
FROM Students;

-- 5. Display the first 3 students
SELECT * FROM Students
LIMIT 3;