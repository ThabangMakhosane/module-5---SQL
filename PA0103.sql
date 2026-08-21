USE TrainingAcademyDB;

-- 1. Equal (=): Find students from Kimberley
SELECT * 
FROM Students
WHERE City = 'Kimberley';

-- 2. Greater Than (>): Find courses costing more than R5 000
SELECT * 
FROM Courses
WHERE CourseFee > 5000.00;

-- 3. Less Than (<): Find courses costing less than R4 000
SELECT * 
FROM Courses
WHERE CourseFee < 4000.00;

-- 4. Greater Than or Equal To (>=): Find enrollments with a mark of 50 or higher
SELECT * 
FROM Enrollments
WHERE FinalMark >= 50;

-- 5. Less Than or Equal To (<=): Find courses costing R4 500 or less
SELECT * 
FROM Courses
WHERE CourseFee <= 4500.00;

-- 6. Not Equal To (<>): Find students who are NOT from Kimberley
SELECT * 
FROM Students
WHERE City != 'Kimberley';

-- 7. BETWEEN: Find courses costing between R3 000 and R10 000
SELECT * 
FROM Courses
WHERE CourseFee BETWEEN 3000.00 AND 10000.00;

-- 8. IN: Find students from either Kimberley, Johannesburg, or Pretoria
SELECT * 
FROM Students
WHERE City IN ('Kimberley', 'Johannesburg', 'Pretoria');

-- 9. LIKE: Find students whose surname begins with 'M'
SELECT * 
FROM Students
WHERE LastName LIKE 'M%';