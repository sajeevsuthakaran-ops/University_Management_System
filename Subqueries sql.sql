USE UniversityDB;


-- 1. Display courses with credits greater than average course credits

SELECT Course_Name, Credits
FROM Courses
WHERE Credits > (
    SELECT AVG(Credits)
    FROM Courses
);


-- 2. Display students who have made payments greater than the average payment amount

SELECT Students.Student_Name, Payments.Amount
FROM Students
INNER JOIN Payments
ON Students.Student_ID = Payments.Student_ID
WHERE Payments.Amount > (
    SELECT AVG(Amount)
    FROM Payments
);


-- 3. Display students enrolled in a particular course

SELECT Student_Name
FROM Students
WHERE Student_ID IN (
    SELECT Student_ID
    FROM Enrollments
    WHERE Course_ID = 1
);