USE UniversityDB;

-- 1. Count students in each department

SELECT Departments.Department_Name,
COUNT(Students.Student_ID) AS Total_Students
FROM Departments
LEFT JOIN Students
ON Departments.Department_ID = Students.Department_ID
GROUP BY Departments.Department_Name;


-- 2. Calculate total payment by each student

SELECT Students.Student_Name,
SUM(Payments.Amount) AS Total_Payment
FROM Students
INNER JOIN Payments
ON Students.Student_ID = Payments.Student_ID
GROUP BY Students.Student_ID, Students.Student_Name;


-- 3. Calculate average course credits

SELECT AVG(Credits) AS Average_Credits
FROM Courses;


-- 4. Display students with total payment above 100

SELECT Students.Student_Name,
SUM(Payments.Amount) AS Total_Payment
FROM Students
INNER JOIN Payments
ON Students.Student_ID = Payments.Student_ID
GROUP BY Students.Student_ID, Students.Student_Name
HAVING SUM(Payments.Amount) > 4000;