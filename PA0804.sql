use TrainingAcademyDB;

SELECT 
    COUNT(DISTINCT S.City) AS Unique_Cities,
    COUNT(DISTINCT E.CourseID) AS Courses_Represented_In_Enrollments
FROM Students AS S
LEFT JOIN Enrollments AS E ON S.StudentID = E.StudentID;

SELECT 
    COUNT(DISTINCT PaymentMethod) AS Unique_Payment_Methods
FROM Payments;