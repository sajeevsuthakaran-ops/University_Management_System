USE UniversityDB;

-- 1. INSERT: Add a new student
INSERT INTO Students (Student_Name, Email, Phone, Department_ID)
VALUES
('Sam', 'sam.demo@example.com', '9346543215', 1);

-- 2. Display the inserted student
SELECT * FROM Students
WHERE Email = 'sam.demo@example.com';

-- 3. UPDATE: Change student information
UPDATE Students SET Phone = '9644543216'
WHERE Email = 'sam.demo@example.com';

-- 4. Display the updated student
SELECT * FROM Students
WHERE Email = 'sam.demo@example.com';

-- 5. DELETE: Remove the example student
DELETE FROM Students
WHERE Email = 'sam.demo@example.com';