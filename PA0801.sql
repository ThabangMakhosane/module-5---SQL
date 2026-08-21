use TrainingAcademyDB;

SELECT 
    C.CourseCode,
    C.CourseName,
    COUNT(E.StudentID) AS TotalEnrolled,
    COUNT(DISTINCT E.StudentID) AS UniqueStudents,
    ROUND(AVG(E.FinalMark), 2) AS AverageMark,
    MIN(E.FinalMark) AS LowestMark,
    MAX(E.FinalMark) AS HighestMark,
    SUM(C.CourseFee) AS TotalRevenue
FROM Courses AS C
INNER JOIN Enrollments AS E ON C.CourseID = E.CourseID
GROUP BY 
    C.CourseCode, 
    C.CourseName
HAVING 
    COUNT(E.StudentID) >= 1;