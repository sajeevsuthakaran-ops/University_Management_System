

-- 1. Departments Table

CREATE TABLE IF NOT EXISTS Departments (
    Department_ID INT PRIMARY KEY AUTO_INCREMENT,
    Department_Name VARCHAR(100) NOT NULL UNIQUE
);


-- 2. Students Table

CREATE TABLE IF NOT EXISTS Students (
    Student_ID INT PRIMARY KEY AUTO_INCREMENT,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15),
    Department_ID INT,
    FOREIGN KEY (Department_ID)
        REFERENCES Departments(Department_ID)
);


-- 3. Instructors Table

CREATE TABLE IF NOT EXISTS Instructors (
    Instructor_ID INT PRIMARY KEY AUTO_INCREMENT,
    Instructor_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Department_ID INT,
    FOREIGN KEY (Department_ID)
        REFERENCES Departments(Department_ID)
);


-- 4. Courses Table

CREATE TABLE IF NOT EXISTS Courses (
    Course_ID INT PRIMARY KEY AUTO_INCREMENT,
    Course_Name VARCHAR(100) NOT NULL,
    Credits INT NOT NULL,
    Department_ID INT,
    Instructor_ID INT,
    FOREIGN KEY (Department_ID)
        REFERENCES Departments(Department_ID),
    FOREIGN KEY (Instructor_ID)
        REFERENCES Instructors(Instructor_ID)
);


-- 5. Enrollments Table

CREATE TABLE IF NOT EXISTS Enrollments (
    Enrollment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Student_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Enrollment_Date DATE NOT NULL,
    UNIQUE (Student_ID, Course_ID),
    FOREIGN KEY (Student_ID)
        REFERENCES Students(Student_ID),
    FOREIGN KEY (Course_ID)
        REFERENCES Courses(Course_ID)
);


-- 6. Payments Table

CREATE TABLE IF NOT EXISTS Payments (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Student_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Date DATE NOT NULL,
    Payment_Method VARCHAR(30),
    FOREIGN KEY (Student_ID)
        REFERENCES Students(Student_ID)
);