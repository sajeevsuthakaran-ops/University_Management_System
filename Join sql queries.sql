USE UniversityDB;


-- 1. Display students with their department names Using INNER JOIN
SELECT
    Students.Student_ID,
    Students.Student_Name,
    Departments.Department_Name
FROM Students
INNER JOIN Departments
ON Students.Department_ID = Departments.Department_ID;


-- 2. Display courses with instructor names Using INNER JOIN
SELECT
    Courses.Course_Name,
    Courses.Credits,
    Instructors.Instructor_Name
FROM Courses
INNER JOIN Instructors
ON Courses.Instructor_ID = Instructors.Instructor_ID;


-- 3. Display students with their enrolled courses Using multiple INNER JOIN
SELECT
    Students.Student_Name,
    Courses.Course_Name,
    Enrollments.Enrollment_Date
FROM Enrollments
INNER JOIN Students
ON Enrollments.Student_ID = Students.Student_ID
INNER JOIN Courses
ON Enrollments.Course_ID = Courses.Course_ID;


-- 4. Display all students with their payment details Using LEFT JOIN
SELECT
    Students.Student_Name,
    Payments.Amount,
    Payments.Payment_Date,
    Payments.Payment_Method
FROM Students
LEFT JOIN Payments
ON Students.Student_ID = Payments.Student_ID;


-- 5. Display all departments and their students Using RIGHT JOIN
SELECT
    Departments.Department_Name,
    Students.Student_Name
FROM Students
RIGHT JOIN Departments
ON Students.Department_ID = Departments.Department_ID;