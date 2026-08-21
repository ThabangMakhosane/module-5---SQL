use TrainingAcademyDB;

SELECT 
    City,
    COUNT(StudentID) AS TotalStudents
FROM Students
GROUP BY City;

SELECT 
    C.CourseName,
    COUNT(E.StudentID) AS EnrolledStudents,
    AVG(CAST(E.FinalMark AS DECIMAL(5,2))) AS AverageMark
FROM Courses AS C
INNER JOIN Enrollments AS E 
    ON C.CourseID = E.CourseID
GROUP BY C.CourseName;

SELECT 
    PaymentMethod,
    SUM(Amount) AS TotalRevenue
FROM Payments
GROUP BY PaymentMethod;

SELECT 
    City,
    COUNT(StudentID) AS TotalStudents
FROM Students
GROUP BY City
HAVING COUNT(StudentID) > 1;