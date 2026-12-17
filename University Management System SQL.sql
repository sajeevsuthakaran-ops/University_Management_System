USE UniversityDB;

-- 1. Insert Departments

INSERT INTO Departments (Department_Name)
VALUES
('Computer Science'),
('Business Administration'),
('Mathematics'),
('Information Technology');


-- 2. Insert Instructors

INSERT INTO Instructors
(Instructor_Name, Email, Department_ID)
VALUES
('John Mathew', 'john@university.com', 1),
('David Thomas', 'david@university.com', 2),
('Sarah Wilson', 'sarah@university.com', 3),
('Antony', 'antony@university.com', 4);


-- 3. Insert Students

INSERT INTO Students
(Student_Name, Email, Phone, Department_ID)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210', 1),
('Amin', 'amin@gmail.com', '9876543211', 2),
('Arjun', 'arjun@gmail.com', '9876543212', 1),
('Jonas', 'jonas@gmail.com', '9876543213', 3),
('Priya', 'priya@gmail.com', '9876543214', 4),
('Jack', 'jack@gmail.com', '9876543215', 2),
('Emma', 'emma@gmail.com', '9876543216', 3),
('Mohammed', 'mohammed@gmail.com', '9876543277', 1);

-- 4. Insert Courses

INSERT INTO Courses
(Course_Name, Credits, Department_ID, Instructor_ID)
VALUES
('Database Management', 4, 1, 1),
('Python Programming', 3, 1, 1),
('Business Studies', 4, 2, 2),
('Calculus', 3, 3, 3),
('Computer Networks', 4, 4, 4),
('Statistics', 3, 3, 3);


-- 5. Insert Enrollments

INSERT INTO Enrollments
(Student_ID, Course_ID, Enrollment_Date)
VALUES
(1, 1, '2026-09-10'),
(1, 2, '2026-09-11'),
(2, 3, '2026-09-12'),
(3, 1, '2026-09-13'),
(3, 5, '2026-09-14'),
(4, 4, '2026-09-15'),
(5, 5, '2026-09-16'),
(6, 3, '2026-09-17'),
(7, 6, '2026-09-18'),
(8, 2, '2026-09-19');


-- 6. Insert Payments

INSERT INTO Payments
(Student_ID, Amount, Payment_Date, Payment_Method)
VALUES
(1, 5000.00, '2026-09-20', 'Flywire'),
(2, 4500.00, '2026-09-21', 'Card'),
(3, 5000.00, '2026-09-22', 'Cash'),
(4, 4000.00, '2026-09-23', 'Paypal'),
(5, 5500.00, '2026-09-24', 'Card'),
(6, 4500.00, '2026-09-25', 'Cash'),
(7, 4000.00, '2026-09-26', 'UPI'),
(8, 5000.00, '2026-09-27', 'Card');