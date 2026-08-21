USE TrainingAcademyDB;

-- 1. Display all students
SELECT * FROM Students;

-- 2. Display only FirstName, LastName, and Email
SELECT FirstName, LastName, Email 
FROM Students;

-- 3. Display all courses
SELECT * FROM Courses;

-- 4. Display course names and course fees
SELECT CourseName, CourseFee FROM Courses;