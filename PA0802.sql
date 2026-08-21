use TrainingAcademyDB;

SELECT 
    C.CourseCode,
    C.CourseName,
    COUNT(E.StudentID) AS TotalEnrolled
FROM Courses AS C
LEFT JOIN Enrollments AS E 
    ON C.CourseID = E.CourseID
GROUP BY 
    C.CourseCode,
    C.CourseName;