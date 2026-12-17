USE UniversityDB;

-- Check constraint for course credits
ALTER TABLE Courses
ADD CONSTRAINT chk_course_credits
CHECK (Credits > 0);

-- Check constraint for payment amount
ALTER TABLE Payments
ADD CONSTRAINT chk_payment_amount
CHECK (Amount > 0);